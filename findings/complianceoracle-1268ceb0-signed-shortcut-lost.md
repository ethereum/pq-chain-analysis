---
id: complianceoracle-1268ceb0-signed-shortcut-lost
format: 2
title: Signed compliance attestations stop if the operator's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the operator moves to real code; it can still write records directly, and the owner
  can replace it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1268ceb0b2def7fea3e01b439696c86c89cce9f7'
  name: ComplianceOracle
  code: verified
  code_url: https://etherscan.io/address/0x1268ceb0b2def7fea3e01b439696c86c89cce9f7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x13bc1415e7167959922a696f438b7b6e2703eac7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Write records with updateCompliance, or replace the operator with setOperator, before the operator's account
  takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1268ceb0b2def7fea3e01b439696c86c89cce9f7'
  file: src/ComplianceOracle.sol
  lines:
  - 128
  - 129
  has: 'require(signer == operator, "ComplianceOracle: invalid operator signature");'
  says: the recovered signer must equal the stored operator
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1268ceb0b2def7fea3e01b439696c86c89cce9f7'
  file: src/ComplianceOracle.sol
  line: 278
  has: address signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover, with no other path
  for:
  - evidence-1
  - what
- id: anyone
  source: '0x1268ceb0b2def7fea3e01b439696c86c89cce9f7'
  file: src/ComplianceOracle.sol
  lines:
  - 109
  - 116
  has: ) external whenNotPaused {
  says: submitAttestation has no caller gate beyond the pause
  for:
  - what
- id: push
  source: '0x1268ceb0b2def7fea3e01b439696c86c89cce9f7'
  file: src/ComplianceOracle.sol
  lines:
  - 150
  - 159
  has: onlyOperator
  says: updateCompliance lets the operator write a record by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setop
  source: '0x1268ceb0b2def7fea3e01b439696c86c89cce9f7'
  file: src/ComplianceOracle.sol
  lines:
  - 228
  - 232
  has: function setOperator(address newOperator) external onlyOwner {
  says: the owner replaces the operator
  for:
  - action
  - evidence-2
  - justification
- id: operator
  call: '0x1268ceb0b2def7fea3e01b439696c86c89cce9f7'
  fn: operator()(address)
  is: '0x9afdb24a65c4059129392c1919ea2697a69bdc4d'
  says: the operator set at the block
  for:
  - what
- id: op-code
  code: '0x9afdb24a65c4059129392c1919ea2697a69bdc4d'
  is: empty
  says: the operator's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x1268ceb0b2def7fea3e01b439696c86c89cce9f7'
  fn: owner()(address)
  is: '0x13bc1415e7167959922a696f438b7b6e2703eac7'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x13bc1415e7167959922a696f438b7b6e2703eac7'
  is: 27
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: op-nonce
  nonce: '0x9afdb24a65c4059129392c1919ea2697a69bdc4d'
  is: 0
  says: the operator has sent no transaction
  for:
  - notes
- id: open
  call: '0x1268ceb0b2def7fea3e01b439696c86c89cce9f7'
  fn: paused()(bool)
  is: false
  says: the oracle is not paused at the block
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
- who: r-1268ceb0, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ComplianceOracle. The operator can write a record by a signed attestation or by a direct call, so
    a migrating operator loses only the shortcut: moved to PQ-19, INFORMATIONAL. The author left one question open:
    whether the contract was ever used. Answered by the reader from XATU''s logs: four records, all in the five
    blocks after deployment, and none later. The refuter agreed with the card before that edit.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitAttestation requires ecrecover to equal the operator; updateCompliance writes the same record by a direct call: PQ-19, not a stored-signer notice."
  claims: "545a3b3bbc86e05f05640400059a2996a506a600cddd20d9f7847ee259d3d67d"
related: []
---

## What happens

This oracle stores compliance records. Anyone can submit a record the operator signed, and the operator can also write one by a direct call. If the operator's account takes real code, its signatures stop counting; the direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- [submitAttestation](https://etherscan.io/address/0x1268ceb0b2def7fea3e01b439696c86c89cce9f7#code) recovers the signer with ecrecover and requires it to equal the stored operator.
- [updateCompliance](https://etherscan.io/address/0x1268ceb0b2def7fea3e01b439696c86c89cce9f7#code) lets the operator write a record directly; setOperator lets the owner replace the operator.

## Reviewer notes

### Mechanism

submitAttestation (lines 109-138) has no caller gate beyond whenNotPaused: anyone submits an EIP-712 attestation. It recovers the signer with ecrecover in _recover (lines 261-281) and requires signer == operator (line 129), then stores the record. updateCompliance and batchUpdateCompliance (lines 150-182) let the operator write the same record by a direct call (onlyOperator), with block.timestamp as the time instead of a signed one. setOperator (lines 228-232) lets the owner replace the operator. At the block: not paused; operator 0x9afdb24a65c4059129392c1919ea2697a69bdc4d has no code and has sent no transaction; owner 0x13bc1415e7167959922a696f438b7b6e2703eac7 has no code and has sent 27 transactions. The contract holds no ETH or priced tokens; nothing at stake is shown. Used, as far as its logs show, only for four records in blocks 24,777,861 to 24,777,865, three of them for the test addresses 1 to 3, all written right after deployment (XATU's logs up to the block).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: _recover (lines 261-281) only calls ecrecover.
- Ruled out: a rotate-signer notice (stored key replaced by setOperator): the operator keeps the same act by a direct call (updateCompliance), so the signed path is a shortcut beside it.
- Ruled out: anything failing with nobody migrating: the code forwards no fixed gas to ecrecover (plain Solidity ecrecover call) and no replay is listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
