---
id: contract-258399d5-rotate-signer-before-migrating
format: 2
title: NFT sale's whitelist signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Whitelist mints stop if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x258399d5f1f80773a8c2f671653fcd00750229f7'
  code: bytecode
  code_url: https://etherscan.io/address/0x258399d5f1f80773a8c2f671653fcd00750229f7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xad23a77d8dcd9c8c2681ad8f7234c94c33057e71'
value:
  usd: 4331
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new whitelist signer with the owner's setter before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: sig
  bytecode: '0x258399d5f1f80773a8c2f671653fcd00750229f7'
  has: '0x21736967'
  says: the code holds the revert text "!sig" of the signer comparison
  for:
  - evidence-1
  - justification
  - what
- id: whitelist
  says: the whitelist mint function is in the code
  bytecode: '0x258399d5f1f80773a8c2f671653fcd00750229f7'
  has: '0x63b55b9227'
  for:
  - evidence-1
  - what
- id: setter
  says: the signer setter function is in the code
  bytecode: '0x258399d5f1f80773a8c2f671653fcd00750229f7'
  has: '0x63a7ecd37e'
  for:
  - action
  - evidence-1
  - justification
- id: ownable
  bytecode: '0x258399d5f1f80773a8c2f671653fcd00750229f7'
  has: '0x4f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572'
  says: owner-only functions revert for other callers
  for:
  - action
  - evidence-1
- id: signer
  storage: '0x258399d5f1f80773a8c2f671653fcd00750229f7'
  slot: '0x6'
  is: '0x000000000000000000000000102424f32dd34d015f039cda485634d514da0353'
  says: the stored whitelist signer
  for:
  - what
- id: owner
  call: '0x258399d5f1f80773a8c2f671653fcd00750229f7'
  fn: owner()(address)
  is: '0xad23a77d8dcd9c8c2681ad8f7234c94c33057e71'
  says: the owner who can replace the signer
  for:
  - action
  - justification
- id: no1271
  absent: true
  says: no ERC-1271 selector in the code
  bytecode: '0x258399d5f1f80773a8c2f671653fcd00750229f7'
  has: '0x631626ba7e'
  for:
  - what
- id: nft
  call: '0x106a40b30c71e2e6518756637e846e80600a89b4'
  fn: name()(string)
  is: STARBabies
  says: the NFT this sale mints
  for:
  - what
- id: supply
  call: '0x106a40b30c71e2e6518756637e846e80600a89b4'
  fn: totalSupply()(uint256)
  is: '917'
  says: 917 minted at the block
  for:
  - what
- id: cap
  call: '0x258399d5f1f80773a8c2f671653fcd00750229f7'
  fn: maxCap()(uint256)
  is: '3000'
  says: the sale cap
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-258399d5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified STARBabies NFT sale: whitelist mints need a signature from a stored signer key that
    the live owner can replace; minting can still run (both start dates passed, no end, 917 of 3,000 minted, the
    sale still holds the mint role). Re-rated from LOW to INFORMATIONAL PQ-17; no calls in 90 days; holds 2.4 ETH
    (whose open: an ownerWithdraw(uint256,address,address) exists, its effect unread). Stays a candidate (bytecode
    only). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stored, owner-replaceable whitelist signer compared after ECDSA recovery with no ERC-1271 path: PQ-17 migration notice, INFORMATIONAL, liveness, rotate-signer action; every claim is backed by checks that passed on the node."
  claims: "266464205d29e7bb55e9d38700c49fbe9a664ebc0bd37ea71777c532dd4e702b"
related: []
---

## What happens

This sale contract mints STARBabies NFTs; its whitelist mint requires an ECDSA signature from one signer key kept in storage. If that signer's account takes real code, whitelist mints fail; an EIP-7702 delegation keeps working. No call to it in 90 days; 917 of 3,000 minted.

## Evidence

- [Bytecode](https://etherscan.io/address/0x258399d5f1f80773a8c2f671653fcd00750229f7#code): the whitelist mint rejects a signature not from the stored signer with "!sig"; the owner-only setter replaces that signer.

## Reviewer notes

### Mechanism

Decompiled: whitelist mint 0xb55b9227(address,uint256,bool,bytes) checks the start date and maxCap, recovers an ECDSA signature (OpenZeppelin ECDSA, all gas to the precompile) over the minter's parameters and requires the result to equal signer() (slot 6), else reverts '!sig'; then mints up to the signed allowance via the NFT's mintByRole. 0xa7ecd37e(address) writes slot 6 behind onlyOwner. Owner is an EOA (0xad23...7e71, nonce 18). The public mint 0x40c10f19 needs no signature but is a different act (paid, capped per call), not the signed allowance. Signer 0x1024...0353 has no code and nonce 0: it only signs off chain.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent and the decompiled path has no code-size branch.
- Ruled out: Fixed gas: the recovery staticcall uses GAS (5afa), not a constant.
- Ruled out: Closed path: start dates are past, cap 3,000 not reached, owner is a live EOA that can also move dates and cap.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
