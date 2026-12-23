---
id: governance-71c882bc-signed-shortcut-lost
format: 2
title: Voters whose accounts take real code can no longer vote here by signature
status: confirmed
severity: INFORMATIONAL
justification: Only voters who move their accounts to real code lose signed ballots; voting directly stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71c882bc3191b36bbe839e55dec2e03024943dcd'
  name: Governance
  code: verified
  code_url: https://etherscan.io/address/0x71c882bc3191b36bbe839e55dec2e03024943dcd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 90
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters whose accounts take real code to vote with castVote from the account itself, as their signed
  ballots stop counting.
evidence_level: source
checks:
- id: bysig
  source: '0x71c882bc3191b36bbe839e55dec2e03024943dcd'
  file: Governance.sol
  lines:
  - 457
  - 464
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig counts the vote of the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x71c882bc3191b36bbe839e55dec2e03024943dcd'
  file: Governance.sol
  lines:
  - 453
  - 455
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote counts the caller's own vote without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: active
  source: '0x71c882bc3191b36bbe839e55dec2e03024943dcd'
  file: Governance.sol
  line: 467
  has: require(state(proposalId) == ProposalState.Active
  says: a vote counts only while the proposal is Active
  for:
  - what
- id: propose
  source: '0x71c882bc3191b36bbe839e55dec2e03024943dcd'
  file: Governance.sol
  line: 342
  has: VOTER.getPriorVotes(msg.sender, block.number.sub(1)) > proposalThreshold()
  says: any account with prior votes above the threshold can propose
  for:
  - evidence-2
  - what
- id: voter
  call: '0x71c882bc3191b36bbe839e55dec2e03024943dcd'
  fn: VOTER()(address)
  is: '0x6803c357fb329755f906839d800617a93d61c202'
  says: the token whose votes count
  for:
  - what
- id: symbol
  call: '0x6803c357fb329755f906839d800617a93d61c202'
  fn: symbol()(string)
  is: LBD
  says: the voting token is LBD
  for:
  - what
- id: count
  call: '0x71c882bc3191b36bbe839e55dec2e03024943dcd'
  fn: proposalCount()(uint256)
  is: 1
  says: one proposal has been made
  for:
  - evidence-2
  - what
- id: state1
  call: '0x71c882bc3191b36bbe839e55dec2e03024943dcd'
  fn: state(uint256)(uint8)
  args:
  - 1
  is: 4
  says: 'proposal 1 is Succeeded, not Active: its vote is over'
  for:
  - evidence-2
  - what
- id: threshold
  call: '0x71c882bc3191b36bbe839e55dec2e03024943dcd'
  fn: proposalThreshold()(uint256)
  is: 10615591464160374374
  says: proposing needs more than 10.6 LBD of votes
  for:
  - evidence-2
  - what
- id: pvotes
  call: '0x6803c357fb329755f906839d800617a93d61c202'
  fn: getPriorVotes(address,uint256)(uint256)
  args:
  - '0x829367601dd3546c73e7c8e418535f61e5d4670c'
  - 26438998
  is: 46098392138561064457
  says: the proposer of proposal 1 holds 46.1 LBD of votes
  for:
  - evidence-2
  - what
- id: pnonce
  nonce: '0x829367601dd3546c73e7c8e418535f61e5d4670c'
  is: 182
  says: that proposer is a live account that has sent transactions
  for:
  - notes
- id: pcode
  code: '0x829367601dd3546c73e7c8e418535f61e5d4670c'
  is: empty
  says: that proposer has no code
  for:
  - notes
- id: govof
  call: '0x375da3e307ef2e1a9d9e1516f80738ca52cb7b85'
  fn: governance()(address)
  is: '0x71c882bc3191b36bbe839e55dec2e03024943dcd'
  says: Liquidity Income names this contract as its governance
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-71c882bc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Governance (verified): castVoteBySig uses plain ecrecover; castVote still works directly. Dormant:
    the only proposal ended in 2021; any holder above 1% (10.6 LBD) can propose, and the last proposer, a live account,
    holds 46.1 LBD. PQ-19, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Governance (verified): castVoteBySig uses plain ecrecover; castVote still works directly. Dormant: the only proposal ended in 2021; any holder above 1% (10.6 LBD) can propose, and the last proposer..."
  claims: "d83411ed3606f9fbde8550aaae2ee09e21da13e996ad5e7d884d1dc827a64fb0"
related: []
---

## What happens

LBD token voters vote on proposals here directly or by a ballot signed with ECDSA. A voter whose account takes real code loses the signed ballot and can still vote directly; an EIP-7702 delegation keeps working. No vote is open now; a holder above the proposal threshold can open one.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x71c882bc3191b36bbe839e55dec2e03024943dcd#code) counts the vote of the address ecrecover returns; castVote counts the caller's vote.
- [Proposal 1](https://etherscan.io/address/0x71c882bc3191b36bbe839e55dec2e03024943dcd#readContract), the only one, is past its vote; its proposer still holds more votes than proposing needs.

## Reviewer notes

### Mechanism

castVoteBySig (lines 457-464) builds an EIP-712 Ballot digest, recovers the signatory with ecrecover, rejects only address(0), and calls _castVote for the signatory. castVote (lines 453-455) calls _castVote for msg.sender. _castVote (lines 466-484) requires the proposal to be Active and counts the voter's prior votes from the LBD token (VOTER). Under EIP-8151 ecrecover returns nothing for an account with real code, so its signed ballot reverts at the zero-address check; castVote from the account still works. At the block proposalCount is 1 and proposal 1 is in state Succeeded (4), not Active, so no vote is open. propose (line 342) is open to any account whose prior votes exceed proposalThreshold (1% of supply, 10.6 LBD); the proposer of proposal 1, an account without code with nonce 182, holds 46.1 LBD votes. The contract is not upgradeable; its settings change only by its own proposals. Liquidity Income (0x375d...) names this contract as its governance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig has none (lines 457-464).
- Ruled out: a closed path: propose is public and needs only votes above the threshold (line 342); a live account without code holds 46.1 LBD votes against a threshold of 10.6.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin, with no gas constant in the source.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
