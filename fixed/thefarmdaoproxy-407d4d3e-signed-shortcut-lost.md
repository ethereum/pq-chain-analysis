---
id: thefarmdaoproxy-407d4d3e-signed-shortcut-lost
format: 2
title: Signed votes stop for voters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed vote recovers the voter with ecrecover; the same voter's castVote call is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x407d4d3efcb7ed2a3890027ebb881e2f90659124'
  name: TheFarmDAOProxy
  code: verified
  code_url: https://etherscan.io/address/0x407d4d3efcb7ed2a3890027ebb881e2f90659124#code
  copies: 3
  family: 035d6a0867f247a18503d8bcf186ba44
  admin: '0x513f7e28e7004f7ad9afbb7e42994c8633022c2e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: fwd
  source: '0x407d4d3efcb7ed2a3890027ebb881e2f90659124'
  file: contracts/governance/TheFarmDAOProxy.sol
  line: 114
  has: (bool success, ) = implementation.delegatecall(msg.data);
  says: the proxy delegatecalls its implementation with the call data
  for:
  - what
- id: impl-slot
  storage: '0x407d4d3efcb7ed2a3890027ebb881e2f90659124'
  slot: '0x2'
  is: '0x000000000000000000000000f7309e51c73398016027186655ac2c8cbd3ce64c'
  says: slot 2 of the proxy holds the implementation address
  for:
  - what
- id: sig-header
  source: '0xf7309e51c73398016027186655ac2c8cbd3ce64c'
  file: contracts/governance/TheFarmDAOLogicV1.sol
  line: 474
  has: function castVoteBySig(
  says: header of the signed vote function
  for:
  - evidence-1
  - what
- id: sig-body
  source: '0xf7309e51c73398016027186655ac2c8cbd3ce64c'
  file: contracts/governance/TheFarmDAOLogicV1.sol
  lines:
  - 474
  - 489
  has: address signatory = ecrecover(digest, v, r, s);
  says: the whole signed vote function recovers the signatory with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sig-act
  source: '0xf7309e51c73398016027186655ac2c8cbd3ce64c'
  file: contracts/governance/TheFarmDAOLogicV1.sol
  line: 488
  has: castVoteInternal(signatory, proposalId, support)
  says: the recovered signatory's vote is cast
  for:
  - evidence-1
  - what
- id: vote-header
  source: '0xf7309e51c73398016027186655ac2c8cbd3ce64c'
  file: contracts/governance/TheFarmDAOLogicV1.sol
  line: 452
  has: function castVote(uint256 proposalId, uint8 support) external {
  says: header of the direct vote function
  for:
  - evidence-2
  - justification
  - what
- id: vote-act
  source: '0xf7309e51c73398016027186655ac2c8cbd3ce64c'
  file: contracts/governance/TheFarmDAOLogicV1.sol
  line: 453
  has: castVoteInternal(msg.sender, proposalId, support)
  says: the sender's vote is cast
  for:
  - evidence-2
  - justification
  - what
- id: vote-internal
  source: '0xf7309e51c73398016027186655ac2c8cbd3ce64c'
  file: contracts/governance/TheFarmDAOLogicV1.sol
  line: 503
  has: 'require(state(proposalId) == ProposalState.Active, ''TheFarmDAO::castVoteInternal: voting is closed'');'
  says: the internal vote function requires the proposal state to be Active
  for:
  - notes
- id: count
  call: '0x407d4d3efcb7ed2a3890027ebb881e2f90659124'
  fn: proposalCount()(uint256)
  is: '0'
  says: proposalCount reads 0 at the block
  for:
  - what
- id: state-1
  call: '0x407d4d3efcb7ed2a3890027ebb881e2f90659124'
  fn: state(uint256)(uint8)
  args:
  - '1'
  reverts_with: 'TheFarmDAO::state: invalid proposal id'
  says: state(1) reverts with invalid proposal id at the block
  for:
  - notes
- id: no-1271
  selector: '0xf7309e51c73398016027186655ac2c8cbd3ce64c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's runtime has no isValidSignature selector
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
- who: r-0x407d4d3e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed vote recovers the voter with ecrecover; the same voter''s castVote
    call is declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig (TheFarmDAOLogicV1.sol:474-489) recovers the voter with ecrecover and casts it; castVote (452-453) casts msg.sender's; state read: proposalCount 0, Active guard at 503."
  claims: "4468fbbea21ce8d277af467b578bce16e43f3002ea5a2163b566f283463a9ea5"
related: []
---

## What happens

The proxy forwards calls to its implementation, whose castVoteBySig recovers the voter with ecrecover and casts that voter's vote. castVote casts the sender's vote. proposalCount reads 0.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xf7309e51c73398016027186655ac2c8cbd3ce64c#code) recovers the signer with ecrecover and casts that signer's vote.
- [castVote](https://etherscan.io/address/0xf7309e51c73398016027186655ac2c8cbd3ce64c#code) casts the sender's vote through the same internal function.

## Reviewer notes

### Mechanism

sig-body (castVoteBySig, lines 474-489) recovers the signatory with ecrecover and calls the internal vote function with it (sig-act); vote-act calls the same function with msg.sender. vote-internal shows line 503 requires the proposal state to be Active. count reads proposalCount 0 and state-1 shows state(1) reverting with invalid proposal id. The proxy delegatecalls the implementation named in slot 2 (impl-slot, fwd).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 call for voters with code: the implementation's runtime has no 1626ba7e selector (no-1271) and sig-body has no such call in lines 474-489.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
