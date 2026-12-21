---
id: dao-9780b4a6-signed-shortcut-lost
format: 2
title: Signed votes stop counting for voters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a voter that moves its own account to real code loses signed voting; it can still vote directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9780b4a60230fad4de544cf54ef70a4012b9cbc3'
  name: Dao
  code: verified
  code_url: https://etherscan.io/address/0x8d874cc45577579b4cb0e70cde0d4099f0f39efc#code
  proxy_of: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x27b4a5c36e1524e66f446ad97fa68292e03371a6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell voters whose accounts move to real code to vote with castVote or castVoteJudgement instead of signatures.
evidence_level: source
checks:
- id: sig-recover
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  line: 184
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the voter from an ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: sig-vote
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  line: 189
  has: _vote(signatory, proposalId, voteFor);
  says: the recovered address is counted as the voter
  for:
  - evidence-1
  - justification
  - what
- id: sig-judgement
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  line: 430
  has: _voteJudgment(signatory, _proposalId, favourJudment);
  says: castVoteJudgementBySig counts the recovered address as the judgement voter
  for:
  - what
- id: direct-vote
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  line: 160
  has: _vote(msg.sender, proposalId, voteFor);
  says: castVote runs the same vote for the caller without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-judgement
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  line: 401
  has: _voteJudgment(msg.sender, _proposalId, favourJudment);
  says: castVoteJudgement runs the same judgement vote for the caller without a signature
  for:
  - action
  - what
- id: past-votes
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  line: 637
  has: uint256 votes = barac.getPastVotes(voter, proposal.startTimestamp);
  says: a vote weighs the voter's token votes at the proposal's start
  for:
  - what
- id: valid-id
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  line: 34
  has: _proposalId > 0 && _proposalId <= proposalCount
  says: a vote needs an existing proposal id
  for:
  - what
- id: active-only
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  line: 627
  has: getProposalState(_proposalId) == ProposalState.Active,
  says: a proposal vote counts only while the proposal is Active
  for:
  - what
- id: judgement-window
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  lines:
  - 673
  - 677
  has: _judgement.endTimestamp > block.timestamp
  says: a judgement vote counts only for a raised judgement inside its window
  for:
  - notes
- id: impl
  storage: '0x9780b4a60230fad4de544cf54ef70a4012b9cbc3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  says: the proxy's EIP-1967 implementation slot names the Dao implementation
  for:
  - evidence-2
  - what
- id: count
  call: '0x9780b4a60230fad4de544cf54ef70a4012b9cbc3'
  fn: proposalCount()(uint256)
  args: []
  is: '4'
  says: four proposals exist through the proxy
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  has: 1626ba7e
  absent: true
  says: the Dao code never asks ERC-1271
  for:
  - what
- id: no-1271-shifted
  bytecode: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector in its shifted form
  for:
  - what
- id: state-1
  call: '0x9780b4a60230fad4de544cf54ef70a4012b9cbc3'
  fn: getProposalState(uint256)(uint8)
  args:
  - '1'
  is: '0'
  says: proposal 1 is cancelled (0 Canceled, 2 Active, 3 Executed, 4 Expired)
  for:
  - evidence-2
  - what
- id: state-2
  call: '0x9780b4a60230fad4de544cf54ef70a4012b9cbc3'
  fn: getProposalState(uint256)(uint8)
  args:
  - '2'
  is: '0'
  says: proposal 2 is cancelled (0 Canceled, 2 Active, 3 Executed, 4 Expired)
  for:
  - evidence-2
  - what
- id: state-3
  call: '0x9780b4a60230fad4de544cf54ef70a4012b9cbc3'
  fn: getProposalState(uint256)(uint8)
  args:
  - '3'
  is: '4'
  says: proposal 3 is expired, not executed (0 Canceled, 2 Active, 3 Executed, 4 Expired)
  for:
  - evidence-2
  - what
- id: state-4
  call: '0x9780b4a60230fad4de544cf54ef70a4012b9cbc3'
  fn: getProposalState(uint256)(uint8)
  args:
  - '4'
  is: '0'
  says: proposal 4 is cancelled (0 Canceled, 2 Active, 3 Executed, 4 Expired)
  for:
  - evidence-2
  - what
- id: judge-needs-exec
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  lines:
  - 308
  - 311
  has: _suspectedProposal.executed,
  says: a judgement can be raised only on an executed proposal
  for:
  - what
- id: new-proposal
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  lines:
  - 141
  - 142
  has: proposalCount++;
  says: createProposal adds a new proposal id that can be voted on
  for:
  - what
- id: p3
  call: '0x9780b4a60230fad4de544cf54ef70a4012b9cbc3'
  data: '0x013cf08b0000000000000000000000000000000000000000000000000000000000000003'
  is: '0x00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000013000000000000000000000000a8534d4b717f03edf99ed13ccd81f794a925c7a10000000000000000000000000000000000000000000000003782dace9d9000000000000000000000000000000000000000000000000000000000000000015180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000065281e3300000000000000000000000000000000000000000000000000000000652d64330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000000f5368657a6d752050726f706f73616c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a2492062656c696576652069662077652063616e2063617463682074686520726967687420646970206f6e20245348455a4d5520746865697220636f6d6d756e6974792069732073686f77696e6720676f6f64206d6f6d656e74756d207768656e206d61726b657420636f6e646974696f6e7320617265206265747465722077652063616e20656173696c7920676574206120322d3378206f7574206f662069742e20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001668747470733a2f2f742e6d652f7368657a6d7565746800000000000000000000000000000000000000000000000000000000000000000000000000000000003f68747470733a2f2f7368657a6d752e676974626f6f6b2e696f2f7368657a6d752f696e74726f64756374696f6e2f77656c636f6d652d746f2d7368657a6d7500'
  says: 'proposals(3): deity 19, 0 votes for and 0 against, expectedsettlementTime 0, not executed, not cancelled'
  for:
  - evidence-2
  - what
