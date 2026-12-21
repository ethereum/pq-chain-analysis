---
id: czrtraderouter-fa06a830-rotate-signer-before-migrating
format: 2
title: "Quoted trades stop if the quote signer key takes real code"
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the quote signer's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xfa06a830d7d6009338532927efe0217aea878146"
  name: CZRTradeRouter
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfa06a830d7d6009338532927efe0217aea878146#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1530db949aa228e5641633026e63ca3dea0544d5"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh quote signer with setQuoteSigner before the current signer key's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0xfa06a830d7d6009338532927efe0217aea878146"
  file: CZRTradeRouter.sol
  line: 93
  has: 'if (ECDSA.recover(_hashTypedDataV4(quoteStructHash(q)), signature) != quoteSigner) revert InvalidQuote();'
  says: the swap path recovers the quote's signer with ECDSA and requires it to equal the stored quoteSigner
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0xfa06a830d7d6009338532927efe0217aea878146"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0xfa06a830d7d6009338532927efe0217aea878146"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: pause-gate
  source: "0xfa06a830d7d6009338532927efe0217aea878146"
  file: CZRTradeRouter.sol
  line: 85
  has: whenNotPaused
  says: the swap path's only global guard is the pause flag
  for: [what]
- id: not-paused
  call: "0xfa06a830d7d6009338532927efe0217aea878146"
  fn: paused()(bool)
  is: false
  says: the router is not paused at the block, so the signed path runs
  for: [what]
- id: signer-key
  call: "0xfa06a830d7d6009338532927efe0217aea878146"
  fn: quoteSigner()(address)
  is: "0xa2e8696893651be041a9efd75e8ab9df5b1e9e05"
  says: the stored quote signer at the block
  for: [what, evidence-2]
- id: signer-plain
  code: "0xa2e8696893651be041a9efd75e8ab9df5b1e9e05"
  is: empty
  says: the quote signer's account holds no code, so ecrecover answers for it today
  for: [what]
- id: setter
  source: "0xfa06a830d7d6009338532927efe0217aea878146"
  file: CZRTradeRouter.sol
  line: 74
  has: 'function setQuoteSigner(address signer) external onlyOwner {'
  says: setQuoteSigner replaces the signer and only the owner can call it
  for: [action, evidence-2, justification]
- id: owner
  call: "0xfa06a830d7d6009338532927efe0217aea878146"
  fn: owner()(address)
  is: "0x1530db949aa228e5641633026e63ca3dea0544d5"
  says: the owner who can set a fresh signer
  for: [action, justification]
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
  note: "tools/verify_card.py, another model, from --prepare: the source line, the plain-key signer, the not-paused guard and the owner-only setter all re-read as the card states at the block; the card states the signed path is live from those guards"
  claims: "1ff9944a4ee6e9c0a7f06a8eacfb7e6b1f30421c8649af07353ad64763e5191f"
related: []
---

## What happens

This trade router fills a quote only with a signature from its quote signer key, recovered with ECDSA. The signed path is live at the block: the stored signer is a plain key and the router is not paused. If that key's account takes real code, quoted trades stop until the owner sets another signer.

## Evidence

- [the quote](https://etherscan.io/address/0xfa06a830d7d6009338532927efe0217aea878146#code) recovers the quote signer with ECDSA and requires it to equal quoteSigner (line 93).
- [the contract](https://etherscan.io/address/0xfa06a830d7d6009338532927efe0217aea878146#readContract) names its quote signer, a plain key, and an owner who alone can replace it.

## Reviewer notes

### Mechanism

The fill path (CZRTradeRouter.sol, line 93) recovers the quote's signer and requires it to equal quoteSigner. Its only global guard is whenNotPaused (line 85); the rest are per-quote (deadline, tokens, nonce, route hash). setQuoteSigner (line 74) is onlyOwner. quoteSigner() is 0xA2e8...9E05. Under EIP-8151 a signer whose account has real code is not recovered, so quotes revert InvalidQuote.

### Checks

- Header facts at block 26,590,000; row 687 of the post-snapshot rows (#465, task #1437), family 0xe00a5b8f.
- quoteSigner() is 0xA2e8...9E05, a plain key; the router is not paused at the block, so the signed path is live.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the source source (task #1437).
- 2026-12-11: read the path state at the block (paused() is false, the stored signer is a plain key) and filed from checks re-run there.
