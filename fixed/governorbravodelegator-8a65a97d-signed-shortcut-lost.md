---
id: governorbravodelegator-8a65a97d-signed-shortcut-lost
format: 2
title: Signed ballots stop counting for voters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed ballot fails, and only for a voter whose account takes real code; direct voting stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a65a97d96b48007cfd01a501ab0daa62c6bbf0c'
  name: GovernorBravoDelegator
  code: verified
  code_url: https://etherscan.io/address/0xe69d411ebb798638cd9aa4c668d48f09378d6fe4#code
  proxy_of: '0xe69d411ebb798638cd9aa4c668d48f09378d6fe4'
  copies: 3
  family: fb3cce0446b45b7230c1cc4906800458
  upgradeable: 'yes'
  admin: '0x76d266dfd3754f090488ae12f6bd115cd7e77ebd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell voters whose accounts take real code to vote with castVote instead of a signed ballot.
evidence_level: source
checks:
- id: recover
  source: '0xe69d411ebb798638cd9aa4c668d48f09378d6fe4'
  file: contracts/GovernorBravoDelegate.sol
  line: 258
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the voter from the signature with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sig-voter
  source: '0xe69d411ebb798638cd9aa4c668d48f09378d6fe4'
  file: contracts/GovernorBravoDelegate.sol
  line: 260
  has: emit VoteCast(signatory, proposalId, support, castVoteInternal(signatory, proposalId, support), "");
  says: the vote is counted for the recovered signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xe69d411ebb798638cd9aa4c668d48f09378d6fe4'
  file: contracts/GovernorBravoDelegate.sol
  line: 237
  has: emit VoteCast(msg.sender, proposalId, support, castVoteInternal(msg.sender, proposalId, support), "");
  says: castVote counts the caller's own vote through the same internal function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: active-gate
  source: '0xe69d411ebb798638cd9aa4c668d48f09378d6fe4'
  file: contracts/GovernorBravoDelegate.sol
  line: 271
  has: 'require(state(proposalId) == ProposalState.Active, "GovernorBravo::castVoteInternal: voting is closed");'
  says: a vote needs an active proposal
  for:
  - what
- id: state-gate
  source: '0xe69d411ebb798638cd9aa4c668d48f09378d6fe4'
  file: contracts/GovernorBravoDelegate.sol
  line: 210
  has: 'require(proposalCount >= proposalId && proposalId > initialProposalId, "GovernorBravo::state: invalid proposal
    id");'
  says: a proposal id is valid only between initialProposalId and proposalCount
  for:
  - evidence-2
  - what
- id: initiate
  source: '0xe69d411ebb798638cd9aa4c668d48f09378d6fe4'
  file: contracts/GovernorBravoDelegate.sol
  lines:
  - 370
  - 376
  has: 'require(msg.sender == admin, "GovernorBravo::_initiate: admin only");'
  says: the admin starts the governor with _initiate, which also calls the timelock's acceptAdmin
  for:
  - notes
- id: set-impl
  source: '0x8a65a97d96b48007cfd01a501ab0daa62c6bbf0c'
  file: contracts/GovernorBravoDelegator.sol
  line: 37
  has: 'require(msg.sender == admin, "GovernorBravoDelegator::_setImplementation: admin only");'
  says: the admin can replace the implementation
  for:
  - upgradeable
- id: impl
  storage: '0x8a65a97d96b48007cfd01a501ab0daa62c6bbf0c'
  slot: '0x2'
  is: '0x000000000000000000000000e69d411ebb798638cd9aa4c668d48f09378d6fe4'
  says: the proxy's implementation slot points at the GovernorBravoDelegate code
  for:
  - proxy_of
- id: init
  call: '0x8a65a97d96b48007cfd01a501ab0daa62c6bbf0c'
  fn: initialProposalId()(uint256)
  args: []
  is: 1
  says: 'the governor was started: proposal ids above 1 are valid'
  for:
  - evidence-2
  - what
- id: count
  call: '0x8a65a97d96b48007cfd01a501ab0daa62c6bbf0c'
  fn: proposalCount()(uint256)
  args: []
  is: 4
  says: the last proposal id is 4
  for:
  - evidence-2
  - what
- id: admin
  call: '0x8a65a97d96b48007cfd01a501ab0daa62c6bbf0c'
  fn: admin()(address)
  args: []
  is: '0x76d266dfd3754f090488ae12f6bd115cd7e77ebd'
  says: who can start the governor and replace its implementation
  for:
  - upgradeable
