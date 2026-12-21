---
id: lyragovernancev2-426661ca-signed-shortcut-lost
format: 2
title: Signed votes stop for voters whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A signed vote is recovered with ecrecover; the voter's direct submitVote call is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x426661ca294202f4e34b8b94da3c1b83e019487e'
  name: LyraGovernanceV2
  code: verified
  code_url: https://etherscan.io/address/0x426661ca294202f4e34b8b94da3c1b83e019487e#code
  copies: 3
  family: ab4cf14c46cc031b3fdb0160086b90b4
  upgradeable: 'no'
  admin: '0xc52b2f3da8f3c19d1de76a3ee62446b618c75dae'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x426661ca294202f4e34b8b94da3c1b83e019487e'
  file: contracts/LyraGovernanceV2.sol
  line: 7
  has: contract LyraGovernanceV2 is AaveGovernanceV2 {
  says: the contract's declared name
  for:
  - name
- id: sig-header
  source: '0x426661ca294202f4e34b8b94da3c1b83e019487e'
  file: '@aave/governance-v2/contracts/governance/AaveGovernanceV2.sol'
  line: 249
  has: function submitVoteBySignature(
  says: header of the signed function
  for:
  - justification
  - what
- id: sig-body
  source: '0x426661ca294202f4e34b8b94da3c1b83e019487e'
  file: '@aave/governance-v2/contracts/governance/AaveGovernanceV2.sol'
  lines:
  - 249
  - 266
  has: address signer = ecrecover(digest, v, r, s);
  says: the signed function recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sig-act
  source: '0x426661ca294202f4e34b8b94da3c1b83e019487e'
  file: '@aave/governance-v2/contracts/governance/AaveGovernanceV2.sol'
  line: 265
  has: return _submitVote(signer, proposalId, support);
  says: the recovered address is the voter
  for:
  - evidence-1
  - what
- id: direct-header
  source: '0x426661ca294202f4e34b8b94da3c1b83e019487e'
  file: '@aave/governance-v2/contracts/governance/AaveGovernanceV2.sol'
  line: 237
  has: function submitVote(uint256 proposalId, bool support) external override {
  says: header of the direct function
  for:
  - justification
  - what
- id: direct-act
  source: '0x426661ca294202f4e34b8b94da3c1b83e019487e'
  file: '@aave/governance-v2/contracts/governance/AaveGovernanceV2.sol'
  line: 238
  has: return _submitVote(msg.sender, proposalId, support);
  says: the direct call records the caller's vote
  for:
  - justification
  - what
- id: vote-guard
  source: '0x426661ca294202f4e34b8b94da3c1b83e019487e'
  file: '@aave/governance-v2/contracts/governance/AaveGovernanceV2.sol'
  line: 456
  has: require(getProposalState(proposalId) == ProposalState.Active, 'VOTING_CLOSED');
  says: a vote needs the proposal state Active
  for:
  - notes
- id: vote-once
  source: '0x426661ca294202f4e34b8b94da3c1b83e019487e'
  file: '@aave/governance-v2/contracts/governance/AaveGovernanceV2.sol'
  line: 460
  has: require(vote.votingPower == 0, 'VOTE_ALREADY_SUBMITTED');
  says: a voter with recorded power cannot vote again
  for:
  - notes
- id: count-fn
  source: '0x426661ca294202f4e34b8b94da3c1b83e019487e'
  file: '@aave/governance-v2/contracts/governance/AaveGovernanceV2.sol'
  line: 351
  has: function getProposalsCount()
  says: header of getProposalsCount
  for:
  - what
- id: state-fn
  source: '0x426661ca294202f4e34b8b94da3c1b83e019487e'
  file: '@aave/governance-v2/contracts/governance/AaveGovernanceV2.sol'
  line: 411
  has: function getProposalState(uint256 proposalId)
  says: header of getProposalState
  for:
  - what
- id: no-1271
  selector: '0x426661ca294202f4e34b8b94da3c1b83e019487e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: count
  call: '0x426661ca294202f4e34b8b94da3c1b83e019487e'
  fn: getProposalsCount()(uint256)
  is: '0'
  says: the proposals count reads 0
  for:
  - what
- id: state-1
  call: '0x426661ca294202f4e34b8b94da3c1b83e019487e'
  fn: getProposalState(uint256)(uint8)
  args:
  - '1'
  reverts_with: INVALID_PROPOSAL_ID
  says: proposal 1 reverts as invalid
  for:
  - what
- id: sig-line
  source: '0x426661ca294202f4e34b8b94da3c1b83e019487e'
  file: '@aave/governance-v2/contracts/governance/AaveGovernanceV2.sol'
  line: 263
  has: address signer = ecrecover(
  says: line 263 recovers the signer with ecrecover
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
- who: r-0x426661ca, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A signed vote is recovered with ecrecover; the voter''s direct submitVote
    call is declared. (candidate); the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks back both halves: submitVoteBySignature ecrecover (AaveGovernanceV2.sol:263,265) and direct submitVote (237-238); no isValidSignature selector; count 0 read, create left as a question."
  claims: "c3adc4939141bbf3028ec3b3da8f60f6a21d7ae9ace2ed3bf2a8d240e215f6f1"
related: []
---

## What happens

submitVote records the caller's vote; submitVoteBySignature records the recovered voter's. The signed vote recovers the voter with ecrecover (line 263); the direct submitVote call is declared (line 237). getProposalsCount reads 0 and getProposalState(1) reverts with INVALID_PROPOSAL_ID.

## Evidence

- [submitVoteBySignature](https://etherscan.io/address/0x426661ca294202f4e34b8b94da3c1b83e019487e#code) recovers the voter with ecrecover and passes it to _submitVote.

## Reviewer notes

### Mechanism

sig-body recovers the voter with ecrecover and sig-act records that voter's vote; direct-act records msg.sender's vote. no-1271 shows the selector 1626ba7e is absent from the runtime code. _submitVote requires state Active (vote-guard) and no earlier vote (vote-once); count and state-1 show what reads at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 call: no-1271 shows the selector absent from the runtime code.

### Questions

- Whether a proposal can be created, so that a vote can be recorded, is not read here (create is not read).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
