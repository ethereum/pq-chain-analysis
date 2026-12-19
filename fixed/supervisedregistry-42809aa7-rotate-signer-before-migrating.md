---
id: supervisedregistry-42809aa7-rotate-signer-before-migrating
format: 2
title: 'SupervisedRegistry: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No portrait is submitted, so verdicts are off. If the artist submits one, a signer with real code breaks verdicts.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  name: SupervisedRegistry
  code: verified
  code_url: https://etherscan.io/address/0x42809aa74df23694d9a1ef845ea0960c594e4fbf#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd50d71d31c40deb81401f3a497cf918b8f04364f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateVerdictSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  file: src/SupervisedRegistry.sol
  line: 251
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: recordSignedVerdict recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  file: src/SupervisedRegistry.sol
  line: 253
  has: if (recoveredSigner != verdictSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  file: src/SupervisedRegistry.sol
  line: 363
  has: function updateVerdictSigner
  says: updateVerdictSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: verdictSigner()(address)
  is: '0xe8c87cc4de2d9be29c946a804088842f621dae00'
  says: The signer it keeps in storage is 0xe8c87cc4de2d9be29c946a804088842f621dae00 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe8c87cc4de2d9be29c946a804088842f621dae00'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  file: src/SupervisedRegistry.sol
  line: 221
  has: if (submission.status == SubmissionStatus.None) revert SubmissionNotFound(dayNumber);
  says: recordSignedVerdict, the signed entry, reverts for a portrait slot that has no submission, before the signature check
  for:
  - what
  - justification
  - notes
- id: guard-days
  source: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  file: src/SupervisedRegistry.sol
  line: 470
  has: if (dayNumber == 0 || dayNumber > TOTAL_DAYS) revert DayOutOfRange();
  says: only slots 1 to TOTAL_DAYS exist
  for:
  - what
  - notes
- id: guard-total
  source: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  file: src/SupervisedRegistry.sol
  lines:
  - 13
  - 15
  has: uint256 public constant TOTAL_DAYS = CALIBRATION_DAYS + COMPETITION_DAYS;
  says: TOTAL_DAYS is the constant 4 + 16 = 20
  for:
  - what
  - notes
- id: guard-view
  source: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  file: src/SupervisedRegistry.sol
  lines:
  - 476
  - 478
  has: revert SubmissionNotFound(dayNumber);
  says: getSubmission reverts with SubmissionNotFound exactly when the slot has no submission
  for:
  - what
  - notes
- id: guard-state-slot-1
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 1
  reverts_with: '0x11be96770000000000000000000000000000000000000000000000000000000000000001'
  says: At the block portrait slot 1 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-2
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 2
  reverts_with: '0x11be96770000000000000000000000000000000000000000000000000000000000000002'
  says: At the block portrait slot 2 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-3
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 3
  reverts_with: '0x11be96770000000000000000000000000000000000000000000000000000000000000003'
  says: At the block portrait slot 3 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-4
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 4
  reverts_with: '0x11be96770000000000000000000000000000000000000000000000000000000000000004'
  says: At the block portrait slot 4 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-5
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 5
  reverts_with: '0x11be96770000000000000000000000000000000000000000000000000000000000000005'
  says: At the block portrait slot 5 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-6
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 6
  reverts_with: '0x11be96770000000000000000000000000000000000000000000000000000000000000006'
  says: At the block portrait slot 6 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-7
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 7
  reverts_with: '0x11be96770000000000000000000000000000000000000000000000000000000000000007'
  says: At the block portrait slot 7 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-8
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 8
  reverts_with: '0x11be96770000000000000000000000000000000000000000000000000000000000000008'
  says: At the block portrait slot 8 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-9
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 9
  reverts_with: '0x11be96770000000000000000000000000000000000000000000000000000000000000009'
  says: At the block portrait slot 9 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-10
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 10
  reverts_with: '0x11be9677000000000000000000000000000000000000000000000000000000000000000a'
  says: At the block portrait slot 10 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-11
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 11
  reverts_with: '0x11be9677000000000000000000000000000000000000000000000000000000000000000b'
  says: At the block portrait slot 11 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-12
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 12
  reverts_with: '0x11be9677000000000000000000000000000000000000000000000000000000000000000c'
  says: At the block portrait slot 12 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-13
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 13
  reverts_with: '0x11be9677000000000000000000000000000000000000000000000000000000000000000d'
  says: At the block portrait slot 13 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-14
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 14
  reverts_with: '0x11be9677000000000000000000000000000000000000000000000000000000000000000e'
  says: At the block portrait slot 14 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-15
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 15
  reverts_with: '0x11be9677000000000000000000000000000000000000000000000000000000000000000f'
  says: At the block portrait slot 15 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-16
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 16
  reverts_with: '0x11be96770000000000000000000000000000000000000000000000000000000000000010'
  says: At the block portrait slot 16 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-17
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 17
  reverts_with: '0x11be96770000000000000000000000000000000000000000000000000000000000000011'
  says: At the block portrait slot 17 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-18
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 18
  reverts_with: '0x11be96770000000000000000000000000000000000000000000000000000000000000012'
  says: At the block portrait slot 18 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-19
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 19
  reverts_with: '0x11be96770000000000000000000000000000000000000000000000000000000000000013'
  says: At the block portrait slot 19 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-20
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: getSubmission(uint256)
  args:
  - 20
  reverts_with: '0x11be96770000000000000000000000000000000000000000000000000000000000000014'
  says: At the block portrait slot 20 has no submission
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-setter
  source: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  file: src/SupervisedRegistry.sol
  lines:
  - 177
  - 183
  has: if (msg.sender != artist) revert UnauthorizedArtist();
  says: Only the artist can submit a portrait with submitWork
  for:
  - what
  - evidence-2
  - notes
- id: artist
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: artist()(address)
  is: '0xd50d71d31c40deb81401f3a497cf918b8f04364f'
  says: The artist, who can reopen the path, is 0xd50d71d31c40deb81401f3a497cf918b8f04364f
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x42809aa74df23694d9a1ef845ea0960c594e4fbf'
  fn: owner()(address)
  is: '0xd50d71d31c40deb81401f3a497cf918b8f04364f'
  says: The owner is the same account as the artist
  for:
  - evidence-2
  - notes
- id: artist-code
  code: '0xd50d71d31c40deb81401f3a497cf918b8f04364f'
  is: empty
  says: The artist's account has no code
  for:
  - what
  - notes
- id: artist-nonce
  nonce: '0xd50d71d31c40deb81401f3a497cf918b8f04364f'
  min: 1
  says: The artist's account has sent transactions
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: recordSignedVerdict accepts only ECDSA.recover == verdictSigner (lines 251-253), no 1271 selector; signer 0xe8c8 has no code; owner EOA can rotate via updateVerdictSigner (line 363)"
  claims: "935d9688db374551a1d5e2bfab55d9f937ae91412948d9017f96588182521bba"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recordSignedVerdict reverts at line 221 for empty slots, all 20 slots read empty; only the artist (=owner, live EOA) can submitWork and the owner can updateVerdictSigner"
  claims: "6f23f9b3cc85da4bfa6130d5ddc8186c2c51308afb7ed056d96407f7c5a80de0"
related: []
---

## What happens

SupervisedRegistry checks the signer's ECDSA signature for portrait verdicts, but no portrait has been submitted, so the signed path is off. The artist can submit one; then a signer that takes real code breaks verdicts. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [recordSignedVerdict](https://etherscan.io/address/0x42809aa74df23694d9a1ef845ea0960c594e4fbf#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateVerdictSigner and submitWork](https://etherscan.io/address/0x42809aa74df23694d9a1ef845ea0960c594e4fbf#code) change the signer and submit a portrait; none is submitted, so the signed path is off. Only the owner, also the artist, calls them.
- The signer at the block is [0xe8c8…ae00](https://etherscan.io/address/0xe8c87cc4de2d9be29c946a804088842f621dae00), an account without code.

## Reviewer notes

### Mechanism

recordSignedVerdict (src/SupervisedRegistry.sol, line 205) recovers a signer on line 251 and tests it on line 253 against the signer it keeps in storage (verdictSigner() returns 0xe8c87cc4de2d9be29c946a804088842f621dae00). Neither isValidSignature selector is in the code, so that account is never asked. updateVerdictSigner (src/SupervisedRegistry.sol, line 363) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: none of the 20 portrait slots (TOTAL_DAYS, lines 13 to 15; line 470) has a submission (getSubmission reverts SubmissionNotFound for each, lines 476 to 478), so recordSignedVerdict reverts at line 221 before the signature check. The artist, the owner too, an account without code that has sent transactions, can submit a portrait with submitWork (only the artist, line 183); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
