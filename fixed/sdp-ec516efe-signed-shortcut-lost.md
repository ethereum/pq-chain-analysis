---
id: sdp-ec516efe-signed-shortcut-lost
format: 2
title: Slacker Duck Pond holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed path, by moving its account to real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec516efecd8276efc608ecd958a4eab8618c61e8'
  name: SDP
  code: verified
  code_url: https://etherscan.io/address/0xec516efecd8276efc608ecd958a4eab8618c61e8#code
  copies: 2
  family: ec690a5cf6587c3fff274a1f780b4f1e
  upgradeable: 'no'
  admin: '0x33a4c8dd32d7df142f0f936e1269158e42699b73'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 145
impact: liveness
action: Approve and transfer Slacker Duck Pond NFTs by direct call, not through executeMetaTransaction, once the
  account takes real code.
evidence_level: source
checks:
- id: verify
  source: '0xec516efecd8276efc608ecd958a4eab8618c61e8'
  file: /C/sdi/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: the signer is recovered with ecrecover and compared with the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xec516efecd8276efc608ecd958a4eab8618c61e8'
  file: /C/sdi/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: address(this).call(
  says: after the check the contract calls itself with the user's address appended
  for:
  - what
- id: msgsender
  source: '0xec516efecd8276efc608ecd958a4eab8618c61e8'
  file: /C/sdi/contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this))
  says: when the contract calls itself, the user is read from the end of the call data
  for:
  - evidence-2
  - what
- id: direct
  source: '0xec516efecd8276efc608ecd958a4eab8618c61e8'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 137
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for the caller, whether relayed or called directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: xfer-direct
  source: '0xec516efecd8276efc608ecd958a4eab8618c61e8'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 153
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for the caller, whether relayed or called directly
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xec516efecd8276efc608ecd958a4eab8618c61e8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xec516efecd8276efc608ecd958a4eab8618c61e8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xec516efecd8276efc608ecd958a4eab8618c61e8'
  fn: totalSupply()(uint256)
  args: []
  is: '6000'
  says: the collection has 6,000 tokens at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ec516efe, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Slacker Duck Pond: executeMetaTransaction accepts only an ECDSA signature of the holder; direct approvals
    and transfers stay open; INFORMATIONAL PQ-19. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify compares ecrecover with userAddress (NativeMetaTransaction 89-105); setApprovalForAll and transferFrom act for _msgSender, the caller on a direct call; no ERC-1271 selectors"
  claims: "e909a6838ded46fce22996aafcea4fae7a44f62aa3349cffa5bc1ae893239009"
related: []
---

## What happens

Slacker Duck Pond lets a holder approve or transfer its NFTs through a relayed ECDSA-signed meta transaction, or by a direct call. A holder whose account takes real code can no longer relay; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0xec516efecd8276efc608ecd958a4eab8618c61e8#code) requires the ECDSA-recovered address to equal the holder; it never asks the holder's account.
- [setApprovalForAll](https://etherscan.io/address/0xec516efecd8276efc608ecd958a4eab8618c61e8#code) and transferFrom act for the caller, so a holder's own call needs no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds the typed message for userAddress, calls verify, which compares ecrecover of the signature with userAddress (lines 89-105), then calls the contract itself with the function data plus userAddress appended (lines 61-63). ERC721Tradable overrides _msgSender with ContextMixin.msgSender, which takes the user from the end of the call data when the caller is the contract itself (ContentMixin.sol line 11). The OpenZeppelin ERC721 approve, setApprovalForAll, transferFrom and safeTransferFrom use _msgSender (ERC721.sol lines 115, 137, 153, 169), so they run for the signer when relayed, and for the caller when called directly. Under EIP-8151 ecrecover returns nothing for a holder with real code, so only the relayed path fails. At the block the collection has 6,000 tokens and an owner set.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the bytecode, and verify has no such branch.
- Ruled out: a lock: approve and transfer stay open by a direct call, and the contract holds no ETH or priced tokens at the block.
- Ruled out: a rated issue: no gas amount is passed to ecrecover (Solidity builtin forwards all gas), and the dossier lists no replays for this code.
- Ruled out: unused address: the address has 145 transactions in the 90 days to the block and totalSupply is 6,000; the one other copy of this code is not this card's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
