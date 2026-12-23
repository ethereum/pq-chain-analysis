---
id: aegisgovernance-9aea1175-signed-shortcut-lost
format: 2
title: Voters whose accounts take real code lose voting by signature
status: confirmed
severity: INFORMATIONAL
justification: Only a voter that moves its own account to real code loses the signed vote; voting by a direct call
  stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0'
  name: AegisGovernance
  code: verified
  code_url: https://etherscan.io/address/0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0#code
  copies: 3
  family: 2f874013a244c9c9bda7d364dceca8c0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell voters to vote with castVote from their own account once it runs real code; signed votes stop counting.
evidence_level: source
checks:
- id: sig
  source: '0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0'
  file: AegisGovernance.sol
  line: 246
  has: address signatory = ecrecover(digest, _v, _r, _s);
  says: castVoteBySig recovers the voter with ecrecover and asks no ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: to-signer
  source: '0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0'
  file: AegisGovernance.sol
  line: 248
  has: return _castVote(signatory, _proposalId, _support);
  says: the vote is cast as the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0'
  file: AegisGovernance.sol
  line: 239
  has: return _castVote(msg.sender, _proposalId, _support);
  says: castVote casts the same vote for the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: active
  source: '0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0'
  file: AegisGovernance.sol
  line: 252
  has: 'require(state(_proposalId) == ProposalState.Active, "AegisGovernance::_castVote: voting is closed");'
  says: a vote counts only while its proposal is active
  for:
  - evidence-2
  - what
- id: ids
  source: '0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0'
  file: AegisGovernance.sol
  lines:
  - 141
  - 143
  has: 'proposalCount++; Proposal memory newProposal = Proposal({ id: proposalCount,'
  says: each new proposal takes the next id
  for:
  - what
- id: start
  source: '0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0'
  file: AegisGovernance.sol
  line: 138
  has: uint startBlock = add256(block.number, votingDelay());
  says: voting starts at the proposal's block plus the voting delay
  for:
  - what
- id: end
  source: '0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0'
  file: AegisGovernance.sol
  line: 139
  has: uint endBlock = add256(startBlock, votingPeriod());
  says: voting ends at the start plus the voting period
  for:
  - what
- id: delay
  source: '0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0'
  file: AegisGovernance.sol
  line: 17
  has: function votingDelay() public pure returns (uint) { return 1; }
  says: the voting delay is a constant
  for:
  - what
- id: period
  source: '0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0'
  file: AegisGovernance.sol
  line: 18
  has: function votingPeriod() public pure returns (uint) { return 17280; }
  says: the voting period is a constant, so later proposals end later
  for:
  - what
- id: count
  call: '0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0'
  fn: proposalCount()(uint256)
  is: 5
  says: 5 proposals have been made
  for:
  - evidence-2
  - what
- id: last
  call: '0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0'
  fn: proposals(uint256)(uint256,address,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - 5
  is:
  - 5
  - '0x78b8769d243957ca910583d9ba6fbd7ce14626e7'
  - 1610962936
  - 11638749
  - 11656029
  - 50000000000000
  - 0
  - false
  - true
  says: proposal 5 ended voting at block 11656029 and was executed
  for:
  - evidence-2
  - what
- id: guardian
  call: '0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0'
  fn: guardian()(address)
  is: '0x1d196f7d329438df306c892036b08989a853430d'
  says: the guardian, who can cancel proposals
  for:
  - notes
- id: timelock
  call: '0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0'
  fn: timelock()(address)
  is: '0x6ef858d5442f9d4452ec5e271d79c67c6a2dc74f'
  says: the timelock this governor queues into
  for:
  - notes
- id: tl-admin
  call: '0x6ef858d5442f9d4452ec5e271d79c67c6a2dc74f'
  fn: admin()(address)
  is: '0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0'
  says: the timelock's admin is this governor, so it is the governance in use
  for:
  - notes
- id: tl-pending
  call: '0x6ef858d5442f9d4452ec5e271d79c67c6a2dc74f'
  fn: pendingAdmin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no handover of the timelock is pending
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
- who: r-9aea1175, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Aegis governance''s castVoteBySig recovers
    the voter with ecrecover only, beside the direct castVote. Dormant: proposal 5 of 5 was executed and its voting
    ended at block 11,656,029; delay and period are constants and ids are given in order. The refuter agreed; the
    card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig ecrecovers (AegisGovernance.sol:246) and votes as signer (248) beside castVote (239); proposal 5 of 5 executed, ended block 11656029, so dormant as stated"
  claims: "fd6d1bd6e1b24e4bfebecdd2cbc14a01c2584eb71dafa58de5ee3d4ec925c239"
related: []
---

## What happens

This governor counts an ECDSA-signed vote as the vote of the recovered address, beside a direct vote. A voter whose account takes real code loses the signed vote; an EIP-7702 delegation keeps working. It is dormant: its latest of 5 proposals was executed and voting on it ended long ago.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0#code) recovers the signer with ECDSA and casts the vote as that address; castVote does the same for the caller.
- [Proposal 5](https://etherscan.io/address/0x9aea11759a81bc5d9c63433ee3dfdd79155ff8a0#readContract), the latest, closed at block 11,656,029 and was executed; votes count only in an active proposal.

## Reviewer notes

### Mechanism

castVoteBySig (lines 242-249) builds an EIP-712 digest of (proposalId, support), recovers the signer with ecrecover (246), requires a non-zero address and calls _castVote for it (248). castVote (237-240) calls _castVote for msg.sender. _castVote (251-269) requires state Active (252) and weighs the vote by the tokens that voter locked for that proposal through votesLockup (99-106). Ids are given in order (141, 143); start is block plus the constant delay (17, 138) and end is start plus the constant period (18, 139), so the latest proposal ends last. Proposal 5 of 5 ended at block 11,656,029 and is executed, so no proposal is open. A new proposal needs the proposer's own locked tokens to reach proposalThreshold (126); no check shows who holds that much. The timelock 0x6ef858d5442f9d4452ec5e271d79c67c6a2dc74f has this governor as admin and no pending admin, so this is the governance in use. The guardian is 0x1d196f7d329438df306c892036b08989a853430d and can cancel proposals (196).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path: the source has no isValidSignature and no signature library; ecrecover at line 246 is the only check.
- Ruled out: A rated issue: the recovery forwards all gas (Solidity ecrecover), and nobody else relies on a held signature; a signed vote is checked in the call that counts it.
- Ruled out: A retired copy or an implementation: the constructor (75-78) sets timelock and guardian here, and the timelock's admin is this governor.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