- id: wait-19
  call: '0x9780b4a60230fad4de544cf54ef70a4012b9cbc3'
  fn: getDeityWaitingTime(uint256)(uint256)
  args:
  - '19'
  is: '0'
  says: deity 19's waiting time is 0, not in the future
  for:
  - what
- id: exec-any
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  has: require(!_proposal.cancelled,
  says: executeProposal needs only an ended, unexecuted, uncancelled proposal; anyone may call it
  lines:
  - 213
  - 215
  for:
  - what
- id: exec-branch
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  has: if (_proposal.votesFor > _proposal.votesAgainst) {
  says: a proposal passes only with more votes for than against
  line: 217
  for:
  - what
- id: exec-fail
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  has: proposalActive[_proposal.deityId] = 0;
  says: a failed proposal clears the deity's active proposal and is settled
  lines:
  - 233
  - 235
  for:
  - what
- id: judge-wait
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  has: waitingTime[proposerdeityId] > block.timestamp,
  says: with no active proposal, a judgement needs the deity's waiting time in the future
  lines:
  - 332
  - 335
  for:
  - what
- id: wait-set
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  has: waitingTime[deityId] = block.timestamp + unlockTime;
  says: refund's last payment sets a future waiting time
  line: 271
  for:
  - what
- id: refund-exec
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  has: 'require(proposal.executed, "refund:: proposal not executed yet");'
  says: refund needs an executed proposal
  line: 245
  for:
  - what
- id: refund-unsettled
  source: '0x8d874cc45577579b4cb0e70cde0d4099f0f39efc'
  file: contracts/Dao.sol
  has: 'require(!refunddetails.settled, "refund:: proposal already settled");'
  says: refund needs an unsettled proposal
  line: 256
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
- who: r-9780b4a6-b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the Dao proxy''s castVoteBySig and castVoteJudgementBySig
    count the ECDSA-recovered voter, beside the direct castVote and castVoteJudgement; no ERC-1271 path. Dormant:
    proposals 1, 2 and 4 are cancelled and proposal 3 expired with no votes, so executing it opens no judgement
    vote; voting needs a new proposal. The first refuter asked about proposal 3; with the corrected state the refuter
    agreed and the card check accepted.'
- who: "reader-137"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig/castVoteJudgementBySig recover the voter (Dao.sol:184,425) beside castVote/castVoteJudgement (160,401); no 1271; proposal states and p3 read on node match"
  claims: "24ba52fb28bb5144c98c3a069e593302c19b51c74c2d458626e9859c7714a2cd"
related: []
---

## What happens

This DAO counts token-weighted votes on proposals and judgements, sent directly or ECDSA-signed. A voter whose account takes real code loses signed votes but can vote directly; EIP-7702 delegation still works. No vote is open; executing expired proposal 3 opens none, so voting needs a new proposal.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x8d874cc45577579b4cb0e70cde0d4099f0f39efc#code) counts the votes of the address ecrecover returns; castVote counts the caller's votes the same way.
- The [proxy](https://etherscan.io/address/0x9780b4a60230fad4de544cf54ef70a4012b9cbc3#code) runs this code; three of its four proposals are cancelled and one expired with no votes; none is executed.

## Reviewer notes

### Mechanism

The proxy delegates to the Dao implementation. castVoteBySig (Dao.sol 163-190) builds an EIP-712 digest of (proposalId, voteFor), recovers the signer with ecrecover (line 184), requires a non-zero address and calls _vote(signatory). castVoteJudgementBySig (404-431) does the same for judgements (line 425, _voteJudgment line 430). castVote (160) and castVoteJudgement (401) call the same internal functions with msg.sender. _vote requires a valid id (line 34) and an Active proposal (627), stops a second vote per voter, and adds barac.getPastVotes(voter, startTimestamp) (637). _voteJudgment requires isSuspected and the judgement window (673-678). No ERC-1271 path. Under EIP-8151 a voter with real code recovers nothing and the signed call reverts at line 185; its direct call still counts. State: proposals 1, 2 and 4 are cancelled, so never executable (line 215) nor judgeable (308-311). Proposal 3 (deity 19) is expired with 0 votes for and against; anyone may execute it (213-215), which takes the failed branch (217, 233-235: active proposal cleared, settled). raiseJudgment on it then needs waitingTime[19] > now (332-335); it is 0, and only refund's last payment raises it (271), which needs an executed, unsettled proposal of that deity (245, 256), i.e. a new passed proposal.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-17/PQ-16: the recovered address is the voter itself, not a stored key, and the same vote stays open by castVote and castVoteJudgement (lines 160, 401).
- Ruled out: ERC-1271: no isValidSignature in the implementation source; bytecode has neither 0x1626ba7e nor its shifted form.
- Ruled out: Not in use: the proxy's EIP-1967 slot names the implementation; the implementation's own row was removed naming this proxy.
- Ruled out: A judgement vote through expired proposal 3 without a new proposal: executing it takes the failed branch (0 votes each way) and deity 19's waiting time is 0, so raiseJudgment's waiting-time guard fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
