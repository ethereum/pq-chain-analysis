---
id: complianceoracle-cd422657-signed-shortcut-lost
format: 2
title: Compliance oracle loses signed attestations if its operator takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path stops if the operator's account takes real code; direct writes and setOperator
  remain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd422657029cefe1e8ecbec22b9a6770ac63515e'
  name: ComplianceOracle
  code: verified
  code_url: https://etherscan.io/address/0xcd422657029cefe1e8ecbec22b9a6770ac63515e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x13bc1415e7167959922a696f438b7b6e2703eac7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Write records with updateCompliance, or set a new operator with setOperator, before the operator's account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xcd422657029cefe1e8ecbec22b9a6770ac63515e'
  file: src/ComplianceOracle.sol
  line: 316
  has: address signer = ecrecover(digest, v, r, s);
  says: the attestation signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xcd422657029cefe1e8ecbec22b9a6770ac63515e'
  file: src/ComplianceOracle.sol
  line: 143
  has: 'require(signer == operator, "ComplianceOracle: invalid operator signature");'
  says: the recovered signer must equal the stored operator
  for:
  - evidence-1
  - justification
  - what
- id: anyone
  source: '0xcd422657029cefe1e8ecbec22b9a6770ac63515e'
  file: src/ComplianceOracle.sol
  lines:
  - 112
  - 121
  has: ) external whenNotPaused {
  says: submitAttestation has no caller check; anyone submits it while not paused
  for:
  - what
- id: direct
  source: '0xcd422657029cefe1e8ecbec22b9a6770ac63515e'
  file: src/ComplianceOracle.sol
  lines:
  - 164
  - 177
  has: _records[account] = ComplianceRecord(status, riskScore, jurisdiction, investorType, ts);
  says: updateCompliance writes the same record by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-operator
  source: '0xcd422657029cefe1e8ecbec22b9a6770ac63515e'
  file: src/ComplianceOracle.sol
  line: 170
  has: ) external onlyOperator whenNotPaused {
  says: updateCompliance is called by the operator itself
  for:
  - action
  - evidence-2
  - what
- id: rotate
  source: '0xcd422657029cefe1e8ecbec22b9a6770ac63515e'
  file: src/ComplianceOracle.sol
  lines:
  - 266
  - 270
  has: function setOperator(address newOperator) external onlyOwner {
  says: the owner can replace the operator
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xcd422657029cefe1e8ecbec22b9a6770ac63515e'
  fn: owner()(address)
  is: '0x13bc1415e7167959922a696f438b7b6e2703eac7'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-eoa
  nonce: '0x13bc1415e7167959922a696f438b7b6e2703eac7'
  min: 27
  says: the owner has sent transactions and is live
  for:
  - action
- id: operator
  call: '0xcd422657029cefe1e8ecbec22b9a6770ac63515e'
  fn: operator()(address)
  is: '0x9afdb24a65c4059129392c1919ea2697a69bdc4d'
  says: the operator at the block
  for:
  - notes
- id: operator-code
  code: '0x9afdb24a65c4059129392c1919ea2697a69bdc4d'
  is: empty
  says: the operator's account has no code yet
  for:
  - notes
- id: paused
  call: '0xcd422657029cefe1e8ecbec22b9a6770ac63515e'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcd422657029cefe1e8ecbec22b9a6770ac63515e'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-cd422657, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ComplianceOracle: an attestation needs the operator''s ECDSA signature, and the operator can write
    the same record by a direct call: PQ-19, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitAttestation needs the operator's ecrecover match; the operator writes the same record by updateCompliance: PQ-19, INFORMATIONAL."
  claims: "112e3ff0f596d45e153de59fca1449558db831ad3da66b0eb9afd1319888e951"
related: []
---

## What happens

This oracle stores compliance records that anyone can submit with an attestation signed by its operator key. If the operator's account takes real code, those signatures stop counting; an EIP-7702 delegation keeps working. The operator can still write records directly. It is not paused.

## Evidence

- [submitAttestation](https://etherscan.io/address/0xcd422657029cefe1e8ecbec22b9a6770ac63515e#code) recovers the signer with ecrecover and requires it to be the stored operator.
- [updateCompliance](https://etherscan.io/address/0xcd422657029cefe1e8ecbec22b9a6770ac63515e#code) lets the operator write the same record by a direct call; the owner can replace the operator with setOperator.

## Reviewer notes

### Mechanism

submitAttestation (lines 112-152) has no caller check: it builds an EIP-712 digest, recovers the signer with ecrecover in _recover (lines 299-319) and requires it to equal the stored operator (line 143), then stores the record. updateCompliance and batchUpdateCompliance (lines 164-204) write the same record behind onlyOperator (msg.sender == operator, line 74), so the operator keeps the act by a direct call; the direct write stamps block.timestamp instead of a signed timestamp. setOperator (lines 266-270) lets the owner replace the operator. At the block the owner is 0x13bc1415e7167959922a696f438b7b6e2703eac7, an account without code that has sent 27 transactions; the operator is 0x9afdb24a65c4059129392c1919ea2697a69bdc4d, without code, and has sent none (presumed live). The contract is not paused. Under the amended text the operator's account can vouch in the transaction that submits its attestation, and the direct path was never lost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: _recover uses only ecrecover (lines 299-319).
- Ruled out: PQ-17 (rotate before migrating): the operator can do the same act by a direct call, so the signed shortcut is what is lost; setOperator also lets the owner rotate the key.
- Ruled out: a rated issue: no fixed gas amount (a plain Solidity ecrecover forwards all gas), and no signature another party already acted on is checked later.
- Ruled out: funds at risk: the contract has no payable or withdrawal function and holds no ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
