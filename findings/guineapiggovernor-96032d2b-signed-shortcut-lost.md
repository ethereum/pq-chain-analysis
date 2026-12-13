---
id: guineapiggovernor-96032d2b-signed-shortcut-lost
format: 2
title: Voters whose accounts take real code lose the signed vote, keep castVote
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: a voter loses only the signed vote, by moving to real code; the direct vote stays
  open.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  name: GuineaPigGovernor
  code: verified
  code_url: https://etherscan.io/address/0x96032d2b0640c220fc5128cac3e4962aca570c61#code
  copies: 2
  family: 511f2d1316f7caa6572320df18c8b585
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Tell voters who move their accounts to real code to vote by calling castVote or castVoteWithReasonAndParams
  directly.
evidence_level: source
checks:
- id: bysig
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: governance/Governor.sol
  line: 503
  has: address voter = ECDSA.recover(
  says: castVoteBySig takes the voter from ECDSA.recover of the signed ballot
  for:
  - evidence-1
  - justification
  - what
- id: bysigcount
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: governance/Governor.sol
  line: 509
  has: return _castVote(proposalId, voter, support, "");
  says: castVoteBySig counts the vote of the recovered voter
  for:
  - evidence-1
  - what
- id: fracroute
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: src/GuineaPigGovernor.sol
  line: 68
  has: return GovernorCountingFractional.castVoteWithReasonAndParamsBySig(
  says: the extended signed vote that runs is the fractional module's
  for:
  - what
- id: bysigfrac
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: src/GovernorCountingFractional.sol
  line: 289
  has: address voter = ECDSA.recover(
  says: the extended signed vote also takes the voter from ECDSA.recover
  for:
  - justification
  - what
- id: bysigfraccount
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: src/GovernorCountingFractional.sol
  line: 342
  has: return _castVote(proposalId, voter, support, reason, params);
  says: the extended signed vote counts the vote of the recovered voter
  for:
  - notes
- id: fracnonce
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: src/GovernorCountingFractional.sol
  lines:
  - 328
  - 331
  has: fractionalVoteNonce[voter] == nonce,
  says: a signed fractional vote must carry the voter's current nonce
  for:
  - notes
- id: direct
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: governance/Governor.sol
  lines:
  - 463
  - 466
  has: address voter = _msgSender(); return _castVote(proposalId, voter, support, "");
  says: castVote counts the caller's own vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: directreason
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: governance/Governor.sol
  lines:
  - 471
  - 478
  has: address voter = _msgSender(); return _castVote(proposalId, voter, support, reason);
  says: castVoteWithReason counts the caller's own vote with a reason
  for:
  - notes
- id: directparams
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: governance/Governor.sol
  lines:
  - 483
  - 491
  has: address voter = _msgSender(); return _castVote(proposalId, voter, support, reason, params);
  says: castVoteWithReasonAndParams counts the caller's own vote, fractional params included
  for:
  - action
  - justification
- id: zero
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 142
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature
  for:
  - what
- id: zerorevert
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: utils/cryptography/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover turns an invalid signature into a revert
  for:
  - what
- id: ozversion
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: governance/Governor.sol
  line: 2
  has: // OpenZeppelin Contracts (last updated v4.9.1) (governance/Governor.sol)
  says: the Governor is OpenZeppelin's 4.9 line, which recovers with ECDSA only
  for:
  - evidence-1
- id: active
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: governance/Governor.sol
  line: 573
  has: 'require(state(proposalId) == ProposalState.Active, "Governor: vote not currently active");'
  says: a vote, signed or direct, counts only while the proposal is Active
  for:
  - evidence-2
  - what
- id: weight
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: src/GovernorCountingFractional.sol
  lines:
  - 135
  - 138
  has: 'require(totalWeight > 0, "GovernorCountingFractional: no weight");'
  says: a vote needs voting weight at the proposal's snapshot, not yet all cast
  for:
  - notes
- id: enum
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: governance/IGovernor.sol
  lines:
  - 15
  - 24
  has: Pending, Active, Canceled, Defeated,
  says: proposal state 3 is Defeated; Active is 1
  for:
  - evidence-2
- id: proposeline
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: governance/Governor.sol
  lines:
  - 278
  - 281
  has: getVotes(proposer, currentTimepoint - 1) >= proposalThreshold(),
  says: propose needs the proposer's votes at or above the proposal threshold
  for:
  - evidence-2
  - what
- id: setters
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: governance/extensions/GovernorSettings.sol
  lines:
  - 66
  - 75
  has: function setProposalThreshold(uint256 newProposalThreshold) public virtual onlyGovernance {
  says: the voting period and the proposal threshold change only through governance
  for:
  - notes
- id: executor
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: governance/extensions/GovernorTimelockControl.sol
  lines:
  - 148
  - 150
  has: return address(_timelock);
  says: the governance executor is the timelock
  for:
  - notes
- id: name
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: src/GuineaPigGovernor.sol
  line: 28
  has: string private constant GOVERNOR_NAME = "Guinea Pig DAO Governor v1";
  says: the verified source names the governor Guinea Pig DAO Governor v1
  for:
  - notes
- id: state
  call: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  fn: state(uint256)(uint8)
  args:
  - '2405240243815425118676058458865836815937063269446182588682701119706736818922'
  is: 3
  says: 'the proposal created at block 26,394,004 is Defeated at the block: its vote is closed'
  for:
  - evidence-2
- id: created
  logs: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26394004
  to: 26394004
  count: 1
  has: 055151570ffa28cc1181fb8f93ed87be16ca39de3e6c13f565220277c6fafaea
  says: this governor emitted ProposalCreated for that proposal id at block 26,394,004
  for:
  - evidence-2
- id: period
  call: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  fn: votingPeriod()(uint256)
  args: []
  is: 7200
  says: a vote stays open for 7,200 blocks
  for:
  - evidence-2
  - what
- id: threshold
  call: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  fn: proposalThreshold()(uint256)
  args: []
  is: '24000000000000000000000'
  says: the proposal threshold is 24,000 x 10^18 votes
  for:
  - evidence-2
  - what
- id: canpropose
  call: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  fn: getVotes(address,uint256)(uint256)
  args:
  - '0x9836c4edd97fec117bfb5a33ab46ef8dd965ad1c'
  - 26438998
  is: '60000000000000000000000'
  says: the proposer of that proposal has 60,000 x 10^18 votes one block before the block, above the threshold
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  has: 1626ba7e
  absent: true
  says: the runtime code does not hold the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271s
  bytecode: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  has: 0b135d3f
  absent: true
  says: nor the form OpenZeppelin 5.6 compiles it to (shifted left one bit at run time)
  for:
  - evidence-1
  - what
- id: proposer
  logs: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26394004
  to: 26394004
  count: 1
  has: 0000000000000000000000009836c4edd97fec117bfb5a33ab46ef8dd965ad1c
  says: the ProposalCreated event of block 26,394,004 names 0x9836c4ed… as the proposer
  for:
  - evidence-2
  - what
- id: delay
  call: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  fn: votingDelay()(uint256)
  args: []
  is: 25
  says: a vote opens 25 blocks after its proposal
  for:
  - evidence-2
  - what
- id: none-1
  logs: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26431774
  to: 26432773
  count: 0
  says: no proposal was created in blocks 26,431,774 to 26,432,773
  for:
  - evidence-2
  - what
- id: none-2
  logs: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26432774
  to: 26433773
  count: 0
  says: no proposal was created in blocks 26,432,774 to 26,433,773
  for:
  - evidence-2
  - what
- id: none-3
  logs: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26433774
  to: 26434773
  count: 0
  says: no proposal was created in blocks 26,433,774 to 26,434,773
  for:
  - evidence-2
  - what
- id: none-4
  logs: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26434774
  to: 26435773
  count: 0
  says: no proposal was created in blocks 26,434,774 to 26,435,773
  for:
  - evidence-2
  - what
- id: none-5
  logs: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26435774
  to: 26436773
  count: 0
  says: no proposal was created in blocks 26,435,774 to 26,436,773
  for:
  - evidence-2
  - what
- id: none-6
  logs: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26436774
  to: 26437773
  count: 0
  says: no proposal was created in blocks 26,436,774 to 26,437,773
  for:
  - evidence-2
  - what
- id: none-7
  logs: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26437774
  to: 26438773
  count: 0
  says: no proposal was created in blocks 26,437,774 to 26,438,773
  for:
  - evidence-2
  - what
- id: none-8
  logs: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26438774
  to: 26438999
  count: 0
  says: no proposal was created in blocks 26,438,774 to 26,438,999
  for:
  - evidence-2
  - what
- id: ext
  call: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  fn: lateQuorumVoteExtension()(uint64)
  args: []
  is: 10
  says: a vote that reaches quorum late stays open at most 10 blocks after that vote
  for:
  - evidence-2
  - what
- id: extline
  source: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  file: lib/flexible-voting/lib/openzeppelin-contracts/contracts/governance/extensions/GovernorPreventLateQuorum.sol
  line: 65
  has: uint64 extendedDeadline = clock() + lateQuorumVoteExtension();
  says: the extended deadline is the block of the vote that reached quorum plus the extension
  for:
  - evidence-2
  - what
- id: none-0
  logs: '0x96032d2b0640c220fc5128cac3e4962aca570c61'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26431764
  to: 26431773
  count: 0
  says: no proposal was created in blocks 26,431,764 to 26,431,773
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-96032d2b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GuineaPigGovernor is an OpenZeppelin Governor 4.9 with fractional vote counting and a late-quorum
    extension. castVoteBySig and castVoteWithReasonAndParamsBySig recover the voter with ECDSA only (no SignatureChecker,
    no ERC-1271); castVote and its variants do the same act by a direct call. PQ-19, INFORMATIONAL (was LOW): a
    voter whose account takes real code loses only the signed vote. Dormant at the block, as far as read: no proposal
    was created in the 7,235 blocks before the block, which is the longest a vote lasts under the settings read
    there (delay 25, period 7,200, late-quorum extension 10), and the proposal of block 26,394,004 is Defeated;
    its proposer holds more votes than the threshold and can propose again; the code has no pause. No team is named
    (the governor''s own name constant is not a team). The refuter agreed with the first draft. Corrections by the
    reader after four card checks found a sentence unproven each time: the reader read votingDelay, the late-quorum
    extension and the ProposalCreated logs of the last 7,235 blocks (none), added a check that names the proposer,
    and reworded the third sentence and the second bullet to say only what the reads show. A proposal made earlier
    under longer settings was not looked for; the card and its notes say so.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines and reads at the block back every claim: ECDSA-only signed votes beside castVote, and the dormant state as stated (no proposal in 25 + 7,200 + 10 blocks, the settings read)"
  claims: "33fc330e8767aa45343241c19d2d925563864db9af0ddff397bd618141568734"
related: []
---

## What happens

This governor counts a vote from the voter's own call or from its relayed ECDSA signature. A voter whose account takes real code loses the signed vote; an EIP-7702 delegation keeps both. Dormant at the block: no proposal in the last 7,235 blocks, the longest a vote lasts under the settings read.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x96032d2b0640c220fc5128cac3e4962aca570c61#code) takes the voter from ECDSA.recover (OpenZeppelin 4.9) and asks no contract; castVote takes msg.sender.
- No proposal was created in the last 7,235 blocks, the longest a vote lasts under the settings read; [propose](https://etherscan.io/address/0x96032d2b0640c220fc5128cac3e4962aca570c61#code) needs the threshold, which the proposer of block 26,394,004 holds.

## Reviewer notes

### Mechanism

An OpenZeppelin 4.9 Governor with flexible-voting's GovernorCountingFractional. castVoteBySig (Governor.sol lines 496-510) recovers the voter from an EIP-712 Ballot with ECDSA.recover and counts that voter's vote. castVoteWithReasonAndParamsBySig runs the fractional module's version (GuineaPigGovernor.sol lines 59-71, GovernorCountingFractional.sol lines 268-343): ECDSA.recover again, and for 64-byte params the voter's fractionalVoteNonce. No contract is asked. When ecrecover returns nothing, recover reverts (ECDSA.sol lines 139-142, 27). castVote and its two variants (Governor.sol lines 463-491) count msg.sender's vote through the same _castVote. Guards on both paths: the proposal is Active (line 573); the voter's past votes are above zero and not all cast (GovernorCountingFractional.sol lines 135-138). At block 26,438,999 the proposal created at block 26,394,004 is Defeated, so its vote is closed; votingPeriod is 7,200 blocks, votingDelay 25 and the late-quorum extension 10 (GovernorPreventLateQuorum), and no ProposalCreated was emitted in the 7,235 blocks before the block, the longest a vote lasts under these settings. propose (lines 268-316) opens a vote for any account whose votes reach proposalThreshold; the proposer of that proposal, 0x9836c4ed (named in its ProposalCreated event), has 60,000 x 10^18 against a threshold of 24,000 x 10^18. setVotingPeriod and setProposalThreshold are onlyGovernance: the timelock, through a passed proposal.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for voters with real code: every recovery is ECDSA.recover (Governor.sol 503, 524; GovernorCountingFractional.sol 289); no source file has isValidSignature; the code has neither 1626ba7e nor 0b135d3f.
- Ruled out: a lost act: castVote and its variants count the caller's vote with the same weight, fractional params included.
- Ruled out: a stored or fixed signer key: the recovered address is the voter itself, compared with no stored value.
- Ruled out: code not in use here: no proxy; the proposal of block 26,394,004 was made at this address.
- Ruled out: path closed for good: no pause or end flag in the code; the window is each proposal's voting period, and propose is open to any account at the threshold.
- Ruled out: the vote token's delegateBySig and permit, and the second address running this code: other rows.
- Ruled out: a vote open on another proposal: a vote is open from 25 blocks after its proposal to at most 7,235 blocks after it (delay, period and late-quorum extension read at the block), and no ProposalCreated was emitted in blocks 26,431,764 to 26,438,999. A proposal made earlier under longer settings would escape this; settings change only through a passed proposal, and no such change was looked for.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
