---
id: contract-8377d393-rotate-signer-before-migrating
format: 2
title: Market-maker vault stops approving orders if its operator key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the operator moves to real code; the owner Safe can flag another first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  code: bytecode
  code_url: https://etherscan.io/address/0x8377d393cca7ee75b4e91c612a967e89442d460d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
value:
  usd: 315195
  basis: held
activity: {}
impact: liveness
action: Have owner Safe 0x91fd0998 flag a new operator with setOperator before 0x26979b49 moves to real code.
evidence_level: bytecode
checks:
- id: op
  call: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  fn: isOperator(address)(bool)
  args:
  - '0x26979b49c7ddaf0cbdc48923f57cec2eaaae65f5'
  is: 'true'
  says: the key recovered in recent orders is an operator
  for:
  - what
- id: op-cannot-set
  call: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  data: '0x558a729700000000000000000000000026979b49c7ddaf0cbdc48923f57cec2eaaae65f50000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26979b49c7ddaf0cbdc48923f57cec2eaaae65f5'
  reverts_with: '0x118cdaa700000000000000000000000026979b49c7ddaf0cbdc48923f57cec2eaaae65f5'
  says: the operator itself cannot call setOperator (owner only)
  for:
  - action
  - what
- id: owner
  call: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  fn: owner()(address)
  is: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  says: the owner is 0x91fd0998
  for:
  - action
  - justification
  - what
- id: rec
  bytecode: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  has: 604051602081039080840390855afa
  says: the vault's code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owners must sign
  for:
  - action
  - what
- id: unset
  call: '0x8377d393cca7ee75b4e91c612a967e89442d460d'
  data: '0x558a729700000000000000000000000026979b49c7ddaf0cbdc48923f57cec2eaaae65f50000000000000000000000000000000000000000000000000000000000000000'
  from: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  is: 0x
  says: a call from the owner Safe to setOperator(0x26979b49, false) succeeds at the block
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterN2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Market-maker vault stops approving orders if its operator key takes real code. This vault approves
    orders as an ERC-1271 maker only when an ECDSA signature recovers to a flagged operator, such as 0x26979b49….
    If that key''s account takes real code, its orders fail until the owner, a 2-of-5 Safe, flags another operator.
    Have owner Safe 0x91fd0998 flag a new operator with setOperator before 0x26979b49 moves to real code. INFORMATIONAL
    PQ-17 (candidate), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This vault approves orders as an ERC-1271 maker only when an ECDSA signature recovers to a flagged operator, such as 0x26979b49…. If that key's account takes real code, its orders fail until the owner, a 2-of-5 Safe, flags another operator.

## Evidence

- [The vault](https://etherscan.io/address/0x8377d393cca7ee75b4e91c612a967e89442d460d#code) recovers the signer with ecrecover; setOperator from its owner Safe succeeds at the block.

## Reviewer notes

### Mechanism

isValidSignature recovers the signer with the ecrecover precompile (all gas) and accepts it only if flagged in the operator mapping, which setOperator writes (owner only). The owner is Safe 0x91fd0998 (2 of 5).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: the check holds only the ECDSA recovery and the operator flag.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
