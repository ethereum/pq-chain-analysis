---
id: punksded-0d070935-signed-shortcut-lost
format: 2
title: PunksDed holders whose accounts take real code lose relayed NFT actions
status: confirmed
severity: INFORMATIONAL
justification: Only relayed actions stop for a holder whose account takes real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d0709351f7b04155e793100cefb22c04c6c765a'
  name: PunksDed
  code: verified
  code_url: https://etherscan.io/address/0x0d0709351f7b04155e793100cefb22c04c6c765a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc3b94e21337e9c07dabadbf299c8590cf7d2efbf'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Tell holders to transfer or approve by a direct call once their account takes real code; relayed signatures
  stop working.
evidence_level: source
checks:
- id: recover
  source: '0x0d0709351f7b04155e793100cefb22c04c6c765a'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: ecrecover(
  says: verify compares the user named in the call with the address recovered by ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x0d0709351f7b04155e793100cefb22c04c6c765a'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature check, the contract calls itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x0d0709351f7b04155e793100cefb22c04c6c765a'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself is treated as the appended user's
  for:
  - action
  - what
- id: direct
  source: '0x0d0709351f7b04155e793100cefb22c04c6c765a'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the owner's or an approved caller's direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: holder
  call: '0x0d0709351f7b04155e793100cefb22c04c6c765a'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x09aa16D637a119888a932401a665b22844d88C21'
  says: the NFTs belong to holders, not to the contract's owner
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0d070935, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: kept
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: executeMetaTransaction requires the named user to equal the ecrecover result and then runs the call as that user (self-call with the user appended, read back as the sender); transferFrom accepts the owner or an approved caller directly; ownerOf shows a holder other than the contract owner."
  claims: "c6e91427d4a7d6dde3f1a39381527fe230448c7d84cd480ed4dc7d9cacbaf86f"
related: []
---

## What happens

PunksDed is an NFT collection that lets a relayer act for a holder when the holder signs the call with ECDSA. A holder whose account takes real code can no longer sign such calls; an EIP-7702 delegation keeps working, and direct transfers and approvals stay open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x0d0709351f7b04155e793100cefb22c04c6c765a#code) requires the named user to equal the address recovered with ecrecover, then runs the call as that user.
- [transferFrom](https://etherscan.io/address/0x0d0709351f7b04155e793100cefb22c04c6c765a#code) accepts the token's owner or an approved caller directly, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds the EIP-712 hash of (nonce, userAddress, functionSignature), and verify (lines 89-105) requires userAddress == ecrecover(hash, v, r, s). It then calls the contract itself with userAddress appended; ContextMixin.msgSender (lines 11-20) reads that appended address when msg.sender is the contract, and ERC721Tradable overrides _msgSender with it, so ERC-721 approve, setApprovalForAll and transferFrom treat the relayed call as the holder's. The same functions accept the holder's direct call (ERC721.sol line 158). Under EIP-8151 a holder whose account has real code no longer recovers, so only the relayed path stops.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: verify (lines 89-105) only compares with ecrecover.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas; the scanner found no gas constant.
- Ruled out: anything locked: transfers and approvals take a direct call; the contract holds no ETH at the block.
- Ruled out: a closed path: both sales are off at the block, but executeMetaTransaction and transfers have no switch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
