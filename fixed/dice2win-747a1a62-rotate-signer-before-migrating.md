---
id: dice2win-747a1a62-rotate-signer-before-migrating
format: 2
title: 'Dice2Win: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x747a1a6236b3d4df01939470213ea5ef8d2d5136'
  name: Dice2Win
  code: verified
  code_url: https://etherscan.io/address/0x747a1a6236b3d4df01939470213ea5ef8d2d5136#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6751fa228f434acb66e41022f5c4230b3a31579e'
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
  source: '0x747a1a6236b3d4df01939470213ea5ef8d2d5136'
  file: d1ceeeefa68a6af0a5f6046132d986066c7f9426_Dice2Win.sol
  line: 215
  has: require (secretSigner == ecrecover(signatureHash, 27, r, s), "ECDSA signature is not valid.");
  says: placeBet recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x747a1a6236b3d4df01939470213ea5ef8d2d5136'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x747a1a6236b3d4df01939470213ea5ef8d2d5136'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x747a1a6236b3d4df01939470213ea5ef8d2d5136'
  file: d1ceeeefa68a6af0a5f6046132d986066c7f9426_Dice2Win.sol
  line: 144
  has: function setSecretSigner
  says: setSecretSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x747a1a6236b3d4df01939470213ea5ef8d2d5136'
  fn: secretSigner()(address)
  is: '0x6751fa228f434acb66e41022f5c4230b3a31579e'
  says: The signer it keeps in storage is 0x6751fa228f434acb66e41022f5c4230b3a31579e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x6751fa228f434acb66e41022f5c4230b3a31579e'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: placeBet compares ecrecover to stored secretSigner (line 215), no 1271 selector; owner-only setSecretSigner (line 144); signer 0x6751\u2026579e has no code, nonce 24"
  claims: "64bb8cb2103197f7c20cf248868824b958e90546912f88d4ed08c3ee805f4a6e"
related: []
---

## What happens

Dice2Win accepts a call to placeBet only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSecretSigner changes the signer.

## Evidence

- [placeBet](https://etherscan.io/address/0x747a1a6236b3d4df01939470213ea5ef8d2d5136#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSecretSigner](https://etherscan.io/address/0x747a1a6236b3d4df01939470213ea5ef8d2d5136#code) changes the signer; only the owner can call it.
- The signer at the block is [0x6751…579e](https://etherscan.io/address/0x6751fa228f434acb66e41022f5c4230b3a31579e), an account without code.

## Reviewer notes

### Mechanism

placeBet (d1ceeeefa68a6af0a5f6046132d986066c7f9426_Dice2Win.sol, line 201) recovers a signer on line 215 and tests it on line 215 against the signer it keeps in storage (secretSigner() returns 0x6751fa228f434acb66e41022f5c4230b3a31579e). Neither isValidSignature selector is in the code, so that account is never asked. setSecretSigner (d1ceeeefa68a6af0a5f6046132d986066c7f9426_Dice2Win.sol, line 144) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
