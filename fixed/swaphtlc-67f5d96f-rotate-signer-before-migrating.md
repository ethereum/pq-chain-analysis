---
id: swaphtlc-67f5d96f-rotate-signer-before-migrating
format: 2
title: 'SwapHTLC: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: New locks are paused. If the owner unpauses, a signer with real code breaks locks with a commission plan.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67f5d96f7bc92d391d34a5e9d77283994826949d'
  name: SwapHTLC
  code: verified
  code_url: https://etherscan.io/address/0x67f5d96f7bc92d391d34a5e9d77283994826949d#code
  copies: 2
  family: 43b9a2384f01f69bf573fe83e54d0544
  upgradeable: 'no'
  admin: '0xb9d9bda2a8604ee6b9331f3195977f7f26355298'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Replace the signer with setCommissionSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x67f5d96f7bc92d391d34a5e9d77283994826949d'
  file: project/contracts/SwapHTLC.sol
  line: 243
  has: address signer = ECDSA.recover(digest, signature);
  says: _requireSignedPlan recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x67f5d96f7bc92d391d34a5e9d77283994826949d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x67f5d96f7bc92d391d34a5e9d77283994826949d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x67f5d96f7bc92d391d34a5e9d77283994826949d'
  file: project/contracts/SwapHTLC.sol
  line: 244
  has: if (signer != commissionSigner) revert BadCommissionSignature(signer);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x67f5d96f7bc92d391d34a5e9d77283994826949d'
  file: project/contracts/SwapHTLC.sol
  line: 248
  has: function setCommissionSigner
  says: setCommissionSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x67f5d96f7bc92d391d34a5e9d77283994826949d'
  fn: commissionSigner()(address)
  is: '0xb9d9bda2a8604ee6b9331f3195977f7f26355298'
  says: The signer it keeps in storage is 0xb9d9bda2a8604ee6b9331f3195977f7f26355298 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xb9d9bda2a8604ee6b9331f3195977f7f26355298'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x9a13bf7c0154cf8e60783d6d006fdb8c51ff6521cfaec2cbb9947b010a68ca5c'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: guard-condition
  source: '0x67f5d96f7bc92d391d34a5e9d77283994826949d'
  file: 'project/contracts/SwapHTLC.sol'
  line: 198
  has: ') external whenNotPaused nonReentrant {'
  says: 'lockWithCommission, the signed entry, runs only while the contract is not paused'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x67f5d96f7bc92d391d34a5e9d77283994826949d'
  fn: 'paused()(bool)'
  is: true
  says: 'At the block the contract is paused, so the guard fails'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-setter
  source: '0x67f5d96f7bc92d391d34a5e9d77283994826949d'
  file: 'project/contracts/SwapHTLC.sol'
  line: 403
  has: 'function unpause() external onlyOwner {'
  says: 'The owner can unpause the contract with unpause'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x67f5d96f7bc92d391d34a5e9d77283994826949d'
  fn: 'owner()(address)'
  is: '0xb9d9bda2a8604ee6b9331f3195977f7f26355298'
  says: 'The owner is 0xb9d9…5298, who can reopen it'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner-code
  code: '0xb9d9bda2a8604ee6b9331f3195977f7f26355298'
  is: empty
  says: 'The owner is an account without code'
  for:
  - notes
- id: owner-nonce
  nonce: '0xb9d9bda2a8604ee6b9331f3195977f7f26355298'
  min: 1
  says: 'The owner has sent transactions'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lockWithCommission is whenNotPaused (line 198) and paused() is true at the block; unpause and setCommissionSigner are onlyOwner, owner is a live EOA (nonce 47)"
  claims: "9ab26bc940bdc048b44043989354e03ec78654b44f6d920c6dfca2e05cd19cb9"
related: []
---

## What happens

SwapHTLC checks the signer's ECDSA signature for locks with a commission plan, but the contract is paused. The owner can unpause it; then a signer that takes real code breaks those locks. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_requireSignedPlan](https://etherscan.io/address/0x67f5d96f7bc92d391d34a5e9d77283994826949d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setCommissionSigner and unpause](https://etherscan.io/address/0x67f5d96f7bc92d391d34a5e9d77283994826949d#code) change the signer and unpause new locks, which are off; only the owner can call them.
- The signer at the block is [0xb9d9…5298](https://etherscan.io/address/0xb9d9bda2a8604ee6b9331f3195977f7f26355298), an account without code.

## Reviewer notes

### Mechanism

_requireSignedPlan (project/contracts/SwapHTLC.sol, line 220) recovers a signer on line 243 and tests it on line 244 against the signer it keeps in storage (commissionSigner() returns 0xb9d9bda2a8604ee6b9331f3195977f7f26355298). Neither isValidSignature selector is in the code, so that account is never asked. setCommissionSigner (project/contracts/SwapHTLC.sol, line 248) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so lockWithCommission, the signed entry, reverts through whenNotPaused at line 198. The owner, an account without code that has sent transactions, can unpause with unpause (line 403, onlyOwner); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
