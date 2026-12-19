---
id: payment-b9c9c1ec-rotate-signer-before-migrating
format: 2
title: 'Payment: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9c9c1ec705661a7122294a48fbf1b729be000ca'
  name: Payment
  code: verified
  code_url: https://etherscan.io/address/0xb9c9c1ec705661a7122294a48fbf1b729be000ca#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8aa8de90e1c80c5739d8360ce021b4da7f761909'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xb9c9c1ec705661a7122294a48fbf1b729be000ca'
  file: contracts/Payment.sol
  line: 160
  has: address signer = subscribeHash.toEthSignedMessageHash().recover(signature);
  says: subscribe recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb9c9c1ec705661a7122294a48fbf1b729be000ca'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb9c9c1ec705661a7122294a48fbf1b729be000ca'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb9c9c1ec705661a7122294a48fbf1b729be000ca'
  file: contracts/Payment.sol
  line: 161
  has: if (!hasRole(SIGNER_ROLE, signer)) {
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xb9c9c1ec705661a7122294a48fbf1b729be000ca'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: subscribe recovers with ECDSA at Payment.sol:160 and checks SIGNER_ROLE at line 161, with no 1271 selector; the code-less key 0x8aa8 holds the admin role, so grantRole can replace a signer."
  claims: "2f438510f11acf7f748d1c1ed716f67985c17a37c8568b9ce272b33c722ec819"
related: []
---

## What happens

Payment accepts a call to subscribe only with an ECDSA signature of a holder of its signing role. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. grantRole changes who may sign.

## Evidence

- [subscribe](https://etherscan.io/address/0xb9c9c1ec705661a7122294a48fbf1b729be000ca#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole](https://etherscan.io/address/0xb9c9c1ec705661a7122294a48fbf1b729be000ca#code) changes who may sign.

## Reviewer notes

### Mechanism

subscribe (contracts/Payment.sol, line 124) recovers a signer on line 160 and tests it on line 161 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
