---
id: governor-8572f6de-signed-shortcut-lost
format: 2
title: Voters whose accounts take real code lose signed voting here
status: confirmed
severity: INFORMATIONAL
justification: Breaks a voter's signed vote once its account takes real code; voting by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  name: Governor
  code: verified
  code_url: https://etherscan.io/address/0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6#code
  copies: 2
  family: 7837232928f21193a2214aac2fec9db0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Ask voters whose accounts will take real code to vote with castVote from the account itself.
evidence_level: source
checks:
- id: ecrecover
  source: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  file: Governor.sol
  line: 383
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the signer of the ballot with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  file: Governor.sol
  lines:
  - 384
  - 387
  has: signatory != address(0),
  says: a recovery that returns nothing makes the signed vote revert
  for:
  - what
- id: sig-voter
  source: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  file: Governor.sol
  line: 388
  has: return _castVote(signatory, proposalId, support);
  says: the recovered address is counted as the voter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twin
  source: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  file: Governor.sol
  line: 359
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote counts the caller's vote through the same _castVote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: weight
  source: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  file: Governor.sol
  line: 406
  has: uint96 votes = blender.getPriorVotes(voter, proposal.startBlock);
  says: a vote weighs the voter's token votes at the proposal's start block
  for:
  - what
- id: active-guard
  source: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  file: Governor.sol
  line: 397
  has: state(proposalId) == ProposalState.Active,
  says: a vote counts only while its proposal is Active
  for:
  - what
- id: id-guard
  source: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  file: Governor.sol
  line: 330
  has: proposalCount >= proposalId && proposalId > 0,
  says: state() accepts only ids from 1 to proposalCount
  for:
  - what
- id: ids-in-order
  source: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  file: Governor.sol
  line: 189
  has: proposalCount++;
  says: each new proposal takes the next id
  for:
  - notes
- id: sequential
  source: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  file: Governor.sol
  lines:
  - 186
  - 187
  has: uint256 endBlock = _add256(startBlock, votingPeriod());
  says: a proposal starts after votingDelay and ends votingPeriod blocks later
  for:
  - notes
- id: delay-const
  source: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  file: Governor.sol
  lines:
  - 25
  - 26
  has: function votingDelay() public pure returns (uint256) {
  says: the voting delay is a pure constant of 1 block
  for:
  - notes
- id: period-const
  source: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  file: Governor.sol
  lines:
  - 30
  - 31
  has: return 40320;
  says: the voting period is a pure constant of 40,320 blocks
  for:
  - notes
- id: threshold
  source: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  file: Governor.sol
  lines:
  - 154
  - 158
  has: blender.getPriorVotes(msg.sender, _sub256(block.number, 1)) >
  says: propose is open to any account with more prior votes than the threshold
  for:
  - what
- id: threshold-value
  source: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  file: Governor.sol
  line: 16
  has: return 4200000e18;
  says: the proposal threshold is 4,200,000 tokens
  for:
  - what
- id: no-1271
  bytecode: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature
  for:
  - what
- id: count
  call: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  fn: proposalCount()(uint256)
  args: []
  is: '0'
  says: no proposal has ever been created
  for:
  - what
- id: token
  call: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  fn: blender()(address)
  args: []
  is: '0x72bf4427d6f433f6ee0229f2d81c267299aed9d1'
  says: the vote token
  for:
  - what
- id: supply
  call: '0x72bf4427d6f433f6ee0229f2d81c267299aed9d1'
  fn: totalSupply()(uint256)
  args: []
  is: '420000000000000000000000000'
  says: the token supply (420 million) exceeds the proposal threshold
  for:
  - what
- id: tl
  call: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  fn: timelock()(address)
  args: []
  is: '0xc6be6f687378f5c560622f688dbe3ada73a644f7'
  says: the governor's timelock
  for:
  - evidence-2
- id: tl-admin
  call: '0xc6be6f687378f5c560622f688dbe3ada73a644f7'
  fn: admin()(address)
  args: []
  is: '0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6'
  says: the timelock's admin is this governor
  for:
  - evidence-2
- id: tl-pending
  call: '0xc6be6f687378f5c560622f688dbe3ada73a644f7'
  fn: pendingAdmin()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: the timelock has no pending admin
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8572f6de, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this governor counts castVoteBySig for
    the address ecrecover returns, beside the direct castVote. Dormant: proposalCount is 0 until a holder above
    the threshold proposes. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig counts the ecrecover signer (Governor.sol:383-388), castVote counts msg.sender via the same _castVote (359); proposalCount 0 read, path stated dormant; timelock reads match"
  claims: "814a404a2100d0cdaf0e3ab1e18474fdad8759984b80804e65e7e41e65fb206b"
related: []
---

## What happens

Holders vote on proposals by a direct call or by an ECDSA signature anyone can submit. A voter whose account takes real code loses the signed vote but can still vote directly; an EIP-7702 delegation keeps working. No proposal exists yet; a holder with over 4.2 million votes can create one.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x8572f6de356cceeb2f0d6a62c9eae61188f1b0f6#code) counts the vote of the address ecrecover returns; castVote counts the caller's, with the same checks.
- The [timelock](https://etherscan.io/address/0xc6be6f687378f5c560622f688dbe3ada73a644f7#readContract) names this governor as its admin and has no pending admin.

## Reviewer notes

### Mechanism

castVoteBySig (lines 362-389) recovers the ballot's signer with ecrecover (line 383), requires a non-zero result and passes it to _castVote as the voter (line 388); castVote (lines 358-360) passes msg.sender to the same _castVote. _castVote requires the proposal to be Active (line 397), the voter not to have voted, and weighs the vote by the token's getPriorVotes at the start block (line 406). Under EIP-8151 a voter account with real code recovers nothing and the signed vote reverts; castVote from that account still counts. State at the block: proposalCount is 0, and state() requires 0 < id <= proposalCount (line 330), so no vote of either kind can run: the path is dormant. Why the newest proposal decides in general: propose increments proposalCount for each new id (line 189) and sets startBlock = block + votingDelay and endBlock = startBlock + votingPeriod (lines 186-187), both pure constants (1 and 40,320 blocks, lines 25-31), so proposals(proposalCount) starts and ends last; with no proposal at all none is pending or active. propose is open to any account with more than 4,200,000e18 prior votes (lines 154-158); the token's supply is 420,000,000e18. timelock and token are set only in the constructor (lines 142-145); the contract has no owner, guardian or setter. The timelock's admin is this governor and its pendingAdmin is zero.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: the source has no isValidSignature and imports no library; the bytecode lacks 0x1626ba7e.
- Ruled out: PQ-17/PQ-16: the recovered address is not compared with a stored key; it is the voter, and castVote is the direct twin.
- Ruled out: not in use as an implementation: it is a direct deployment set up by its constructor (timelock and token set), and its timelock answers to it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
