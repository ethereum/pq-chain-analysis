---
id: transferswapper-a7b2ff8e-rotate-signer-before-migrating
format: 2
title: 'TransferSwapper: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7b2ff8eaff742b4e543d72033880d5445e1f3be'
  name: TransferSwapper
  code: verified
  code_url: https://etherscan.io/address/0xa7b2ff8eaff742b4e543d72033880d5445e1f3be#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8b5f94a2c2e23ee8cc0ff56872af973243ef7628'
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
  source: '0xa7b2ff8eaff742b4e543d72033880d5445e1f3be'
  file: contracts/SigVerifier.sol
  line: 30
  has: address _signer = _hash.recover(_feeSig);
  says: verifySig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa7b2ff8eaff742b4e543d72033880d5445e1f3be'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa7b2ff8eaff742b4e543d72033880d5445e1f3be'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa7b2ff8eaff742b4e543d72033880d5445e1f3be'
  file: contracts/SigVerifier.sol
  line: 31
  has: require(_signer == signer, "invalid signer");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa7b2ff8eaff742b4e543d72033880d5445e1f3be'
  file: contracts/SigVerifier.sol
  line: 23
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa7b2ff8eaff742b4e543d72033880d5445e1f3be'
  fn: signer()(address)
  is: '0x26e6eaf3d3c5d4b8290aa7dd896140f383dff043'
  says: The signer it keeps in storage is 0x26e6eaf3d3c5d4b8290aa7dd896140f383dff043 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x26e6eaf3d3c5d4b8290aa7dd896140f383dff043'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySig (SigVerifier.sol:30-31) recovers with ECDSA and checks it against the stored signer, which owner-only setSigner can replace; the signer has no code; neither 1271 selector is in the bytecode."
  claims: "070deb0c9b70356a297fc3fa766675ca13e13f3a39ae3b683d304f8dbf7510f1"
related: []
---

## What happens

TransferSwapper checks an ECDSA signature in verifySig and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [verifySig](https://etherscan.io/address/0xa7b2ff8eaff742b4e543d72033880d5445e1f3be#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xa7b2ff8eaff742b4e543d72033880d5445e1f3be#code) changes the signer; only the owner can call it.
- The signer at the block is [0x26e6…f043](https://etherscan.io/address/0x26e6eaf3d3c5d4b8290aa7dd896140f383dff043), an account without code.

## Reviewer notes

### Mechanism

verifySig (contracts/SigVerifier.sol, line 29) recovers a signer on line 30 and tests it on line 31 against the signer it keeps in storage (signer() returns 0x26e6eaf3d3c5d4b8290aa7dd896140f383dff043). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/SigVerifier.sol, line 23) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
