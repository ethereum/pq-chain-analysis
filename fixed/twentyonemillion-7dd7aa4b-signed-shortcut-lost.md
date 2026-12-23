---
id: twentyonemillion-7dd7aa4b-signed-shortcut-lost
format: 2
title: 21MM Pixels holders lose relayed transfers once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code, and the same transfers stay open by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7dd7aa4b560692c882d982312c0b53b24c51523a'
  name: TwentyOneMillion
  code: verified
  code_url: https://etherscan.io/address/0x7dd7aa4b560692c882d982312c0b53b24c51523a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6893394b3aded455321474a9dd6b980a54f48ebf'
value:
  usd: 6
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send transfers, approvals and owner calls directly, not as relayed signed calls, once your account moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7dd7aa4b560692c882d982312c0b53b24c51523a'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 98
  has: ecrecover(
  says: verify requires the ECDSA-recovered address to equal the user named in the relayed call
  for:
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x7dd7aa4b560692c882d982312c0b53b24c51523a'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 61
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature check the contract calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: msgsender
  source: '0x7dd7aa4b560692c882d982312c0b53b24c51523a'
  file: contracts/ERC721Tradable.sol
  line: 99
  has: return ContextMixin.msgSender();
  says: the token logic takes its sender from the mixin that reads the appended address
  for:
  - what
- id: direct-sender
  source: '0x7dd7aa4b560692c882d982312c0b53b24c51523a'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 22
  has: sender = payable(msg.sender);
  says: when the caller is not the contract itself, the sender is the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0x7dd7aa4b560692c882d982312c0b53b24c51523a'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom checks the sender, so a holder can transfer by calling directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x7dd7aa4b560692c882d982312c0b53b24c51523a'
  file: contracts/TwentyOneMillion.sol
  lines:
  - 706
  - 707
  has: function withdraw(address payable recipient, uint256 amount) external onlyOwner
  says: only the owner withdraws the ETH the contract holds
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7dd7aa4b560692c882d982312c0b53b24c51523a'
  is: '3333333333333333'
  says: the contract holds about 0.0033 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7dd7aa4b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TwentyOneMillion (21MM Pixels) relays transfers, approvals and owner calls through NativeMetaTransaction,
    which requires ecrecover to equal the named user; the same acts stay open by direct call, so a holder that moves
    to real code loses only the relayed path: migration notice, INFORMATIONAL (PQ-19), down from the study''s LOW.
    The ETH held is mint revenue only the owner withdraws (whose: operator). The refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol:97-98) requires ecrecover == userAddress; ContentMixin.sol:11-22 falls back to msg.sender, so transferFrom (ERC721.sol:156) works by direct call"
  claims: "818726ad29c5c10e8835f3167a8318d902eff483db9e5404b715f16f53b59360"
related: []
---

## What happens

This NFT contract runs a relayed call as the user's own when the user signed it with ECDSA. A user whose account moves to real code loses this relayed path; an EIP-7702 delegation keeps working. The user can still transfer and approve tokens by calling the contract directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x7dd7aa4b560692c882d982312c0b53b24c51523a#code) accepts a relayed call only if ECDSA recovers the user named in it.
- The [verified source](https://etherscan.io/address/0x7dd7aa4b560692c882d982312c0b53b24c51523a#code) treats a direct caller as the sender, so transferFrom works without a signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 32-66) builds an EIP-712 hash of the user's nonce, address and call data; verify (lines 88-104) requires ecrecover of it to equal the named user. The contract then calls itself with the user's address appended (line 60). _msgSender (ERC721Tradable.sol line 99, ContentMixin.sol lines 11-26) reads that appended address when msg.sender is the contract itself, else returns msg.sender. ERC721 transferFrom, safeTransferFrom, approve and setApprovalForAll, and Ownable's onlyOwner, use _msgSender, so they can be relayed or called directly. mint, mergeTiles and unmergeTiles require tx.origin == msg.sender and the image functions compare msg.sender with the token owner, so they cannot be relayed at all and are unaffected. State at the block: owner() is an account without code (nonce 31), the sale is active, 183 tiles minted, redeemable set. The ETH held is mint revenue that only the owner withdraws (line 706-707).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the source has none (no isValidSignature).
- Ruled out: a rated issue: no gas amount is fixed for the recovery and no signature another party holds is checked later; the signed path relays only the signer's own acts, which stay open by a direct call.
- Ruled out: path closed: the relay function has no guard besides the signature and nonce (lines 32-66).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
