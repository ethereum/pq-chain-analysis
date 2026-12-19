---
id: agentminer-dab7658d-rotate-signer-before-migrating
format: 2
title: 'AgentMiner: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Submission is paused at the block. If the guardian reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  name: AgentMiner
  code: verified
  code_url: https://etherscan.io/address/0xdab7658d4cf074d853cd9e10737cec643a4828ee#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setTelemetrySigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  file: src/AgentMiner.sol
  line: 133
  has: address recovered = ECDSA.recover(batchDigest(prev, rounds), signature);
  says: submitBatch recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  file: src/AgentMiner.sol
  line: 134
  has: if (recovered != telemetrySigner) revert BadSignature(recovered);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  file: src/AgentMiner.sol
  line: 165
  has: function setTelemetrySigner
  says: setTelemetrySigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  fn: telemetrySigner()(address)
  is: '0x533380e495c0638e66f3a42d05ce6feb653f5479'
  says: The signer it keeps in storage is 0x533380e495c0638e66f3a42d05ce6feb653f5479 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x533380e495c0638e66f3a42d05ce6feb653f5479'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  file: 'AgentMiner.sol'
  line: 127
  has: 'if (paused) revert Paused();'
  says: 'submitBatch reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: submitBatch is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  file: 'AgentMiner.sol'
  lines: [207, 209]
  has: 'function unpause() external { _onlyGuardian(); paused = false;'
  says: 'the guardian can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-guardian
  call: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  fn: 'guardian()(address)'
  is: '0x533380e495c0638e66f3a42d05ce6feb653f5479'
  says: 'the guardian is an account without code'
  for: [what, notes]
- id: shut-guardian-unpause
  call: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  data: '0x3f4ba83a'
  from: '0x533380e495c0638e66f3a42d05ce6feb653f5479'
  is: '0x'
  says: 'unpause succeeds from the guardian'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: submitBatch recovers with ECDSA (line 133) and compares with stored telemetrySigner (134); setTelemetrySigner rotates it; signer 0x5333\u20265479 has no code; no 1271 selector."
  claims: "467cfce4c2c5e49f958e3f8a76b0aeb574f3e9e223d7e7263db85845d6cfec79"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitBatch is shut at the block (paused() read; AgentMiner.sol:127); the guardian can reopen it with unpause (line 207); recovery against the signer, no 1271 selector."
  claims: "b1de191ebbacd79eaa638994fe78266386577a2b667b9fb9041e660239a1e788"
related: []
---

## What happens

AgentMiner's submitBatch checks the stored signer's ECDSA signature, and at the block submitBatch is shut: submission is paused. The guardian can unpause it; then a signer that takes real code breaks submitBatch. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [submitBatch](https://etherscan.io/address/0xdab7658d4cf074d853cd9e10737cec643a4828ee#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setTelemetrySigner and unpause](https://etherscan.io/address/0xdab7658d4cf074d853cd9e10737cec643a4828ee#code) change the signer and reopen submitBatch, which is shut at the block.
- The signer at the block is [0x5333…5479](https://etherscan.io/address/0x533380e495c0638e66f3a42d05ce6feb653f5479), an account without code.

## Reviewer notes

### Mechanism

submitBatch (src/AgentMiner.sol, line 126) recovers a signer on line 133 and tests it on line 134 against the signer it keeps in storage (telemetrySigner() returns 0x533380e495c0638e66f3a42d05ce6feb653f5479). Neither isValidSignature selector is in the code, so that account is never asked. setTelemetrySigner (src/AgentMiner.sol, line 165) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so submitBatch reverts at line 127. The guardian, an account without code that has sent transactions, can unpause it (line 207); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
