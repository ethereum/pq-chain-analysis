---
id: pckrdronesorchestrator-03ada6bf-rotate-signer-before-migrating
format: 2
title: 'PckrDronesOrchestrator: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The premint window has closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03ada6bf1b5d995508b00f8b70eff3af73dc3728'
  name: PckrDronesOrchestrator
  code: verified
  code_url: https://etherscan.io/address/0x03ada6bf1b5d995508b00f8b70eff3af73dc3728#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0dc32097292f37962a653b2aed4e92ba370ce7c6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSettings before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x03ada6bf1b5d995508b00f8b70eff3af73dc3728'
  file: PckrDronesOrchestrator.sol
  line: 136
  has: signer = ecrecover(hash, v, r, s);
  says: _verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x03ada6bf1b5d995508b00f8b70eff3af73dc3728'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x03ada6bf1b5d995508b00f8b70eff3af73dc3728'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x03ada6bf1b5d995508b00f8b70eff3af73dc3728'
  file: PckrDronesOrchestrator.sol
  line: 138
  has: return secret == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x03ada6bf1b5d995508b00f8b70eff3af73dc3728'
  file: PckrDronesOrchestrator.sol
  line: 30
  has: function setSettings
  says: setSettings changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x03ada6bf1b5d995508b00f8b70eff3af73dc3728'
  fn: secret()(address)
  is: '0x9c17e0f19f6480747436876cee672150d39426a5'
  says: The signer it keeps in storage is 0x9c17e0f19f6480747436876cee672150d39426a5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9c17e0f19f6480747436876cee672150d39426a5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x03ada6bf1b5d995508b00f8b70eff3af73dc3728'
  file: 'PckrDronesOrchestrator.sol'
  line: 73
  has: 'require(block.timestamp >= premintStart && block.timestamp <= premintEnd, "Presale is closed");'
  says: 'preMintDrone reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x03ada6bf1b5d995508b00f8b70eff3af73dc3728'
  fn: 'premintEnd()(uint256)'
  is: 1677769140
  says: 'premintEnd at the block: preMintDrone is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x03ada6bf1b5d995508b00f8b70eff3af73dc3728'
  file: 'PckrDronesOrchestrator.sol'
  lines: [56, 63]
  has: 'function setTimers('
  says: 'the owner can set new times with setTimers'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x03ada6bf1b5d995508b00f8b70eff3af73dc3728'
  fn: 'owner()(address)'
  is: '0x0dc32097292f37962a653b2aed4e92ba370ce7c6'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyHashSignature recovers with ecrecover (l.136) and compares to stored secret (l.138), no 1271 selector; setSettings writes secret (l.45); signer 0x9c17\u202626a5 has no code."
  claims: "17e557d89c44f8ed4d8643b009a165ed899c6d124fedcf647c5a3d219a8bf642"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preMintDrone is shut at the block (premintEnd() read; PckrDronesOrchestrator.sol:73); the owner can reopen it with setTimers (line 56); recovery against the signer, no 1271 selector."
  claims: "f4b9a4bb2bfa16d6d5877127128be70b3788f7ba382c88d68c0c190a83e3037f"
related: []
---

## What happens

PckrDronesOrchestrator's preMintDrone checks the stored signer's ECDSA signature and is shut at the block: the premint window closed in March 2023. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [_verifyHashSignature](https://etherscan.io/address/0x03ada6bf1b5d995508b00f8b70eff3af73dc3728#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSettings and setTimers](https://etherscan.io/address/0x03ada6bf1b5d995508b00f8b70eff3af73dc3728#code) change the signer and reopen preMintDrone, which is shut at the block.
- The signer at the block is [0x9c17…26a5](https://etherscan.io/address/0x9c17e0f19f6480747436876cee672150d39426a5), an account without code.

## Reviewer notes

### Mechanism

_verifyHashSignature (PckrDronesOrchestrator.sol, line 111) recovers a signer on line 136 and tests it on line 138 against the signer it keeps in storage (secret() returns 0x9c17e0f19f6480747436876cee672150d39426a5). Neither isValidSignature selector is in the code, so that account is never asked. setSettings (PckrDronesOrchestrator.sol, line 30) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: premintEnd() is 1677769140 (March 2023), so preMintDrone reverts at line 73. The owner, an account without code that has sent transactions, can set new times with setTimers (line 56); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
