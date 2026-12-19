---
id: governorolas-8e84b505-signed-shortcut-lost
format: 2
title: Governor OLAS voters lose signed voting once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Signed votes fail once a voter's account takes real code; that voter can still vote by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e84b5055492901988b831817e4ace5275a3b401'
  name: GovernorOLAS
  code: verified
  code_url: https://etherscan.io/address/0x8e84b5055492901988b831817e4ace5275a3b401#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters who move their accounts to real code to vote with castVote from that account; their signed votes
  stop counting.
evidence_level: source
checks:
- id: name
  source: '0x8e84b5055492901988b831817e4ace5275a3b401'
  file: contracts/GovernorOLAS.sol
  line: 24
  has: Governor("Governor OLAS")
  says: the contract names itself Governor OLAS in its constructor
  for:
  - what
- id: sig-vote
  source: '0x8e84b5055492901988b831817e4ace5275a3b401'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 453
  has: address voter = ECDSA.recover(
  says: castVoteBySig takes the voter from an ECDSA recovery of the signed ballot
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-vote-params
  source: '0x8e84b5055492901988b831817e4ace5275a3b401'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 474
  has: address voter = ECDSA.recover(
  says: castVoteWithReasonAndParamsBySig takes the voter from an ECDSA recovery of the signed ballot
  for:
  - what
- id: ecrecover-zero
  source: '0x8e84b5055492901988b831817e4ace5275a3b401'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 154
  has: if (signer == address(0)) {
  says: 'an empty recovery is an error, and recover reverts on it: no ERC-1271 fallback'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-vote
  source: '0x8e84b5055492901988b831817e4ace5275a3b401'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 413
  - 416
  has: address voter = _msgSender();
  says: castVote counts the vote of the calling account itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: active
  source: '0x8e84b5055492901988b831817e4ace5275a3b401'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 523
  has: 'require(state(proposalId) == ProposalState.Active, "Governor: vote not currently active");'
  says: every vote, signed or direct, needs the proposal to be Active
  for:
  - what
- id: once
  source: '0x8e84b5055492901988b831817e4ace5275a3b401'
  file: '@openzeppelin/contracts/governance/compatibility/GovernorCompatibilityBravo.sol'
  line: 274
  has: 'require(!receipt.hasVoted, "GovernorCompatibilityBravo: vote already cast");'
  says: each account votes once per proposal
  for:
  - notes
- id: propose-threshold
  source: '0x8e84b5055492901988b831817e4ace5275a3b401'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 251
  - 253
  has: getVotes(_msgSender(), block.number - 1) >= proposalThreshold(),
  says: any account with the threshold in votes can open a proposal
  for:
  - evidence-3
- id: window
  source: '0x8e84b5055492901988b831817e4ace5275a3b401'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 265
  - 266
  has: uint64 deadline = snapshot + votingPeriod().toUint64();
  says: a proposal is open from its creation for votingDelay plus votingPeriod blocks
  for:
  - evidence-3
  - what
- id: settings-gov
  source: '0x8e84b5055492901988b831817e4ace5275a3b401'
  file: '@openzeppelin/contracts/governance/extensions/GovernorSettings.sol'
  line: 70
  has: function setVotingPeriod(uint256 newVotingPeriod) public virtual onlyGovernance {
  says: the voting settings change only through governance
  for:
  - notes
- id: delay
  call: '0x8e84b5055492901988b831817e4ace5275a3b401'
  fn: votingDelay()(uint256)
  args: []
  is: '13091'
  says: voting starts 13,091 blocks after a proposal is created
  for:
  - evidence-3
  - what
- id: period
  call: '0x8e84b5055492901988b831817e4ace5275a3b401'
  fn: votingPeriod()(uint256)
  args: []
  is: '19636'
  says: voting lasts 19,636 blocks
  for:
  - evidence-3
  - what
- id: threshold
  call: '0x8e84b5055492901988b831817e4ace5275a3b401'
  fn: proposalThreshold()(uint256)
  args: []
  is: '5000000000000000000000'
  says: opening a proposal takes 5,000 votes (18 decimals) at the block
  for:
  - evidence-3
- id: no-open-01
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26406272
  to: 26407271
  count: 0
  says: no proposal created in blocks 26,406,272 to 26,407,271
  for:
  - evidence-3
  - what
- id: no-open-02
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26407272
  to: 26408271
  count: 0
  says: no proposal created in blocks 26,407,272 to 26,408,271
  for:
  - evidence-3
  - what
- id: no-open-03
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26408272
  to: 26409271
  count: 0
  says: no proposal created in blocks 26,408,272 to 26,409,271
  for:
  - evidence-3
  - what
- id: no-open-04
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26409272
  to: 26410271
  count: 0
  says: no proposal created in blocks 26,409,272 to 26,410,271
  for:
  - evidence-3
  - what
- id: no-open-05
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26410272
  to: 26411271
  count: 0
  says: no proposal created in blocks 26,410,272 to 26,411,271
  for:
  - evidence-3
  - what
- id: no-open-06
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26411272
  to: 26412271
  count: 0
  says: no proposal created in blocks 26,411,272 to 26,412,271
  for:
  - evidence-3
  - what
- id: no-open-07
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26412272
  to: 26413271
  count: 0
  says: no proposal created in blocks 26,412,272 to 26,413,271
  for:
  - evidence-3
  - what
- id: no-open-08
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26413272
  to: 26414271
  count: 0
  says: no proposal created in blocks 26,413,272 to 26,414,271
  for:
  - evidence-3
  - what
- id: no-open-09
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26414272
  to: 26415271
  count: 0
  says: no proposal created in blocks 26,414,272 to 26,415,271
  for:
  - evidence-3
  - what
- id: no-open-10
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26415272
  to: 26416271
  count: 0
  says: no proposal created in blocks 26,415,272 to 26,416,271
  for:
  - evidence-3
  - what
- id: no-open-11
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26416272
  to: 26417271
  count: 0
  says: no proposal created in blocks 26,416,272 to 26,417,271
  for:
  - evidence-3
  - what
- id: no-open-12
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26417272
  to: 26418271
  count: 0
  says: no proposal created in blocks 26,417,272 to 26,418,271
  for:
  - evidence-3
  - what
- id: no-open-13
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26418272
  to: 26419271
  count: 0
  says: no proposal created in blocks 26,418,272 to 26,419,271
  for:
  - evidence-3
  - what
- id: no-open-14
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26419272
  to: 26420271
  count: 0
  says: no proposal created in blocks 26,419,272 to 26,420,271
  for:
  - evidence-3
  - what
- id: no-open-15
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26420272
  to: 26421271
  count: 0
  says: no proposal created in blocks 26,420,272 to 26,421,271
  for:
  - evidence-3
  - what
- id: no-open-16
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26421272
  to: 26422271
  count: 0
  says: no proposal created in blocks 26,421,272 to 26,422,271
  for:
  - evidence-3
  - what
- id: no-open-17
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26422272
  to: 26423271
  count: 0
  says: no proposal created in blocks 26,422,272 to 26,423,271
  for:
  - evidence-3
  - what
- id: no-open-18
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26423272
  to: 26424271
  count: 0
  says: no proposal created in blocks 26,423,272 to 26,424,271
  for:
  - evidence-3
  - what
- id: no-open-19
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26424272
  to: 26425271
  count: 0
  says: no proposal created in blocks 26,424,272 to 26,425,271
  for:
  - evidence-3
  - what
- id: no-open-20
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26425272
  to: 26426271
  count: 0
  says: no proposal created in blocks 26,425,272 to 26,426,271
  for:
  - evidence-3
  - what
- id: no-open-21
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26426272
  to: 26427271
  count: 0
  says: no proposal created in blocks 26,426,272 to 26,427,271
  for:
  - evidence-3
  - what
- id: no-open-22
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26427272
  to: 26428271
  count: 0
  says: no proposal created in blocks 26,427,272 to 26,428,271
  for:
  - evidence-3
  - what
- id: no-open-23
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26428272
  to: 26429271
  count: 0
  says: no proposal created in blocks 26,428,272 to 26,429,271
  for:
  - evidence-3
  - what
- id: no-open-24
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26429272
  to: 26430271
  count: 0
  says: no proposal created in blocks 26,429,272 to 26,430,271
  for:
  - evidence-3
  - what
- id: no-open-25
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26430272
  to: 26431271
  count: 0
  says: no proposal created in blocks 26,430,272 to 26,431,271
  for:
  - evidence-3
  - what
- id: no-open-26
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26431272
  to: 26432271
  count: 0
  says: no proposal created in blocks 26,431,272 to 26,432,271
  for:
  - evidence-3
  - what
- id: no-open-27
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26432272
  to: 26433271
  count: 0
  says: no proposal created in blocks 26,432,272 to 26,433,271
  for:
  - evidence-3
  - what
- id: no-open-28
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26433272
  to: 26434271
  count: 0
  says: no proposal created in blocks 26,433,272 to 26,434,271
  for:
  - evidence-3
  - what
- id: no-open-29
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26434272
  to: 26435271
  count: 0
  says: no proposal created in blocks 26,434,272 to 26,435,271
  for:
  - evidence-3
  - what
- id: no-open-30
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26435272
  to: 26436271
  count: 0
  says: no proposal created in blocks 26,435,272 to 26,436,271
  for:
  - evidence-3
  - what
- id: no-open-31
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26436272
  to: 26437271
  count: 0
  says: no proposal created in blocks 26,436,272 to 26,437,271
  for:
  - evidence-3
  - what
- id: no-open-32
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26437272
  to: 26438271
  count: 0
  says: no proposal created in blocks 26,437,272 to 26,438,271
  for:
  - evidence-3
  - what
- id: no-open-33
  logs: '0x8e84b5055492901988b831817e4ace5275a3b401'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26438272
  to: 26438999
  count: 0
  says: no proposal created in blocks 26,438,272 to 26,438,999
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8e84b505, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Governor OLAS counts vote-by-signature
    for the address ECDSA recovers, beside the direct castVote. No proposal was made in the 32,728 blocks of the
    current voting delay and period; whether an older proposal made under longer settings is still open is an open
    question, so the card stays a candidate. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig/WithReasonAndParamsBySig use ECDSA.recover, which reverts on zero (Governor.sol 453, 474; ECDSA.sol 27, 152-154); castVote (413-416) stays; no ProposalCreated in the window"
  claims: "4404b15bb4426eb23b22a7e217723a10384a520cb897c4f67981952c354eef7d"
related: []
---

## What happens

Governor OLAS counts direct votes and ECDSA-signed votes, with no ERC-1271 path. A voter whose account takes real code loses signed voting but can vote directly; an EIP-7702 delegation still works. No proposal was made in the last 32,728 blocks, the current voting delay plus period.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x8e84b5055492901988b831817e4ace5275a3b401#code) (Governor.sol line 453) takes the voter from ECDSA.recover, which rejects an empty recovery.
- [castVote](https://etherscan.io/address/0x8e84b5055492901988b831817e4ace5275a3b401#code) (Governor.sol lines 413-416) counts the calling account's own vote with no signature.
- [Proposals](https://etherscan.io/address/0x8e84b5055492901988b831817e4ace5275a3b401#events) need 5,000 votes; none was made from block 26,406,272 on, the current voting delay plus period.

## Reviewer notes

### Mechanism

castVoteBySig and castVoteWithReasonAndParamsBySig (Governor.sol 446-492) recover the voter from an EIP-712 ballot with ECDSA.recover, which reverts when ecrecover returns zero (ECDSA.sol 152-154, 27), then call _castVote, which needs the proposal Active (line 523), takes the voter's past votes from the token (GovernorVotes line 29) and records one vote per account (GovernorCompatibilityBravo line 274). castVote, castVoteWithReason and castVoteWithReasonAndParams (413-441) do the same for msg.sender with no signature. Under EIP-8151 a voter whose account has real code recovers nothing and its signed ballot reverts; it votes directly instead. The signature is checked when the ballot is cast, so signing early does not help. Guards on the path: the proposal state (votingDelay, votingPeriod, read at the block) and the one-vote receipt. A proposal opens for any account with proposalThreshold votes (line 252); the settings change only through onlyGovernance (GovernorSettings 61-79).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: the BySig functions call ECDSA.recover only (Governor.sol 453, 474); no isValidSignature in the source.
- Ruled out: a not-in-use implementation: the governor is not a proxy and is set up in its own constructor (GovernorOLAS.sol 16-29).
- Ruled out: PQ-17: the recovered address is the voter itself, and the same vote stays open by castVote (lines 413-416).

### Questions

- Whether an older proposal made under longer voting settings is still open at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
