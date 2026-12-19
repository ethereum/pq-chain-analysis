---
id: buyandburn-54c05766-rotate-signer-before-migrating
format: 2
title: Burn operator key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the operator's account takes real code, and the owner can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54c0576639d607cc5a44f418a50f5c07794e34a1'
  name: BuyAndBurn
  code: verified
  code_url: https://etherscan.io/address/0x54c0576639d607cc5a44f418a50f5c07794e34a1#code
  copies: 1
  admin: '0xb8a42fe852737e79c03b8172ea1531c69a79f2d2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setBurnOperator with a new key before the burn operator's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x54c0576639d607cc5a44f418a50f5c07794e34a1'
  file: contracts/BuyAndBurn.sol
  line: 125
  has: contract BuyAndBurn is SignatureVerification
  says: the contract's declared name
  for:
  - name
- id: commit
  source: '0x54c0576639d607cc5a44f418a50f5c07794e34a1'
  file: contracts/BuyAndBurn.sol
  line: 273
  has: _verifyMinBurn(minBurn, nonce, deadline, signature, _burnOperator);
  says: commitBurn passes the stored operator as the expected signer
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x54c0576639d607cc5a44f418a50f5c07794e34a1'
  file: contracts/SignatureVerification.sol
  line: 30
  has: recovered = digest.recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x54c0576639d607cc5a44f418a50f5c07794e34a1'
  file: contracts/SignatureVerification.sol
  line: 52
  has: if (recovered != expected) {
  says: the recovered address is compared with the expected signer
  for:
  - evidence-1
  - what
- id: op-fn
  source: '0x54c0576639d607cc5a44f418a50f5c07794e34a1'
  file: contracts/BuyAndBurn.sol
  line: 256
  has: function burnOperator() external view returns (address) {
  says: burnOperator is the getter of the stored operator
  for:
  - what
- id: operator
  call: '0x54c0576639d607cc5a44f418a50f5c07794e34a1'
  fn: burnOperator()(address)
  is: '0xb8a42fe852737e79c03b8172ea1531c69a79f2d2'
  says: the stored operator at the block
  for:
  - what
- id: op-code
  code: '0xb8a42fe852737e79c03b8172ea1531c69a79f2d2'
  is: empty
  says: the operator account holds no code at the block
  for:
  - justification
  - what
- id: op-nonce
  nonce: '0xb8a42fe852737e79c03b8172ea1531c69a79f2d2'
  min: 1
  says: the operator account has sent transactions
  for:
  - what
- id: owner
  call: '0x54c0576639d607cc5a44f418a50f5c07794e34a1'
  fn: owner()(address)
  is: '0xb8a42fe852737e79c03b8172ea1531c69a79f2d2'
  says: the owner at the block
  for:
  - justification
- id: rotate-fn
  source: '0x54c0576639d607cc5a44f418a50f5c07794e34a1'
  file: contracts/BuyAndBurn.sol
  line: 252
  has: function setBurnOperator(address burnOperator_) external onlyOwner {
  says: setBurnOperator is guarded by onlyOwner
  for:
  - action
- id: rotate-guard
  call: '0x54c0576639d607cc5a44f418a50f5c07794e34a1'
  fn: setBurnOperator(address)
  args:
  - '0xb8a42fe852737e79c03b8172ea1531c69a79f2d2'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: setBurnOperator reverts for a caller that is not the owner
  for:
  - action
  - justification
- id: rotate-ok
  call: '0x54c0576639d607cc5a44f418a50f5c07794e34a1'
  data: '0xd03122a8000000000000000000000000b8a42fe852737e79c03b8172ea1531c69a79f2d2'
  reverts: false
  from: '0xb8a42fe852737e79c03b8172ea1531c69a79f2d2'
  says: the same call from the owner passes
  for:
  - action
  - justification
- id: last-src
  source: '0x54c0576639d607cc5a44f418a50f5c07794e34a1'
  file: contracts/BuyAndBurn.sol
  line: 139
  has: uint256 public lastBurnTime;
  says: lastBurnTime is a public variable
  for:
  - what
- id: last
  call: '0x54c0576639d607cc5a44f418a50f5c07794e34a1'
  fn: lastBurnTime()(uint256)
  is: 1733893751
  says: lastBurnTime at the block
  for:
  - what
- id: interval-src
  source: '0x54c0576639d607cc5a44f418a50f5c07794e34a1'
  file: contracts/BuyAndBurn.sol
  line: 148
  has: uint256 public burnInterval;
  says: burnInterval is a public variable
  for:
  - what
- id: interval
  call: '0x54c0576639d607cc5a44f418a50f5c07794e34a1'
  fn: burnInterval()(uint256)
  is: 60
  says: burnInterval at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x54c05766, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Nothing breaks unless the operator''s account takes real code, and the owner
    can replace the key.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: commitBurn (BuyAndBurn.sol:273) passes _burnOperator, returned by burnOperator() (line 256), to ECDSA recover and compare; operator has no code; owner-only setBurnOperator rotates it."
  claims: "eeb597064e92543fa90092d109887952294e71309ea5e5839278b50d878747dd"
related: []
---

## What happens

commitBurn checks its signature with ECDSA against the address burnOperator returns. That address holds no code and has sent transactions. An account that takes real code stops being accepted. lastBurnTime reads 1733893751; burnInterval reads 60.

## Evidence

- [commitBurn](https://etherscan.io/address/0x54c0576639d607cc5a44f418a50f5c07794e34a1#code) passes the stored operator to a check that recovers the signer with ECDSA.

## Reviewer notes

### Mechanism

commit and ecdsa and compare show the signed call recovering with ECDSA and comparing with the operator; rotate-fn, rotate-guard and rotate-ok show who can replace it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: operator and op-code and op-nonce read the current operator, its code and nonce.
- Ruled out: owner reads the owner; rotate-guard shows setBurnOperator reverts for another caller.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
