---
id: bitrngdice-047a68fc-rotate-signer-before-migrating
format: 2
title: 'BitrngDice: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x047a68fc8aaa9109346c726c696986f4b5792658'
  name: BitrngDice
  code: verified
  code_url: https://etherscan.io/address/0x047a68fc8aaa9109346c726c696986f4b5792658#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbaa1df617f25a80a800d07d19897291864903a2a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSecretSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x047a68fc8aaa9109346c726c696986f4b5792658'
  file: BitrngDice.sol
  line: 202
  has: require (secretSigner == ecrecover(signatureHash, 27, r, s), "ECDSA signature is not valid.");
  says: placeGame recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x047a68fc8aaa9109346c726c696986f4b5792658'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x047a68fc8aaa9109346c726c696986f4b5792658'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x047a68fc8aaa9109346c726c696986f4b5792658'
  file: BitrngDice.sol
  line: 678
  has: function setSecretSigner
  says: setSecretSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x047a68fc8aaa9109346c726c696986f4b5792658'
  fn: secretSigner()(address)
  is: '0x96a30f82ea377f794c7dfcad66fa56f391b1e304'
  says: The signer it keeps in storage is 0x96a30f82ea377f794c7dfcad66fa56f391b1e304 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x96a30f82ea377f794c7dfcad66fa56f391b1e304'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: placeGame (BitrngDice.sol:202) compares ecrecover with stored secretSigner (no code), no 1271 selector; owner-only setSecretSigner (line 678) rotates it; owner is a live account."
  claims: "0b803ccbc8d4f36e6b78f3fe225c955612cc0c2486a93494bb75488dc03625c8"
related: []
---

## What happens

BitrngDice accepts a call to placeGame only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSecretSigner changes the signer.

## Evidence

- [placeGame](https://etherscan.io/address/0x047a68fc8aaa9109346c726c696986f4b5792658#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSecretSigner](https://etherscan.io/address/0x047a68fc8aaa9109346c726c696986f4b5792658#code) changes the signer; only the owner can call it.
- The signer at the block is [0x96a3…e304](https://etherscan.io/address/0x96a30f82ea377f794c7dfcad66fa56f391b1e304), an account without code.

## Reviewer notes

### Mechanism

placeGame (BitrngDice.sol, line 172) recovers a signer on line 202 and tests it on line 202 against the signer it keeps in storage (secretSigner() returns 0x96a30f82ea377f794c7dfcad66fa56f391b1e304). Neither isValidSignature selector is in the code, so that account is never asked. setSecretSigner (BitrngDice.sol, line 678) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
