---
id: autopilot-1dc28eb9-rotate-signer-before-migrating
format: 2
title: Autopilot's signed weight updates stop for a signer that takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed route stops for a signer that takes real code; the index owner can set weights directly,
  so nothing locks.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1dc28eb93ef0d4fa69bb824de2c6ab00d7954a0c'
  name: Autopilot
  code: verified
  code_url: https://etherscan.io/address/0x1dc28eb93ef0d4fa69bb824de2c6ab00d7954a0c#code
  copies: 1
  admin: '0xcf6d0258b0d84538295b552bf51250c72eea3d64'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace any weights signer with setDefaultWeightsSigner or setConfig before moving that key's account to
  real code.
evidence_level: source
checks:
- id: code-here
  code: '0x1dc28eb93ef0d4fa69bb824de2c6ab00d7954a0c'
  is: contract
  bytes: 23193
  says: 'the address runs its own 23,193 bytes of code: not a proxy and not a delegation'
  for:
  - notes
- id: refresh
  source: '0x1dc28eb93ef0d4fa69bb824de2c6ab00d7954a0c'
  file: src/Autopilot.sol
  line: 352
  has: function refreshWeights(address index, uint16[] calldata weightsBps, uint256 deadline, bytes calldata sig)
  says: refreshWeights is the signed path
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1dc28eb93ef0d4fa69bb824de2c6ab00d7954a0c'
  file: src/Autopilot.sol
  line: 363
  has: (address recovered, ECDSA.RecoverError err,) = ECDSA.tryRecover(digest, sig);
  says: the signature is recovered with the ECDSA library
  for:
  - evidence-1
  - what
- id: signer-choice
  source: '0x1dc28eb93ef0d4fa69bb824de2c6ab00d7954a0c'
  file: src/Autopilot.sol
  lines:
  - 361
  - 362
  has: address signer = config[index].weightsSigner;
  says: the expected signer is the index's stored signer, or the default when it is zero
  for:
  - what