- id: admin-code
  code: '0x76d266dfd3754f090488ae12f6bd115cd7e77ebd'
  is: empty
  says: the admin is a plain account, presumed live
  for:
  - notes
- id: propose-count
  source: '0xe69d411ebb798638cd9aa4c668d48f09378d6fe4'
  file: contracts/GovernorBravoDelegate.sol
  line: 93
  has: proposalCount++;
  says: propose creates a new proposal with the next id
  for:
  - what
- id: st2
  call: '0x8a65a97d96b48007cfd01a501ab0daa62c6bbf0c'
  fn: state(uint256)(uint8)
  args:
  - 2
  is: 7
  says: proposal 2 is Executed
  for:
  - evidence-2
  - what
- id: st3
  call: '0x8a65a97d96b48007cfd01a501ab0daa62c6bbf0c'
  fn: state(uint256)(uint8)
  args:
  - 3
  is: 2
  says: proposal 3 is Canceled
  for:
  - evidence-2
  - what
- id: st4
  call: '0x8a65a97d96b48007cfd01a501ab0daa62c6bbf0c'
  fn: state(uint256)(uint8)
  args:
  - 4
  is: 6
  says: proposal 4 is Expired
  for:
  - evidence-2
  - what
- id: met-addr
  call: '0x8a65a97d96b48007cfd01a501ab0daa62c6bbf0c'
  fn: met()(address)
  args: []
  is: '0x2ebd53d035150f328bd754d6dc66b99b0edb89aa'
  says: the governor counts votes from this token
  for:
  - what
- id: met-code
  code: '0x2ebd53d035150f328bd754d6dc66b99b0edb89aa'
  is: contract
  says: the vote token has code at the block
  for:
  - what
- id: met-votes
  call: '0x2ebd53d035150f328bd754d6dc66b99b0edb89aa'
  fn: getPastVotes(address,uint256)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 26438998
  is: '0'
  says: the token answers getPastVotes, which propose and castVote call first
  for:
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
- who: r-8a65a97d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this GovernorBravo proxy counts castVoteBySig
    for the address ecrecover returns, beside the direct castVote. Dormant: its three proposals are executed, canceled
    and expired; a new proposal reopens voting, and the vote token answers at the block. The first refuter''s question
    (the vote token was not read) is answered by checks of met() and getPastVotes; the refuter agreed after the
    edit and the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig (GovernorBravoDelegate.sol:254-261) counts the ecrecover signer; castVote (237) is the direct twin; state() of ids 2-4 read 7, 2, 6 = Executed, Canceled, Expired"
  claims: "d0c8d36231c9e3d391879d17b7487a84b6ad64872dfcb365ce43ee58c8b57b68"
related: []
---

## What happens

This governor counts a vote cast by a direct call or by an ECDSA-signed ballot. No proposal is open: its three proposals were executed, canceled and expired. A new proposal would reopen voting. A voter whose account takes real code loses the signed ballot only; an EIP-7702 delegation keeps working.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xe69d411ebb798638cd9aa4c668d48f09378d6fe4#code) counts the vote of whoever the ECDSA signature recovers; castVote counts the caller's vote.
- [The governor](https://etherscan.io/address/0x8a65a97d96b48007cfd01a501ab0daa62c6bbf0c#readProxyContract) has three proposals, ids 2 to 4: executed, canceled and expired; none is open for votes.

## Reviewer notes

### Mechanism

The address is a delegator proxy; slot 2 points at the delegate, which runs every call. castVoteBySig builds an EIP-712 digest of (proposalId, support), recovers the signer with ecrecover, requires a nonzero result and counts the vote for that signer through castVoteInternal. castVote and castVoteWithReason count the caller's own vote through the same function. castVoteInternal requires state(proposalId) to be Active; state accepts ids above initialProposalId (1) up to proposalCount (4). The states of ids 2, 3 and 4 are Executed, Canceled and Expired, so no proposal is open for votes at the block; a new proposal from propose reopens voting. The admin, a plain account, can replace the implementation with _setImplementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig recovers with ecrecover and never calls the voter (lines 254-261).
- Ruled out: a stored signer: the recovered address is the voter itself, and castVote gives the same act by a direct call, so this is the direct-twin notice, not a stored-key one.
- Ruled out: a repeated ballot is refused by hasVoted (line 275).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
