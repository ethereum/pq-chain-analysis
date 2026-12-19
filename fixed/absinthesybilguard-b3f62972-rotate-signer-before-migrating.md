---
id: absinthesybilguard-b3f62972-rotate-signer-before-migrating
format: 2
title: 'AbsintheSybilGuard: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb3f6297284dfa8da9639c3722e2896fa6cdc23dc'
  name: AbsintheSybilGuard
  code: verified
  code_url: https://etherscan.io/address/0xb3f6297284dfa8da9639c3722e2896fa6cdc23dc#code
  copies: 1
  admin: '0x40aa256280f6d8e5a71bfa84ada9c85d34169fbe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb3f6297284dfa8da9639c3722e2896fa6cdc23dc'
  file: src/AbsintheSybilGuard.sol
  line: 376
  has: address recovered = digest.recover(signature);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb3f6297284dfa8da9639c3722e2896fa6cdc23dc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb3f6297284dfa8da9639c3722e2896fa6cdc23dc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb3f6297284dfa8da9639c3722e2896fa6cdc23dc'
  file: src/AbsintheSybilGuard.sol
  line: 377
  has: if (recovered != signer) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb3f6297284dfa8da9639c3722e2896fa6cdc23dc'
  file: src/AbsintheSybilGuard.sol
  line: 264
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb3f6297284dfa8da9639c3722e2896fa6cdc23dc'
  fn: signer()(address)
  is: '0xbe7ed04167fcb760952de064fdcf3e3a591f8746'
  says: The signer it keeps in storage is 0xbe7ed04167fcb760952de064fdcf3e3a591f8746 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xbe7ed04167fcb760952de064fdcf3e3a591f8746'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint compares the ECDSA-recovered address with the stored signer (lines 376-377), no 1271 path; owner-only setSigner (line 264) replaces it; signer 0xbe7e\u20268746 has no code."
  claims: "e7539cd273e8b6f40380e2146e95eda693fd2a7dfa266eb2ce5af6bdff9d9589"
related: []
---

## What happens

AbsintheSybilGuard accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0xb3f6297284dfa8da9639c3722e2896fa6cdc23dc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xb3f6297284dfa8da9639c3722e2896fa6cdc23dc#code) changes the signer; only the owner can call it.
- The signer at the block is [0xbe7e…8746](https://etherscan.io/address/0xbe7ed04167fcb760952de064fdcf3e3a591f8746), an account without code.

## Reviewer notes

### Mechanism

mint (src/AbsintheSybilGuard.sol, line 343) recovers a signer on line 376 and tests it on line 377 against the signer it keeps in storage (signer() returns 0xbe7ed04167fcb760952de064fdcf3e3a591f8746). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/AbsintheSybilGuard.sol, line 264) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
