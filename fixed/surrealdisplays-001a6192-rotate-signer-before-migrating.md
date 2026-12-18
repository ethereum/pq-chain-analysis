---
id: surrealdisplays-001a6192-rotate-signer-before-migrating
format: 2
title: 'SurrealDisplays: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x001a61922be5ccf9870bf3ce06e77aa268a58e5f'
  name: SurrealDisplays
  code: verified
  code_url: https://etherscan.io/address/0x001a61922be5ccf9870bf3ce06e77aa268a58e5f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xffffff55fc62fac0f1cdb23628cc9c367a7f1090'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateOperator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x001a61922be5ccf9870bf3ce06e77aa268a58e5f'
  file: contracts/SurrealDisplays.sol
  line: 180
  has: 'require(ecrecover(hash, v, r, s) == operator, "SurrealDisplays: Invalid signature - signer is not Operator");'
  says: verifyFreeMintSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x001a61922be5ccf9870bf3ce06e77aa268a58e5f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x001a61922be5ccf9870bf3ce06e77aa268a58e5f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x001a61922be5ccf9870bf3ce06e77aa268a58e5f'
  file: contracts/SurrealDisplays.sol
  line: 155
  has: function updateOperator
  says: updateOperator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x001a61922be5ccf9870bf3ce06e77aa268a58e5f'
  fn: operator()(address)
  is: '0xdf7a0f84fc9fe0c7a0d8500a62d592fa5d3e118d'
  says: The signer it keeps in storage is 0xdf7a0f84fc9fe0c7a0d8500a62d592fa5d3e118d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xdf7a0f84fc9fe0c7a0d8500a62d592fa5d3e118d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 180 compares ecrecover with the stored operator and the code has no 1271 selector; owner-only updateOperator (line 155) rotates it; operator 0xdf7a\u2026118d has no code."
  claims: "a96db04b7269f8cddb205cb8b657b29bf70f41b59ffa19d5acfcd16dca0e29dc"
related: []
---

## What happens

SurrealDisplays checks an ECDSA signature in verifyFreeMintSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateOperator changes the signer.

## Evidence

- [verifyFreeMintSignature](https://etherscan.io/address/0x001a61922be5ccf9870bf3ce06e77aa268a58e5f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateOperator](https://etherscan.io/address/0x001a61922be5ccf9870bf3ce06e77aa268a58e5f#code) changes the signer; only the owner can call it.
- The signer at the block is [0xdf7a…118d](https://etherscan.io/address/0xdf7a0f84fc9fe0c7a0d8500a62d592fa5d3e118d), an account without code.

## Reviewer notes

### Mechanism

verifyFreeMintSignature (contracts/SurrealDisplays.sol, line 161) recovers a signer on line 180 and tests it on line 180 against the signer it keeps in storage (operator() returns 0xdf7a0f84fc9fe0c7a0d8500a62d592fa5d3e118d). Neither isValidSignature selector is in the code, so that account is never asked. updateOperator (contracts/SurrealDisplays.sol, line 155) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
