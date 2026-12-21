---
id: maticpad-3bfce6d6-rotate-signer-before-migrating
format: 2
title: 'MATICPAD: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bfce6d6f0d3d3f1326d86abdbe2845b4740dc2e'
  name: MATICPAD
  code: verified
  code_url: https://etherscan.io/address/0x3bfce6d6f0d3d3f1326d86abdbe2845b4740dc2e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setValidator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3bfce6d6f0d3d3f1326d86abdbe2845b4740dc2e'
  file: MATICPAD.sol
  line: 503
  has: hash.recover(signature) == getValidator(),
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3bfce6d6f0d3d3f1326d86abdbe2845b4740dc2e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3bfce6d6f0d3d3f1326d86abdbe2845b4740dc2e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3bfce6d6f0d3d3f1326d86abdbe2845b4740dc2e'
  file: MATICPAD.sol
  line: 348
  has: function setValidator
  says: setValidator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3bfce6d6f0d3d3f1326d86abdbe2845b4740dc2e'
  fn: getValidator()(address)
  is: '0xa1f71176b6f37d55c4d0e55bde02ef5f4c6600ea'
  says: The signer it keeps in storage is 0xa1f71176b6f37d55c4d0e55bde02ef5f4c6600ea at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa1f71176b6f37d55c4d0e55bde02ef5f4c6600ea'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdraw (MATICPAD.sol:503) requires ECDSA recovery to equal the stored _validator, an account with no code; there is no 1271 path, and setValidator (line 348) lets the validator rotate it."
  claims: "a9636e2abc6f5b1c6518e3c3c1d41ba6c5c5e3a5d0d75851aa40cad6e3774c0d"
related: []
---

## What happens

MATICPAD accepts a call to withdraw only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setValidator changes the signer.

## Evidence

- [withdraw](https://etherscan.io/address/0x3bfce6d6f0d3d3f1326d86abdbe2845b4740dc2e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setValidator](https://etherscan.io/address/0x3bfce6d6f0d3d3f1326d86abdbe2845b4740dc2e#code) changes the signer.
- The signer at the block is [0xa1f7…00ea](https://etherscan.io/address/0xa1f71176b6f37d55c4d0e55bde02ef5f4c6600ea), an account without code.

## Reviewer notes

### Mechanism

withdraw (MATICPAD.sol, line 498) recovers a signer on line 503 and tests it on line 503 against the signer it keeps in storage (getValidator() returns 0xa1f71176b6f37d55c4d0e55bde02ef5f4c6600ea). Neither isValidSignature selector is in the code, so that account is never asked. setValidator (MATICPAD.sol, line 348) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
