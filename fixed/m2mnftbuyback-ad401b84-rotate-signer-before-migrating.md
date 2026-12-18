---
id: m2mnftbuyback-ad401b84-rotate-signer-before-migrating
format: 2
title: "Buyback price updates stop if the price signer key takes real code"
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the price signer's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xad401b844706ae3542e2e99d98038b8ac3e6355d"
  name: "M2MNFTBuyback"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xad401b844706ae3542e2e99d98038b8ac3e6355d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x98bb7e50ccde5b1812c88be024be3b01b3894d1f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh price signer with setPriceSigner before the current signer key's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0xad401b844706ae3542e2e99d98038b8ac3e6355d"
  file: M2MNFTBuybackV9.sol
  line: 658
  has: 'if (signer == address(0) || err != ECDSA.RecoverError.NoError || rec != signer) revert InvalidSignature();'
  says: the snapshot path recovers the price signer with ECDSA and requires it to equal the stored priceSigner
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0xad401b844706ae3542e2e99d98038b8ac3e6355d"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0xad401b844706ae3542e2e99d98038b8ac3e6355d"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: pause-gate
  source: "0xad401b844706ae3542e2e99d98038b8ac3e6355d"
  file: M2MNFTBuybackV9.sol
  lines: [540, 541]
  has: 'if (sectionPaused[s]) revert SectionIsPaused(s);'
  says: the snapshot path's global guards are the pause flag and the section's pause flag
  for: [what]
- id: not-paused
  call: "0xad401b844706ae3542e2e99d98038b8ac3e6355d"
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for: [what]
- id: section-0-open
  call: "0xad401b844706ae3542e2e99d98038b8ac3e6355d"
  fn: sectionPaused(uint8)(bool)
  args: [0]
  is: false
  says: section 0 is not paused at the block, so the signed path runs for it
  for: [what]
- id: section-1-open
  call: "0xad401b844706ae3542e2e99d98038b8ac3e6355d"
  fn: sectionPaused(uint8)(bool)
  args: [1]
  is: false
  says: section 1 is not paused at the block
  for: [what]
- id: section-2-open
  call: "0xad401b844706ae3542e2e99d98038b8ac3e6355d"
  fn: sectionPaused(uint8)(bool)
  args: [2]
  is: false
  says: section 2 is not paused at the block
  for: [what]
- id: freshness-guard
  source: "0xad401b844706ae3542e2e99d98038b8ac3e6355d"
  file: M2MNFTBuybackV9.sol
  line: 640
  has: 'if (s.issuedAt < minSnapshotTime) revert SnapshotExpired();'
  says: snapshots older than the floor minSnapshotTime are refused
  for: [what]
- id: no-floor
  call: "0xad401b844706ae3542e2e99d98038b8ac3e6355d"
  fn: minSnapshotTime()(uint256)
  is: 0
  says: no snapshot time floor is set at the block, so freshness does not block the path
  for: [what]
- id: signer-key
  call: "0xad401b844706ae3542e2e99d98038b8ac3e6355d"
  fn: priceSigner()(address)
  is: "0x8ec68f18704b5b31057bd805bacbe95d3b547ed4"
  says: the stored price signer at the block
  for: [what, evidence-2]
- id: signer-plain
  code: "0x8ec68f18704b5b31057bd805bacbe95d3b547ed4"
  is: empty
  says: the price signer's account holds no code, so ecrecover answers for it today
  for: [what]
- id: setter
  source: "0xad401b844706ae3542e2e99d98038b8ac3e6355d"
  file: M2MNFTBuybackV9.sol
  line: 963
  has: 'function setPriceSigner(address signer) external onlyOwner {'
  says: setPriceSigner replaces the signer and only the owner can call it
  for: [action, evidence-2, justification]
- id: owner
  call: "0xad401b844706ae3542e2e99d98038b8ac3e6355d"
  fn: owner()(address)
  is: "0x98bb7e50ccde5b1812c88be024be3b01b3894d1f"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check at the block: the recover line, the pause and section reads, the snapshot floor, the plain-key signer and the owner-only setter all read as the card states."
  claims: "433d45698b25053a60806198cba8f23f4fcd2899a990974a2fc7fa9bdefd6d64"
related: []
---

## What happens

This buyback contract accepts a snapshot only with a signature from its price signer key, recovered with ECDSA. The path is live: the contract and its sections are unpaused and the signer is a plain key. If that key's account takes real code, price updates stop until the owner sets another.

## Evidence

- [the snapshot](https://etherscan.io/address/0xad401b844706ae3542e2e99d98038b8ac3e6355d#code) recovers the price signer with ECDSA and requires it to equal the stored priceSigner (line 658).
- [the contract](https://etherscan.io/address/0xad401b844706ae3542e2e99d98038b8ac3e6355d#readContract) names its price signer, a plain key, and an owner who alone can replace it.

## Reviewer notes

### Mechanism

_verifySnapshot (contracts/M2MNFTBuybackV9.sol, line 638) recovers at line 657 and requires rec == priceSigner (line 658). Its global guards are the pause flag and the section's pause flag (lines 540-541) and the freshness floor (line 640) with the per-snapshot age window (line 642). setPriceSigner (line 963) is onlyOwner. priceSigner() is 0x8EC6...7eD4. Under EIP-8151 a signer whose account has real code is not recovered, so snapshots revert InvalidSignature.

### Checks

- Header facts at block 26,590,000; row 671 of the post-snapshot rows (#465, task #1437), family 0xd755ad15.
- priceSigner() is 0x8EC6...7eD4, a plain key.
- paused() is false, sectionPaused(0), sectionPaused(1) and sectionPaused(2) are false, and minSnapshotTime() is 0 at the block, so the signed path is live.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the source source (task #1437).
- 2026-12-11: read the path state at the block (not paused, no section paused, no snapshot floor, the stored signer is a plain key) and filed from checks re-run there.
