---
id: feeresolver-517edf73-rotate-signer-before-migrating
format: 2
title: FeeResolver fee signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x517edf73159b3f02ee730abf5930240387655454'
  name: FeeResolver
  code: verified
  code_url: https://etherscan.io/address/0x517edf73159b3f02ee730abf5930240387655454#code
  copies: 1
  upgradeable: 'no'
  admin: '0x31c44a17aa2e639b40f33da805cb1db55d969693'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setASigner or setBSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x517edf73159b3f02ee730abf5930240387655454'
  file: contracts/FeeResolver.sol
  line: 125
  has: address signer = ECDSA.recover(prefixedHash, args[args.length - 1]);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x517edf73159b3f02ee730abf5930240387655454'
  file: contracts/FeeResolver.sol
  line: 126
  has: require(signer == requiredSigner, "R sig");
  says: the recovered address must equal the required signer
  for:
  - evidence-1
  - justification
  - what
- id: usea
  source: '0x517edf73159b3f02ee730abf5930240387655454'
  file: contracts/FeeResolver.sol
  line: 141
  has: validateSignature(args, A_SIGNER);
  says: one branch requires the A signer
  for:
  - what
- id: useb
  source: '0x517edf73159b3f02ee730abf5930240387655454'
  file: contracts/FeeResolver.sol
  line: 144
  has: validateSignature(args, B_SIGNER);
  says: the other branch requires the B signer
  for:
  - what
- id: seta
  source: '0x517edf73159b3f02ee730abf5930240387655454'
  file: contracts/FeeResolver.sol
  line: 91
  has: function setASigner (address _signer) external onlyOwner {
  says: only the owner replaces the A signer
  for:
  - action
  - justification
- id: setb
  source: '0x517edf73159b3f02ee730abf5930240387655454'
  file: contracts/FeeResolver.sol
  line: 95
  has: function setBSigner (address _signer) external onlyOwner {
  says: only the owner replaces the B signer
  for:
  - action
  - justification
- id: owner
  call: '0x517edf73159b3f02ee730abf5930240387655454'
  fn: owner()(address)
  is: '0x31c44A17aa2E639B40f33DA805CB1DB55d969693'
  says: the owner is this address
  for:
  - action
  - justification
- id: enabled
  call: '0x517edf73159b3f02ee730abf5930240387655454'
  fn: ENABLED()(bool)
  is: 'true'
  says: the fee path is enabled
  for:
  - what
- id: asigner
  call: '0x517edf73159b3f02ee730abf5930240387655454'
  fn: A_SIGNER()(address)
  is: '0xAA3d85aD9D128DFECb55424085754F6dFa643eb1'
  says: the A signer is set
  for:
  - what
- id: bsigner
  call: '0x517edf73159b3f02ee730abf5930240387655454'
  fn: B_SIGNER()(address)
  is: '0xAA3d85aD9D128DFECb55424085754F6dFa643eb1'
  says: the B signer is set
  for:
  - what
- id: acode
  code: '0xaa3d85ad9d128dfecb55424085754f6dfa643eb1'
  is: empty
  says: the signer account has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x517edf73, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that its
    owner can replace; the signer''s account state and the live/dormant/closed state are stated from checks; refuter
    agreed, no objections.'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateSignature (FeeResolver.sol:125-126) ECDSA-recovers and compares to A_SIGNER/B_SIGNER, owner-only setters (91,95); ENABLED true and signer without code were read."
  claims: "0496ce8319e07e6a4757e08eb7371cc9c2544c3a1f98d11490e3256f0e923db0"
related: []
---

## What happens

FeeResolver accepts a fee override only if its signature recovers by ECDSA to the stored A signer or B signer. A signer account that takes real code stops matching. The signers read have no code today, and the fee path is enabled.

## Evidence

- [validateSignature](https://etherscan.io/address/0x517edf73159b3f02ee730abf5930240387655454#code) recovers the signature with ECDSA and requires it to equal the signer it is given.

## Reviewer notes

### Mechanism

recover: the signature is recovered by ECDSA. cmp: the result must equal the required signer. usea and useb: getFee passes the stored A signer or B signer. seta and setb: only the owner replaces them; owner reads the owner. enabled, asigner, bsigner, acode: state read at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: recover and cmp show a plain ECDSA comparison and no other path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
