---
id: assetvault-6eae6bc2-rotate-signer-before-migrating
format: 2
title: Asset vault validators must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a validator moves to real code; the validator-role holder can then install a new set.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6eae6bc2d0e81e3f20bd6d6b66e939dd1294906a'
  name: AssetVault
  code: verified
  code_url: https://etherscan.io/address/0xab3d96237328385f8988166c6d7788a63f48dda6#code
  proxy_of: '0xab3d96237328385f8988166c6d7788a63f48dda6'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a validator set with addValidators that omits any validator before that validator moves its account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0xab3d96237328385f8988166c6d7788a63f48dda6'
  file: src/AssetVault.sol
  line: 706
  has: ECDSA.tryRecoverCalldata(
  says: each signature is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xab3d96237328385f8988166c6d7788a63f48dda6'
  file: src/AssetVault.sol
  line: 716
  has: if (validator == recovered) {
  says: the recovered address is matched against the listed validators
  for:
  - evidence-1
- id: power
  source: '0xab3d96237328385f8988166c6d7788a63f48dda6'
  file: src/AssetVault.sol
  line: 722
  has: if (power < requiredPower) {
  says: the summed power of matched validators must reach the required power
  for:
  - what
- id: addset
  source: '0xab3d96237328385f8988166c6d7788a63f48dda6'
  file: src/AssetVault.sol
  lines:
  - 247
  - 250
  has: function addValidators(
  says: addValidators registers a new validator list, for the VALIDATOR_ROLE holder
  for:
  - action
  - justification
- id: role
  call: '0x6eae6bc2d0e81e3f20bd6d6b66e939dd1294906a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0x8d91b670579d36a5ff7ef8b7e6529a70d32588a5'
  is: 'true'
  says: 0x8d91b670579d36a5ff7ef8b7e6529a70d32588a5 holds VALIDATOR_ROLE
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6eae6bc2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; the live proxy (AssetVault) of a removed bare implementation.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AssetVault.sol 684-725 recovers validators with ECDSA only (no ERC-1271); addValidators (247) is VALIDATOR_ROLE-gated, role holder confirmed on node; all five checks pass."
  claims: "8f4ea53a0258d5ce02b10624626bd94a0a0dec89075680e32d3ee7bad01e06f4"
related: []
---

## What happens

The vault pays out withdrawals when validators holding the required power sign with ECDSA. A validator that moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyValidatorSignature](https://etherscan.io/address/0xab3d96237328385f8988166c6d7788a63f48dda6#code) recovers each signature with ECDSA and adds the power of the listed validator it matches.

## Reviewer notes

### Mechanism

The address is the live proxy of AssetVault; its EIP-1967 slot points to the implementation and the initializer slot is 1. _verifyValidatorSignature (AssetVault.sol 684-725) recovers each signature with ECDSA.tryRecoverCalldata, matches it against the supplied validator list, and requires the summed power to reach the required power stored for that list's hash. addValidators (line 247) registers a new list; the VALIDATOR_ROLE holder, an account with no code, can call it. One list is registered at the block, with three validators that are accounts without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: _verifyValidatorSignature has none (lines 684-725).
- Ruled out: a direct call by a validator that does the same act: withdrawals need the signed list.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
