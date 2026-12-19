---
id: governoralpha-1a76ff40-signed-shortcut-lost
format: 2
title: Governor voters lose signed ballots after migrating to real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating voters lose signed ballots, but can still call castVote directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a76ff40cddbf908e3289414d54f6caa85bef0a2'
  name: GovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0x1a76ff40cddbf908e3289414d54f6caa85bef0a2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters to prepare direct castVote calls before moving their accounts to real code.
evidence_level: source
checks:
- id: signed
  source: '0x1a76ff40cddbf908e3289414d54f6caa85bef0a2'
  file: contracts/GovernorAlpha.sol
  lines:
  - 254
  - 261
  has: address signatory = ecrecover(digest, v, r, s);
  says: Signed ballots recover their voter and reject failed recovery without a contract-signature fallback.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x1a76ff40cddbf908e3289414d54f6caa85bef0a2'
  file: contracts/GovernorAlpha.sol
  lines:
  - 250
  - 252
  has: return _castVote(msg.sender, proposalId, support);
  says: The voter can call castVote directly without signature recovery.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: vote
  source: '0x1a76ff40cddbf908e3289414d54f6caa85bef0a2'
  file: contracts/GovernorAlpha.sol
  lines:
  - 263
  - 280
  has: uint256 votes = peak.getPriorVotes(voter, proposal.startBlock);
  says: Both paths share active-proposal and receipt guards, obtain voting weight, and update the vote receipt and
    totals.
  for:
  - evidence-2
  - what
- id: propose
  source: '0x1a76ff40cddbf908e3289414d54f6caa85bef0a2'
  file: contracts/GovernorAlpha.sol
  lines:
  - 138
  - 175
  has: uint startBlock = add256(block.number, votingDelay());
  says: Eligible proposers create new voting windows subject to vote threshold, valid actions, and no pending or
    active proposal of their own.
  for:
  - what
- id: states
  source: '0x1a76ff40cddbf908e3289414d54f6caa85bef0a2'
  file: contracts/GovernorAlpha.sol
  lines:
  - 94
  - 103
  has: Executed
  says: The proposal enum assigns Canceled=2 and Executed=7.
  for:
  - evidence-2
- id: count
  call: '0x1a76ff40cddbf908e3289414d54f6caa85bef0a2'
  fn: proposalCount()(uint256)
  is: 3
  says: There are three proposals at the block.
  for:
  - evidence-2
  - what
- id: state1
  call: '0x1a76ff40cddbf908e3289414d54f6caa85bef0a2'
  fn: state(uint256)(uint8)
  args:
  - 1
  is: 2
  says: Proposal 1 is canceled.
  for:
  - evidence-2
  - what
- id: state2
  call: '0x1a76ff40cddbf908e3289414d54f6caa85bef0a2'
  fn: state(uint256)(uint8)
  args:
  - 2
  is: 7
  says: Proposal 2 is executed.
  for:
  - evidence-2
  - what
- id: state3
  call: '0x1a76ff40cddbf908e3289414d54f6caa85bef0a2'
  fn: state(uint256)(uint8)
  args:
  - 3
  is: 7
  says: Proposal 3 is executed.
  for:
  - evidence-2
  - what
- id: token
  call: '0x1a76ff40cddbf908e3289414d54f6caa85bef0a2'
  fn: peak()(address)
  is: '0x630d98424efe0ea27fb1b3ab7741907dffeaad78'
  says: The voting weight dependency is the stored PEAK token.
  for:
  - notes
- id: threshold
  source: '0x1a76ff40cddbf908e3289414d54f6caa85bef0a2'
  file: contracts/GovernorAlpha.sol
  line: 14
  has: return 10_000_000e8;
  says: The proposal threshold is 1,000,000,000,000,000 voting units.
  for:
  - notes
- id: weight
  call: '0x630d98424efe0ea27fb1b3ab7741907dffeaad78'
  fn: getPriorVotes(address,uint256)(uint256)
  args:
  - '0x7b1d2628204911bf17a4aca1d7a995dbd3356372'
  - 26438998
  is: 4000000000000000
  says: A previous proposer remains above the threshold at the preceding block.
  for:
  - notes
- id: latest
  call: '0x1a76ff40cddbf908e3289414d54f6caa85bef0a2'
  fn: latestProposalIds(address)(uint256)
  args:
  - '0x7b1d2628204911bf17a4aca1d7a995dbd3356372'
  is: 3
  says: That account's latest proposal is proposal 3, already executed.
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1a76ff40, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: GovernorAlpha accepts signed ballots beside direct voting through the same guard and receipt logic.
    Voting is not active at the block; propose can open new windows and an eligible prior proposer remains above
    threshold. PQ-19 INFORMATIONAL replaces the old LOW classification because a voter must migrate before losing
    the signed path; arrange direct castVote. No corrections or replay claims.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed and direct ballots share voting guards; pinned proposal states and proposer weight support the disclosed inactivity and reopening through propose."
  claims: "56b33d88cff03ab44f8e7d72be363e9e58616d0505f9b2acffd9037092c8ddff"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed and direct ballots share voting guards; pinned proposal states and proposer weight support the disclosed inactivity and reopening through propose."
  claims: "56b33d88cff03ab44f8e7d72be363e9e58616d0505f9b2acffd9037092c8ddff"
related: []
---

## What happens

Voting is not active at the block; propose creates new voting windows. Under EIP-8151, voters moving to real code lose castVoteBySig but retain direct castVote; EIP-7702 delegation keeps recovery working.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x1a76ff40cddbf908e3289414d54f6caa85bef0a2#code) recovers the voter; castVote uses the caller instead.
- [Voting](https://etherscan.io/address/0x1a76ff40cddbf908e3289414d54f6caa85bef0a2#code) shares an active-proposal guard; all three existing proposals are canceled or executed.

## Reviewer notes

### Mechanism

GovernorAlpha.sol 254-260 hashes a ballot and uses ecrecover to identify its voter, rejecting failed recovery without ERC-1271 fallback. Lines 250-251 pass msg.sender into the same _castVote function. Lines 263-280 require an active proposal and no prior vote by that account, read snapshot voting weight from peak, and update totals and receipt. No proposal is active at the block: proposalCount is 3 and states are Canceled, Executed, Executed. propose (138-175) creates new windows for callers above the voting threshold with no pending or active proposal. The proposer of proposal 3 still has 4,000,000,000,000,000 prior votes, above the 1,000,000,000,000,000 threshold, and its latest proposal is executed. This is a migration notice about voters' future signed ballots, not a claim that a voting window is currently active.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Direct voting remains available under the same proposal and receipt guards; no stored signer rotation is required.
- Ruled out: The verified signed-ballot body has no ERC-1271 alternative. The recovered address itself is the voter, rather than an operator key.
- Ruled out: All current windows have ended, but propose creates new ones; this is not permanent closure. The checked prior proposer remains above the proposal threshold.
- Ruled out: The source uses a constructor and this address stores three proposals, including two executed ones; this is not an unused template inference.
- Ruled out: No replay was supplied or executed. No claim about sender gas limits or all assets held is made. Ballots are alternatives to direct voting, not escrow claims another party must redeem.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
