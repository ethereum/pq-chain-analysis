---
id: rollupv1-367c1eaf-rotate-signer-before-migrating
format: 2
title: 'Payy rollup: replace a validator before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once validators take real code; the owner can install a new validator set with setValidators.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  name: RollupV1
  code: verified
  code_url: https://etherscan.io/address/0x7d8837b547f4fea0053571cb149e845fc58e9b2d#code
  proxy_of: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfe455bacaf1968f1ae6a322b8ffbe56840e2f590'
value:
  usd: 711
  whose: users
  basis: held
activity: {}
impact: liveness
action: Install a new validator set with setValidators before a validator's account takes real code.
evidence_level: source
checks:
- id: rec
  source: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  file: contracts/rollup3/RollupV1.sol
  has: address signer = ECDSA.recover(
  says: each validator signature is recovered with ECDSA
  line: 751
  for:
  - evidence-1
  - justification
  - what
- id: val
  source: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  file: contracts/rollup3/RollupV1.sol
  has: validatorSet.validators[signer] == true,
  says: the signer must be a validator
  line: 758
  for:
  - evidence-1
  - justification
  - what
- id: min
  source: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  file: contracts/rollup3/RollupV1.sol
  has: uint minValidators = (validatorSet.validatorsArray.length * 2) / 3 + 1;
  says: more than two thirds must sign
  line: 736
  for:
  - what
- id: call
  source: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  file: contracts/rollup3/RollupV1.sol
  has: verifyValidatorSignatures(
  says: block submission checks the signatures
  line: 342
  for:
  - what
- id: set
  source: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  file: contracts/rollup3/RollupV1.sol
  has: ) public onlyOwner {
  says: the owner replaces the validator set
  lines:
  - 837
  - 841
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  fn: owner()(address)
  is: '0x230dfb03f078b0d5e705f4624fcc915f3126b40f'
  says: the owner
  for:
  - action
  - justification
- id: ownercode
  code: '0x230dfb03f078b0d5e705f4624fcc915f3126b40f'
  is: contract
  says: the owner is a contract
  for:
  - action
- id: usdc
  call: '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  fn: usdc()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the rollup's token is USDC
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-367c1eaf, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ''Payy rollup: replace a validator before its account takes real code''. Payy''s rollup accepts a
    new state root only with ECDSA signatures from more than two thirds of its validators. A validator whose account
    takes real code no longer counts; an EIP-7702 delegation keeps working. The rollup holds users'' USDC. Install
    a new validator set with setValidators before a validator''s account takes real code. INFORMATIONAL PQ-17 (confirmed),
    kept from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

Payy's rollup accepts a new state root only with ECDSA signatures from more than two thirds of its validators. A validator whose account takes real code no longer counts; an EIP-7702 delegation keeps working. The rollup holds users' USDC.

## Evidence

- [verifyValidatorSignatures](https://etherscan.io/address/0x7d8837b547f4fea0053571cb149e845fc58e9b2d#code) recovers each signature with ECDSA and requires a validator; the owner replaces them.

## Reviewer notes

### Mechanism

The prover's block submission (line 322, onlyProver) calls verifyValidatorSignatures (725-765): at least two thirds plus one of the current set must sign; each signature is recovered with ECDSA.recover and must be a validator, sorted. setValidators (837-842, onlyOwner) schedules a new set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators: none.
- Ruled out: mintWithAuthorization (line 686) checks the depositor's own signature for a USDC receiveWithAuthorization; mint (line 619) is the direct path, a separate notice.
- Ruled out: the filed LOW card on the Payy Honk verifier is a separate contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
