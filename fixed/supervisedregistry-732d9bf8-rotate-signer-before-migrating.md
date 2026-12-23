---
id: supervisedregistry-732d9bf8-rotate-signer-before-migrating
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
  address: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  name: SupervisedRegistry
  code: verified
  code_url: https://etherscan.io/address/0x732d9bf87a2d29a6ae3a67c1f97906f175478596#code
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
  source: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  file: src/SupervisedRegistry.sol
  line: 409
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: recordSignedVerdict recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  file: src/SupervisedRegistry.sol
  line: 411
  has: if (recoveredSigner != verdictSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  file: src/SupervisedRegistry.sol
  line: 675
  has: function updateVerdictSigner
  says: updateVerdictSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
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
  source: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  file: src/SupervisedRegistry.sol
  lines:
  - 987
  - 988
  has: revert SubmissionNotFound(dayNumber);
  says: _requireExistingSubmission reverts for a portrait slot that has no submission
  for:
  - what
  - justification
  - notes
- id: guard-entry
  source: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  file: src/SupervisedRegistry.sol
  line: 376
  has: _requireExistingSubmission(dayNumber);
  says: recordSignedVerdict, the signed entry, runs that guard before the signature check
  for:
  - what
  - justification
  - notes
- id: guard-sequence
  source: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  file: src/SupervisedRegistry.sol
  lines:
  - 333
  - 357
  has: portraitCount = dayNumber;
  says: submitWork, the only function that creates a submission, takes the next number after portraitCount and stores it there
  for:
  - what
  - notes
- id: guard-state
  call: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  fn: portraitCount()(uint256)
  is: 0
  says: At the block portraitCount() is 0, so no portrait has been submitted and the guard fails for every slot
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-slot-1
  call: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  fn: getSubmission(uint256)
  args:
  - 1
  reverts_with: '0x11be96770000000000000000000000000000000000000000000000000000000000000001'
  says: At the block portrait slot 1 has no submission (SubmissionNotFound(1))
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  file: src/SupervisedRegistry.sol
  lines:
  - 321
  - 328
  has: if (msg.sender != artist) revert UnauthorizedArtist();
  says: Only the artist can submit a portrait with submitWork
  for:
  - what
  - evidence-2
  - notes
- id: series-open
  call: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  fn: seriesClosed()(bool)
  is: false
  says: At the block the series is not closed, so submitWork can still run
  for:
  - what
  - notes
- id: artist
  call: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  fn: artist()(address)
  is: '0xd50d71d31c40deb81401f3a497cf918b8f04364f'
  says: The artist, who can reopen the path, is 0xd50d71d31c40deb81401f3a497cf918b8f04364f
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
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
- id: appeal-recover
  source: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  file: src/SupervisedRegistry.sol
  line: 569
  has: if (ECDSA.recover(digest, signature) != verdictSigner) revert InvalidSignature();
  says: settleAppeal checks the same signer
  for:
  - notes
- id: appeal-guard
  source: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  file: src/SupervisedRegistry.sol
  line: 532
  has: if (appeal.status == AppealStatus.None) revert AppealNotFound(packet.appealId);
  says: settleAppeal reverts for an appeal that was never filed
  for:
  - notes
- id: appeal-needs-submission
  source: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  file: src/SupervisedRegistry.sol
  line: 830
  has: _requireExistingSubmission(dayNumber);
  says: filing an appeal needs an existing submission
  for:
  - notes
- id: appeal-state
  call: '0x732d9bf87a2d29a6ae3a67c1f97906f175478596'
  fn: nextAppealId()(uint256)
  is: 1
  says: At the block nextAppealId() is 1, so no appeal has been filed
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: recordSignedVerdict recovers with ECDSA (line 409) and compares with stored verdictSigner (411); owner-only updateVerdictSigner (675) exists, owner EOA live; signer has no code."
  claims: "75955f4d5371fa80da4d74293b9ae6a7721d6b6852d723c8f86aec49d74936bf"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recordSignedVerdict runs _requireExistingSubmission (line 376) and portraitCount() is 0, so no slot exists; artist (=owner, live EOA) can submitWork while seriesClosed is false"
  claims: "fd53e2515bf3bf68d86466a593283e1f69db4ff81ecc6b8ea5e319f49740b887"
related: []
---

## What happens

SupervisedRegistry checks the signer's ECDSA signature for portrait verdicts, but no portrait has been submitted, so the signed path is off. The artist can submit one; then a signer that takes real code breaks verdicts. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [recordSignedVerdict](https://etherscan.io/address/0x732d9bf87a2d29a6ae3a67c1f97906f175478596#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateVerdictSigner and submitWork](https://etherscan.io/address/0x732d9bf87a2d29a6ae3a67c1f97906f175478596#code) change the signer and submit a portrait; none is submitted, so the signed path is off. Only the owner, also the artist, calls them.
- The signer at the block is [0xe8c8…ae00](https://etherscan.io/address/0xe8c87cc4de2d9be29c946a804088842f621dae00), an account without code.

## Reviewer notes

### Mechanism

recordSignedVerdict (src/SupervisedRegistry.sol, line 362) recovers a signer on line 409 and tests it on line 411 against the signer it keeps in storage (verdictSigner() returns 0xe8c87cc4de2d9be29c946a804088842f621dae00). Neither isValidSignature selector is in the code, so that account is never asked. updateVerdictSigner (src/SupervisedRegistry.sol, line 675) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: portraitCount() is 0, and submitWork, the only function that creates a submission, numbers them from portraitCount (lines 333 to 357), so no portrait slot has one and recordSignedVerdict reverts at line 376 (SubmissionNotFound, lines 987 to 988). settleAppeal, which checks the same signer (line 569), needs a filed appeal (line 532), an appeal needs a submission (line 830), and nextAppealId() is 1. The artist, the owner too, an account without code that has sent transactions, can submit a portrait with submitWork (only the artist, line 328); seriesClosed() is false, so the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