- id: compare
  source: '0x1dc28eb93ef0d4fa69bb824de2c6ab00d7954a0c'
  file: src/Autopilot.sol
  line: 364
  has: recovered != signer
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: setter-default
  source: '0x1dc28eb93ef0d4fa69bb824de2c6ab00d7954a0c'
  file: src/Autopilot.sol
  line: 384
  has: function setDefaultWeightsSigner(address signer) external onlyOwner {
  says: the owner replaces the default signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-config
  source: '0x1dc28eb93ef0d4fa69bb824de2c6ab00d7954a0c'
  file: src/Autopilot.sol
  line: 267
  has: function setConfig(address index, Config calldata c) external onlyConfigOwner(index) {
  says: an index's config owner replaces its signer
  for:
  - action
- id: owner
  call: '0x1dc28eb93ef0d4fa69bb824de2c6ab00d7954a0c'
  fn: owner()(address)
  is: '0xCf6D0258b0d84538295B552bF51250c72eEA3d64'
  says: the owner that can replace the default signer is a live account
  for:
  - action
  - evidence-2
  - justification
- id: default-signer
  call: '0x1dc28eb93ef0d4fa69bb824de2c6ab00d7954a0c'
  fn: defaultWeightsSigner()(address)
  is: '0xC7D05bbEABf5d09BA5842A593bD9C32D8007f924'
  says: the default signer set at the block
  for:
  - notes
- id: enrolled-count
  call: '0x1dc28eb93ef0d4fa69bb824de2c6ab00d7954a0c'
  fn: enrolledCount()(uint256)
  is: '0'
  says: no index is enrolled at the block
  for:
  - evidence-3
  - what
- id: index-count
  call: '0xc88aaead4fc24b960643b60f838a501ef7163c12'
  fn: indexCount()(uint256)
  is: '0'
  says: the factory has created no index at the block
  for:
  - evidence-3
- id: create-index
  source: '0x1dc28eb93ef0d4fa69bb824de2c6ab00d7954a0c'
  file: src/IndexFactory.sol
  line: 89
  has: function createIndex(Types.CreateParams calldata p) external returns (address index) {
  says: anyone can create an index
  for:
  - evidence-3
  - what
- id: set-target
  source: '0x1dc28eb93ef0d4fa69bb824de2c6ab00d7954a0c'
  file: src/IndexToken.sol
  line: 607
  has: function setTargetWeights(uint16[] calldata weightsBps) external onlyOwnerOrOperator {
  says: the index owner can set the weights without the signed route
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1dc28eb9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1 / what-3: the card never states the state at the block — the factory has created no index
    (indexCount 0) and none is enrolled (enrolledCount 0), so refreshWeights reverts NotEnrolled for every call
    and no weights signer has anything to sign; the card should say the signed path is dormant and that anyone can
    open it by creating or enrolling an index, as create is permissionless.; title / what-1: ''must rotate'' and
    the notice as written imply an index''s weights stop moving without it; the in (the card was edited after this
    answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Autopilot applies a weight update when a stored weights signer signs it: refreshWeights (src/Autopilot.sol
    line 352) takes the index''s weightsSigner or the default (lines 361-362), recovers with ECDSA.tryRecover (line
    363) and requires that address (line 364); setDefaultWeightsSigner (line 384, onlyOwner) and setConfig (line
    267, onlyConfigOwner) replace it. PQ-17, INFORMATIONAL (the row was LOW). The refuter objected that the draft
    never stated the state at the block and implied a right was lost: I added that no index is enrolled and the
    factory has created none (enrolledCount 0, indexCount 0), that createIndex and enroll are open to anyone so
    the route can be opened, and that IndexToken.setTargetWeights is open to the index owner, so nothing is locked;
    I retitled it from ''must rotate'' to the signed route stopping. The refuter''s 16 checks stand in refute-before-edit.json.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refreshWeights recovers with ECDSA and requires the stored signer (Autopilot.sol:363-364), the owner can replace it, and the card states that no index is enrolled at the block."
  claims: "e8a9d7df6114dc38a39b3f407af79672cfc483cdc84609e8ae43b1f5818bb057"
related: []
---

## What happens

Autopilot applies a weight update when a stored weights signer signs it. It recovers the signer and requires it to equal the index's signer, or the default. No index is enrolled at the block and anyone can create one; a signer that takes real code cannot then sign until replaced.

## Evidence

- [refreshWeights](https://etherscan.io/address/0x1dc28eb93ef0d4fa69bb824de2c6ab00d7954a0c#code) recovers the signer and requires it to equal the stored weights signer.
- [setDefaultWeightsSigner](https://etherscan.io/address/0x1dc28eb93ef0d4fa69bb824de2c6ab00d7954a0c#code) replaces the default signer, and the owner at the block is a live account.
- [No index is enrolled](https://etherscan.io/address/0x1dc28eb93ef0d4fa69bb824de2c6ab00d7954a0c#code) and the factory has created none at the block, so anyone can open the signed route.

## Reviewer notes

### Mechanism

refreshWeights (src/Autopilot.sol line 352) builds the weights digest with the index nonce (line 360), takes the index's stored weightsSigner or the contract default when it is zero (lines 361-362), recovers the signer with ECDSA.tryRecover (line 363) and reverts unless the recovered address equals that signer (line 364). setDefaultWeightsSigner (line 384, onlyOwner) replaces the default, and setConfig (line 267, onlyConfigOwner) replaces an index's signer. The owner at the block is 0xCf6D0258b0d84538295B552bF51250c72eEA3d64 and the default signer is 0xC7D05bbEABf5d09BA5842A593bD9C32D8007f924.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ECDSA.tryRecover is called from Solidity, which forwards all gas.
- Ruled out: An ERC-1271 path: the recovered address is compared with the stored signer and the signer account is never asked.
- Ruled out: A signer no function replaces: setDefaultWeightsSigner and setConfig replace it, and the owner is a live account.
- Ruled out: A path closed for good: no index is enrolled at the block, but createIndex and enroll are open to anyone, so the notice stands with the dormancy stated.
- Ruled out: A right lost without the signature: IndexToken.setTargetWeights is open to the index owner or an operator, so the weights can be set without the signed route.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
