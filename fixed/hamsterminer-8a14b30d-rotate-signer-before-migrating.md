---
id: hamsterminer-8a14b30d-rotate-signer-before-migrating
format: 2
title: "Telemetry batches stop if the telemetry signer key takes real code"
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the telemetry signer's account takes real code; the guardian can rotate it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x8a14b30d77b7cd290a50f19e03062636016b1a68"
  name: "HamsterMiner"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8a14b30d77b7cd290a50f19e03062636016b1a68#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Rotate the telemetry signer with rotateTelemetrySigner before the current signer key's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x8a14b30d77b7cd290a50f19e03062636016b1a68"
  file: HamsterMiner.sol
  line: 261
  has: 'if (recovered != signer) revert InvalidSignature(recovered, signer);'
  says: the batch path recovers the batch's signer with ECDSA and requires it to equal the stored telemetrySigner
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0x8a14b30d77b7cd290a50f19e03062636016b1a68"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0x8a14b30d77b7cd290a50f19e03062636016b1a68"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: pause-gate
  source: "0x8a14b30d77b7cd290a50f19e03062636016b1a68"
  file: HamsterMiner.sol
  line: 250
  has: 'if (paused) revert ContractPaused();'
  says: the batch path's global guard beside the active window is the pause flag
  for: [what]
- id: paused
  call: "0x8a14b30d77b7cd290a50f19e03062636016b1a68"
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block, so batch submissions are dormant
  for: [what]
- id: is-active
  call: "0x8a14b30d77b7cd290a50f19e03062636016b1a68"
  fn: isActive()(bool)
  is: true
  says: the active window is open at the block, so unpausing is possible
  for: [what, action]
- id: signer-key
  call: "0x8a14b30d77b7cd290a50f19e03062636016b1a68"
  fn: telemetrySigner()(address)
  is: "0x396152689c4d7ee7e5cb844cce78592d8bec583d"
  says: the stored telemetry signer at the block
  for: [what, evidence-2]
- id: signer-plain
  code: "0x396152689c4d7ee7e5cb844cce78592d8bec583d"
  is: empty
  says: the telemetry signer's account holds no code, so ecrecover answers for it today
  for: [what]
- id: setter
  source: "0x8a14b30d77b7cd290a50f19e03062636016b1a68"
  file: HamsterMiner.sol
  line: 347
  has: 'function rotateTelemetrySigner(address expectedCurrent, address next) external {'
  says: rotateTelemetrySigner replaces the signer
  for: [action, evidence-2, justification]
- id: setter-gate
  source: "0x8a14b30d77b7cd290a50f19e03062636016b1a68"
  file: HamsterMiner.sol
  line: 349
  has: _onlyGuardian();
  says: rotation runs while paused and needs only the guardian gate
  for: [action, what, justification]
- id: unpause
  source: "0x8a14b30d77b7cd290a50f19e03062636016b1a68"
  file: HamsterMiner.sol
  lines: [364, 368]
  has: 'paused = false;'
  says: unpause needs only the active window and the guardian gate, so the guardian can reopen the path
  for: [what, action]
- id: guardian-unset
  call: "0x8a14b30d77b7cd290a50f19e03062636016b1a68"
  fn: guardian()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the guardian slot is unset, so the gate falls back to the immutable authority
  for: [action]
- id: authority-key
  call: "0x8a14b30d77b7cd290a50f19e03062636016b1a68"
  fn: authority()(address)
  is: "0xc67040e39faca9b2416778ae74b26394a3f97f7b"
  says: the immutable authority that holds the gate at the block
  for: [action]
- id: authority-plain
  code: "0xc67040e39faca9b2416778ae74b26394a3f97f7b"
  is: empty
  says: the authority is a plain key
  for: [action]
sources:
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "skylenet:T-01a261d8-cdfb-7694-8f39-e9ea814d49bd"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check at the block: the recover line, the paused and active reads, the plain-key signer and the authority fallback of the guardian gate all read as the card states."
  claims: "f2ec0bc1297fb47e25ab7b6793e50f675ece35823d788c7e89cea63742ed9f87"
related: []
---

## What happens

This mining contract accepts a batch of rounds only with a signature from its telemetry signer key, recovered with ECDSA. The path is dormant at the block: the contract is paused and can be unpaused. If that key's account takes real code, batch submissions stop until the guardian rotates the signer.

## Evidence

- [the batch](https://etherscan.io/address/0x8a14b30d77b7cd290a50f19e03062636016b1a68#code) recovers the batch's signer with ECDSA and requires it to equal the stored telemetrySigner (line 261).
- [the contract](https://etherscan.io/address/0x8a14b30d77b7cd290a50f19e03062636016b1a68#readContract) names its telemetry signer, a plain key; the guardian rotates it.

## Reviewer notes

### Mechanism

submitBatch (src/HamsterMiner.sol, line 248) recovers at line 259 and requires recovered == telemetrySigner (line 261). Its global guards are the active window (line 249) and the pause flag (line 250); the rest are per-batch. rotateTelemetrySigner (line 347) needs _requireActive (line 348) and _onlyGuardian (line 349), so it runs while paused. unpause (line 364) needs the same two, so the gate holder can reopen the path. _onlyGuardian accepts guardian, or the immutable authority when guardian is unset; guardian() is unset, so the authority 0xC670...F7B holds the gate. telemetrySigner() is 0x3961...583D. Under EIP-8151 a signer whose account has real code is not recovered, so batches revert InvalidSignature.

### Checks

- Header facts at block 26,590,000; row 634 of the post-snapshot rows (#465, task #1437), family 0xbedda549.
- telemetrySigner() is 0x3961...583D, a plain key.
- isActive() is true and paused() is true at the block: batch submissions are dormant, and the pause authority can unpause; guardian() is unset, so _onlyGuardian accepts the immutable authority, a plain key.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the source source (task #1437).
- 2026-12-11: read the path state at the block (paused() is true, isActive() is true, the gate falls back to a plain-key authority) and filed from checks re-run there.
