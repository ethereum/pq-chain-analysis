---
id: dunkz-face1e5b-signed-shortcut-lost
format: 2
title: Dall-E Punks holders with real code lose relayed transfers, not direct ones
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path fails, and only for a holder whose account takes real code; direct calls stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  name: Dunkz
  code: verified
  code_url: https://etherscan.io/address/0xface1e5b3fc784c7715b8fd6fc1ce2c023158547#code
  copies: 1
  upgradeable: 'no'
  admin: '0x06a34fb62a02b02e945886016927c0601cb643bb'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Tell holders whose accounts take real code to transfer and approve by direct calls instead of relayed meta-transactions.
evidence_level: source
checks:
- id: meta-verify
  source: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify() requires a non-zero user and compares ecrecover of the meta-transaction hash with that user
  for:
  - evidence-1
  - justification
  - what
- id: meta-call
  source: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: executeMetaTransaction requires verify(), then calls the contract itself with the user's address appended
  for:
  - evidence-1
  - what
- id: msgsender
  source: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: sender = payable(msg.sender);
  says: msgSender() takes the appended user only on a self-call, else the direct caller
  for:
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  file: contracts/geneticchain/ERC721Sequential.sol
  line: 201
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the token's owner or an approved caller transfer, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approve-direct
  source: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  file: contracts/geneticchain/ERC721Sequential.sol
  line: 182
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for the direct caller
  for:
  - action
  - what
- id: supply
  call: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  fn: totalSupply()(uint256)
  is: '2269'
  says: 2,269 tokens exist, held by their owners
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: unlocked
  call: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  fn: isLocked()(bool)
  is: 'false'
  says: the contract is not locked
  for:
  - notes
- id: live
  call: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  fn: publicLive()(bool)
  is: 'true'
  says: public minting is live
  for:
  - notes
- id: fixed-signer
  source: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  file: contracts/Dunkz.sol
  line: 89
  has: address constant private _signer = 0xE5cb964B8b21491929414b969078CcF7FeCD4725;
  says: the mint signer is a constant
  for:
  - notes
- id: signer-code
  code: '0xe5cb964b8b21491929414b969078ccf7fecd4725'
  is: empty
  says: the mint signer has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-face1e5b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Dunkz (Dall-E Punks): executeMetaTransaction runs a call only if ecrecover returns the named
    user, no ERC-1271 path; holders keep direct transfers and approvals. PQ-19 migration notice, INFORMATIONAL (was
    LOW). Refuter agreed; no corrections. A second issue on this contract, claim and secureMint accepting only a
    mint signer fixed in code (line 89) while minting is live, gets a fixed-signer row of its own.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and replay re-runs as stated; the pattern and rating follow from them"
  claims: "1a173d46965e3b407ff1744a5d31774c5974f91a47bafcd5e53f0c0121ed6e92"
related: []
---

## What happens

The Dall-E Punks NFT contract runs a relayed call when the user named in it signed with ECDSA. A holder whose account takes real code loses that relayed path; an EIP-7702 delegation keeps working. Transfers and approvals stay open by a direct call.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xface1e5b3fc784c7715b8fd6fc1ce2c023158547#code) runs a call only if ecrecover returns the user named in it.
- [transferFrom](https://etherscan.io/address/0xface1e5b3fc784c7715b8fd6fc1ce2c023158547#code) accepts the token's owner or an approved caller directly, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction for userAddress with its nonce, requires verify(), which compares ecrecover of the EIP-712 hash with userAddress (lines 96-104), then calls the contract itself with userAddress appended. msgSender() (ContentMixin.sol, lines 11-23) reads that appended address when msg.sender is the contract, else returns msg.sender. Dunkz overrides _msgSender with it (Dunkz.sol, lines 605-611), so approve, setApprovalForAll, transferFrom, safeTransferFrom and the artist, team and burner gates accept either the relayed user or the direct caller (ERC721Sequential.sol, lines 161-163, 182, 201, 226). Under EIP-8151 a user whose account has real code no longer recovers, so only the relayed path closes for that user. At the block the contract is not locked, public minting is live, 2,269 tokens exist, and it holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a user with code: verify() has none (NativeMetaTransaction.sol, lines 89-105).
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas forwarded, and the signature is used in the same call that checks it, so nothing a third party already acted on is rechecked later.
- Ruled out: a separate notice on the same contract: claim and secureMint (Dunkz.sol, lines 474-512) accept only signatures of the mint signer 0xE5cb964B8b21491929414b969078CcF7FeCD4725, a constant (line 89) no function replaces; it has no code and nonce 0 at the block, and minting is live. That is a fixed-signer notice of its own, not folded in here.
- Ruled out: the dossier lists no copies and no replays for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
