---
id: squeekcore-a2abf2b8-rotate-signer-before-migrating
format: 2
title: Reporter key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the reporter account takes real code; only the reporter key, as Safe owner, can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2abf2b8384c2712be328d494ac48cd63152172d'
  name: SqueekCore
  code: verified
  code_url: https://etherscan.io/address/0x21ebcd8f0c2ed984fcd4b5958f7bc92e99193833#code
  proxy_of: '0x21ebcd8f0c2ed984fcd4b5958f7bc92e99193833'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4304e69addfe2dece853f918d945d8e38393dbb0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Through the guardian Safe, pause and call setReporter with a new codeless key, before the reporter account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x21ebcd8f0c2ed984fcd4b5958f7bc92e99193833'
  file: src/SqueekCore.sol
  lines:
  - 182
  - 183
  has: ECDSA.tryRecover(digest, signature)
  says: the batch signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x21ebcd8f0c2ed984fcd4b5958f7bc92e99193833'
  file: src/SqueekCore.sol
  line: 183
  has: signer != s.reporter
  says: the recovered address must equal the stored reporter
  for:
  - evidence-1
  - justification
  - what
- id: submit
  source: '0x21ebcd8f0c2ed984fcd4b5958f7bc92e99193833'
  file: src/SqueekCore.sol
  line: 156
  has: external whenNotPaused
  says: submitRounds runs only while unpaused
  for:
  - what
- id: pause
  source: '0x21ebcd8f0c2ed984fcd4b5958f7bc92e99193833'
  file: src/SqueekCore.sol
  line: 242
  has: function pause() external onlyGuardian whenNotPaused
  says: only the guardian pauses
  for:
  - action
  - what
- id: setter
  source: '0x21ebcd8f0c2ed984fcd4b5958f7bc92e99193833'
  file: src/SqueekCore.sol
  line: 252
  has: function setReporter(address newReporter) external onlyGuardian whenPaused
  says: only the guardian replaces the reporter, while paused
  for:
  - action
  - justification
  - what
- id: nocode
  source: '0x21ebcd8f0c2ed984fcd4b5958f7bc92e99193833'
  file: src/SqueekCore.sol
  line: 254
  has: newReporter.code.length != 0
  says: a new reporter with code is refused
  for:
  - action
  - what
- id: unpaused
  call: '0xa2abf2b8384c2712be328d494ac48cd63152172d'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: reporter
  storage: '0xa2abf2b8384c2712be328d494ac48cd63152172d'
  slot: '0x2688944152f9cd05342e34119890a1d8edfcb0350272562a49449427b68e69fd'
  is: '0x0000000000000000000002002d7906ee59e157625bcc40e8d2ff03e12a635904'
  says: the stored reporter is 0x2d79...5904, with the paused flag false
  for:
  - what
- id: guardian
  storage: '0xa2abf2b8384c2712be328d494ac48cd63152172d'
  slot: '0x2688944152f9cd05342e34119890a1d8edfcb0350272562a49449427b68e69fc'
  is: '0x000000000000000000000000898f22f774b5145064c070bf39ec71f02644dbc1'
  says: the stored guardian is 0x898f...dbc1
  for:
  - action
  - justification
  - what
- id: reporter-eoa
  code: '0x2d7906ee59e157625bcc40e8d2ff03e12a635904'
  is: empty
  says: the reporter account has no code at the block
  for:
  - what
- id: guardian-code
  code: '0x898f22f774b5145064c070bf39ec71f02644dbc1'
  is: contract
  says: the guardian account has code at the block
  for:
  - notes
- id: guardian-safe
  call: '0x898f22f774b5145064c070bf39ec71f02644dbc1'
  fn: safe()(address)
  is: '0x395e2c2d106e68d090600e82513f01ace42c6638'
  says: the guardian obeys the Safe 0x395e...6638
  for:
  - action
  - justification
  - what
- id: guardian-only
  source: '0x898f22f774b5145064c070bf39ec71f02644dbc1'
  file: src/SqueekGuardian.sol
  line: 28
  has: if (msg.sender != safe) revert UnauthorizedSafe(msg.sender);
  says: the guardian runs calls only from that Safe
  for:
  - action
  - justification
  - what
- id: safe-owners
  call: '0x395e2c2d106e68d090600e82513f01ace42c6638'
  fn: getOwners()(address[])
  is:
  - '0x2d7906ee59e157625bcc40e8d2ff03e12a635904'
  says: the Safe has one owner, the reporter key
  for:
  - action
  - justification
  - what
- id: safe-threshold
  call: '0x395e2c2d106e68d090600e82513f01ace42c6638'
  fn: getThreshold()(uint256)
  is: 1
  says: one signature of that owner is enough
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a2abf2b8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/action: guardian path runs through a 1-of-1 Safe owned by the reporter key itself, so
    after migration nobody can pause or setReporter; the card must say the same key must first move the guardian
    Safe''s owner too, and the lock would be permanent; justification: ''guardian can replace the reporter key''
    is only true before the key migrates; consider PQ-19 / re-rating since the same key controls the fix (the card
    was edited after this answer)'
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-17): the signed batch is accepted only for the stored
    reporter key (no ERC-1271 branch, no direct twin); unpaused as read; the reporter''s replacement goes through
    a guardian Safe whose only owner is the reporter key, so that key must replace itself before its account takes
    real code.'
- who: "reader-84"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitRounds (SqueekCore.sol:183) accepts only an ECDSA signature equal to s.reporter; no ERC-1271 or direct twin; contract unpaused; setReporter guardian-only via a Safe owned by the reporter."
  claims: "05e491c6034edc6b5f5c5cf66df6002c8b122d9ffdd92a1505c07162abaa37f6"
related: []
---

## What happens

The contract accepts a batch of rounds only when the stored reporter key signed it with ECDSA, and it is unpaused. If the reporter account takes real code, no batch is accepted. The guardian obeys only a Safe owned by that same key, so the key holder must set a new reporter first.

## Evidence

- [submitRounds](https://etherscan.io/address/0x21ebcd8f0c2ed984fcd4b5958f7bc92e99193833#code) recovers the signature with ECDSA and requires it to equal the stored reporter.

## Reviewer notes

### Mechanism

recover and cmp: submitRounds recovers the batch signature with ECDSA and compares it with the stored reporter, with no ERC-1271 branch. submit: it runs only when unpaused. pause, setter, nocode: only the guardian pauses, then replaces the reporter with an account without code. guardian, guardian-code: the guardian is a contract. guardian-safe, guardian-only: its execute and executeBatch accept only the Safe at safe(). safe-owners, safe-threshold: that Safe has one owner, the stored reporter, and threshold 1, so the reporter key must act through it. reporter, reporter-eoa: the stored reporter has no code. unpaused: not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 branch: recover and cmp show none for the reporter.
- Ruled out: direct call without a signature: submit shows submitRounds is the batch path and needs the reporter signature.
- Ruled out: PQ-19: safe-owners shows the Safe owner is the reporter key itself, and submit/recover/cmp show submitRounds has no direct unsigned path, so no owner-only direct function does the signed act.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
