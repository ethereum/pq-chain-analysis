---
id: governoralpha-4ff4d597-signed-shortcut-lost
format: 2
title: Vote signatures stop for voters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: castVoteBySig votes for an ecrecover result (1308); a voter can call castVote instead (1301).
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3'
  name: GovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3#code
  copies: 2
  family: 6b361d7183ebd77d0e57c68a77068a2f
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Vote with castVote before the voter's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3'
  file: GovernorAlpha.sol
  has: contract GovernorAlpha {
  says: the contract is declared GovernorAlpha
  line: 1052
  for:
  - name
- id: sig-hdr
  source: '0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3'
  file: GovernorAlpha.sol
  has: function castVoteBySig(
  says: header of castVoteBySig
  line: 1304
  for:
  - justification
  - what
- id: sig-body
  source: '0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3'
  file: GovernorAlpha.sol
  has: ecrecover(digest, v, r, s)
  says: the whole castVoteBySig body recovers with ecrecover
  lines:
  - 1304
  - 1311
  for:
  - evidence-1
  - justification
  - what
- id: sig-vote
  source: '0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3'
  file: GovernorAlpha.sol
  has: return _castVote(signatory, proposalId, support);
  says: castVoteBySig passes the recovered signatory to _castVote as the voter
  line: 1310
  for:
  - evidence-1
  - justification
  - what
- id: cast-hdr
  source: '0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3'
  file: GovernorAlpha.sol
  has: function _castVote(address voter, uint proposalId, bool support) internal {
  says: header of _castVote
  line: 1313
  for:
  - notes
- id: cast-state
  source: '0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3'
  file: GovernorAlpha.sol
  has: require(state(proposalId) == ProposalState.Active
  says: _castVote requires the proposal state to be Active
  line: 1314
  for:
  - notes
- id: cast-voted
  source: '0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3'
  file: GovernorAlpha.sol
  has: require(receipt.hasVoted == false
  says: _castVote requires the voter's receipt not to be marked voted
  line: 1317
  for:
  - notes
- id: cast-emit
  source: '0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3'
  file: GovernorAlpha.sol
  has: emit VoteCast(voter, proposalId, support, votes);
  says: _castVote emits VoteCast for the voter
  line: 1330
  for:
  - notes
- id: cv-hdr
  source: '0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3'
  file: GovernorAlpha.sol
  has: function castVote(
  says: header of castVote
  line: 1300
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cv-act
  source: '0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3'
  file: GovernorAlpha.sol
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote passes msg.sender to _castVote as the voter
  line: 1301
  for:
  - action
  - evidence-2
  - justification
  - what
- id: state-guard
  source: '0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3'
  file: GovernorAlpha.sol
  has: '"GovernorAlpha::state: invalid proposal id"'
  says: state requires an existing proposal id
  line: 1279
  for:
  - what
- id: no1271
  bytecode: '0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3'
  has: 1626ba7e
  absent: true
  says: selector 1626ba7e is absent from the runtime code
  for:
  - what
- id: count
  call: '0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3'
  fn: proposalCount()(uint256)
  is: '0'
  says: proposalCount reads 0
  for:
  - what
- id: state1
  call: '0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3'
  fn: state(uint256)(uint8)
  args:
  - '1'
  reverts_with: 'GovernorAlpha::state: invalid proposal id'
  says: state(1) reverts with the invalid proposal id message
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
- who: r-0x4ff4d597, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: castVoteBySig votes for an ecrecover result (1308); a voter can call castVote
    instead (1301).; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers with ecrecover and votes for the signatory (GovernorAlpha.sol:1308-1310); castVote votes for msg.sender (1301); no 1626ba7e; proposalCount 0 and state(1) revert are read."
  claims: "33534186830219d1c8703a1443fe0afc597d23125f68fa22fa19aff497b5cd9f"
related: []
---

## What happens

castVoteBySig recovers its signer with ecrecover and casts that signer's vote (line 1310). Selector 1626ba7e is absent from the code. castVote casts the vote of msg.sender (1301). proposalCount reads 0, and state(1) reverts with an invalid proposal id message.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3#code) passes the ecrecover result to _castVote as the voter.
- [castVote](https://etherscan.io/address/0x4ff4d597eed7616f369afc5f89daa7eddcfd74c3#code) passes msg.sender to _castVote as the voter.

## Reviewer notes

### Mechanism

sig-hdr, sig-body and sig-vote show the signed path; cv-hdr and cv-act the direct one; cast-hdr, cast-state, cast-voted and cast-emit the guards both reach. no1271 shows the selector absent. count, state1 and state-guard show the proposal reads.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: no1271 reads selector 1626ba7e absent from the runtime code; sig-body is the whole castVoteBySig body.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
