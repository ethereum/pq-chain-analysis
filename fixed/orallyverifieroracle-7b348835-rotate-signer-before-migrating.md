---
id: orallyverifieroracle-7b348835-rotate-signer-before-migrating
format: 2
title: 'OrallyVerifierOracle: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b348835a12aae1fda26e2ce8cb9746fcf865b18'
  name: OrallyVerifierOracle
  code: verified
  code_url: https://etherscan.io/address/0x7b348835a12aae1fda26e2ce8cb9746fcf865b18#code
  copies: 1
  upgradeable: 'no'
  admin: '0x34e057b970d7c230a5e46c7a78c63a370d76c284'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use addReporter so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x7b348835a12aae1fda26e2ce8cb9746fcf865b18'
  file: OrallyVerifierOracle.sol
  line: 776
  has: return reporters[ECDSA.recover(_message, _signature)];
  says: verifyPacked recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7b348835a12aae1fda26e2ce8cb9746fcf865b18'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7b348835a12aae1fda26e2ce8cb9746fcf865b18'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7b348835a12aae1fda26e2ce8cb9746fcf865b18'
  file: OrallyVerifierOracle.sol
  line: 809
  has: function addReporter
  says: addReporter changes who may sign
  for:
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyPacked (line 776) checks ECDSA.recover against the reporters mapping, with no ERC-1271 selector in the code; the owner can call addReporter (line 809), and the owner is a live EOA (nonce 15)."
  claims: "7baac90fe9917bfefdbaafe05753b11b4845418c84799ada4f772293da213ec7"
related: []
---

## What happens

OrallyVerifierOracle checks an ECDSA signature in verifyPacked and accepts only an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. addReporter changes who may sign.

## Evidence

- [verifyPacked](https://etherscan.io/address/0x7b348835a12aae1fda26e2ce8cb9746fcf865b18#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [addReporter](https://etherscan.io/address/0x7b348835a12aae1fda26e2ce8cb9746fcf865b18#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

verifyPacked (OrallyVerifierOracle.sol, line 772) recovers a signer on line 776 and tests it on line 776 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addReporter (OrallyVerifierOracle.sol, line 809) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
