---
id: nft-04c40b64-signed-shortcut-lost
format: 2
title: Karma Chameleons NFT holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop for a holder that moves to real code; the same acts stay open by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04c40b64f6f6bf42c2efbbccb1c7bd731554c9b0'
  name: Nft
  code: verified
  code_url: https://etherscan.io/address/0x04c40b64f6f6bf42c2efbbccb1c7bd731554c9b0#code
  copies: 2
  family: c0213475291a8c4de924ab986e8adb6e
  upgradeable: 'no'
  admin: '0x4834d458cf54825ff92ba70b149afcc1c9c5c716'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call transfers and approvals directly, not by relayed signature, once their accounts take
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x04c40b64f6f6bf42c2efbbccb1c7bd731554c9b0'
  file: Nft.sol
  lines:
  - 1576
  - 1579
  has: ecrecover(
  says: verify requires a non-zero user equal to the address recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x04c40b64f6f6bf42c2efbbccb1c7bd731554c9b0'
  file: Nft.sol
  lines:
  - 1541
  - 1542
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature checks, the contract calls itself with the signed call data and the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x04c40b64f6f6bf42c2efbbccb1c7bd731554c9b0'
  file: Nft.sol
  line: 1370
  has: if (msg.sender == address(this)) {
  says: the acting user is the appended address only for the relayed self-call, otherwise the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct
  source: '0x04c40b64f6f6bf42c2efbbccb1c7bd731554c9b0'
  file: Nft.sol
  line: 735
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the holder or an approved caller transfer by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x04c40b64f6f6bf42c2efbbccb1c7bd731554c9b0'
  fn: totalSupply()(uint256)
  args: []
  is: 127
  says: 127 tokens are minted, so the collection has holders
  for:
  - notes
- id: owner
  call: '0x04c40b64f6f6bf42c2efbbccb1c7bd731554c9b0'
  fn: owner()(address)
  args: []
  is: '0x4834d458cf54825ff92ba70b149afcc1c9c5c716'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x4834d458cf54825ff92ba70b149afcc1c9c5c716'
  is: contract
  says: the owner is a contract with real code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-04c40b64, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Nft (The Karma Chameleons): executeMetaTransaction accepts only an ECDSA signature from the named
    user, with no ERC-1271 path, beside direct transfers and approvals: PQ-19, INFORMATIONAL. 127 tokens minted
    at the block; the relay has no pause. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (Nft.sol:1569-1585) checks only ecrecover with no ERC-1271; transferFrom/approve/setApprovalForAll use _msgSender (735, 696, 716), so the direct call stays: PQ-19"
  claims: "ddeecb338501c9d5e644dc4124c8b49ddf649c3bdcbb5d159dab0297acee2c98"
related: []
---

## What happens

This NFT collection lets anyone relay a call for a user when the user signs it with ECDSA. A holder whose account takes real code can no longer sign such calls; an EIP-7702 delegation keeps working. Transfers and approvals stay open to the holder's own direct call.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x04c40b64f6f6bf42c2efbbccb1c7bd731554c9b0#code) requires the named user to equal the address ecrecover returns.
- [transferFrom](https://etherscan.io/address/0x04c40b64f6f6bf42c2efbbccb1c7bd731554c9b0#code) checks the caller itself, so a holder can act without a signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1513-1546) builds an EIP-712 hash of the user's nonce, address and call data, and verify (lines 1569-1585) requires the named user to equal ecrecover's result; there is no ERC-1271 branch. On success it calls the contract itself with the user's address appended (lines 1541-1542); _msgSender (line 1700, via ContextMixin lines 1365-1383) then reads that appended address when the caller is the contract itself, and msg.sender otherwise. approve, setApprovalForAll, transferFrom, safeTransferFrom and the owner-only functions all use _msgSender, so every act the relay offers is also open to a direct call. 127 tokens are minted at the block; the owner is a contract with real code, which mints by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with real code: verify compares only with ecrecover (lines 1576-1584).
- Ruled out: a failure with nobody migrating: the recovery is a plain Solidity ecrecover that forwards all gas; no fixed gas amount.
- Ruled out: proxy or unused implementation: the address is not a proxy, holds its own state and has 127 tokens minted.
- Ruled out: a loss for the owner: the owner is already a contract with real code and calls mintTo directly; it never had the relayed path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
