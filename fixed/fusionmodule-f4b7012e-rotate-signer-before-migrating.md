---
id: fusionmodule-f4b7012e-rotate-signer-before-migrating
format: 2
title: 'FusionModule: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Fusion is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4b7012e917f7e9a270bb4f2f13295687f22d871'
  name: FusionModule
  code: verified
  code_url: https://etherscan.io/address/0xf4b7012e917f7e9a270bb4f2f13295687f22d871#code
  copies: 1
  admin: '0xc5e38233cc0d7cff9340e6139367aba498ec9b18'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf4b7012e917f7e9a270bb4f2f13295687f22d871'
  file: contracts/FusionModule.sol
  line: 110
  has: ECDSA.recover(message, sig) == signVerifier,
  says: fuseDroid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf4b7012e917f7e9a270bb4f2f13295687f22d871'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf4b7012e917f7e9a270bb4f2f13295687f22d871'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf4b7012e917f7e9a270bb4f2f13295687f22d871'
  file: contracts/FusionModule.sol
  line: 60
  has: function setSignVerifier
  says: setSignVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xf4b7012e917f7e9a270bb4f2f13295687f22d871'
  file: 'FusionModule.sol'
  line: 90
  has: 'require(_isFusionActive, "Fusion not active");'
  says: 'fuseDroid reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xf4b7012e917f7e9a270bb4f2f13295687f22d871'
  fn: 'getFusionState()(bool)'
  is: false
  says: 'getFusionState at the block: fuseDroid is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xf4b7012e917f7e9a270bb4f2f13295687f22d871'
  file: 'FusionModule.sol'
  lines: [55, 56]
  has: 'function flipFusionState() external onlyOwner { _isFusionActive = !_isFusionActive;'
  says: 'the owner can turn it on with flipFusionState'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xf4b7012e917f7e9a270bb4f2f13295687f22d871'
  fn: 'owner()(address)'
  is: '0xc5e38233cc0d7cff9340e6139367aba498ec9b18'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: fuseDroid checks ECDSA.recover against the stored signVerifier (FusionModule.sol:110), no 1271 selector exists, and the live owner EOA can replace it via setSignVerifier (line 60)."
  claims: "a647612b6f9198ce0900ecad275c7f387e9494620f59a2df20bc52c699bb4a5d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fuseDroid is shut at the block (getFusionState() read; FusionModule.sol:90); the owner can reopen it with flipFusionState (line 55); recovery against the signer, no 1271 selector."
  claims: "ccb6a07b45b008aa6a2f0ca5bb617f0c29393f49daeebe2a766ebf149dce0147"
related: []
---

## What happens

FusionModule's fuseDroid checks the stored signer's ECDSA signature, and at the block fuseDroid is shut: fusion is off. The owner can turn it on; then a signer that takes real code breaks fuseDroid. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [fuseDroid](https://etherscan.io/address/0xf4b7012e917f7e9a270bb4f2f13295687f22d871#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignVerifier](https://etherscan.io/address/0xf4b7012e917f7e9a270bb4f2f13295687f22d871#code) changes the signer; only the owner can call it.
- At the block fusion is off; the owner can turn it on with [flipFusionState](https://etherscan.io/address/0xf4b7012e917f7e9a270bb4f2f13295687f22d871#code).

## Reviewer notes

### Mechanism

fuseDroid (contracts/FusionModule.sol, line 83) recovers a signer on line 110 and tests it on line 110 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignVerifier (contracts/FusionModule.sol, line 60) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getFusionState() is false, so fuseDroid reverts at line 90. The owner, an account without code that has sent transactions, can turn it on with flipFusionState (line 55); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
