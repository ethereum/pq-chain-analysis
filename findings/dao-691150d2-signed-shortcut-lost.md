---
id: dao-691150d2-signed-shortcut-lost
format: 2
title: Vote signatures stop for voters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A voter whose account takes real code is not recovered by ecrecover; castVote needs no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x691150d2776a524859124122ae76be1736cd95e4'
  name: Dao
  code: verified
  code_url: https://etherscan.io/address/0x3386f8bb9f7b707b583d729122b6c2720744011b#code
  proxy_of: '0x3386f8bb9f7b707b583d729122b6c2720744011b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x27b4a5c36e1524e66f446ad97fa68292e03371a6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x3386f8bb9f7b707b583d729122b6c2720744011b'
  file: contracts/Dao.sol
  has: contract Dao is
  says: the implementation's contract is declared Dao
  line: 6
  for:
  - notes
- id: impl
  storage: '0x691150d2776a524859124122ae76be1736cd95e4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003386f8bb9f7b707b583d729122b6c2720744011b'
  says: the proxy's EIP-1967 implementation slot holds the implementation address
  for:
  - notes
- id: s-hdr
  source: '0x3386f8bb9f7b707b583d729122b6c2720744011b'
  file: contracts/Dao.sol
  has: function castVoteBySig(
  says: header of castVoteBySig
  line: 163
  for:
  - what
- id: s-body
  source: '0x3386f8bb9f7b707b583d729122b6c2720744011b'
  file: contracts/Dao.sol
  has: ecrecover(
  says: the whole castVoteBySig body recovers the signer with ecrecover
  lines:
  - 163
  - 190
  for:
  - evidence-1
  - justification
  - what
- id: s-act
  source: '0x3386f8bb9f7b707b583d729122b6c2720744011b'
  file: contracts/Dao.sol
  has: _vote(signatory, proposalId, voteFor);
  says: castVoteBySig then casts the recovered signatory's vote
  line: 189
  for:
  - evidence-1
  - justification
  - what
- id: d-hdr
  source: '0x3386f8bb9f7b707b583d729122b6c2720744011b'
  file: contracts/Dao.sol
  has: function castVote(
  says: header of castVote
  line: 159
  for:
  - what
- id: d-act
  source: '0x3386f8bb9f7b707b583d729122b6c2720744011b'
  file: contracts/Dao.sol
  has: _vote(msg.sender, proposalId, voteFor);
  says: castVote casts the caller's vote
  line: 160
  for:
  - justification
  - what
- id: v-hdr
  source: '0x3386f8bb9f7b707b583d729122b6c2720744011b'
  file: contracts/Dao.sol
  has: function _vote(
  says: header of _vote
  line: 624
  for:
  - notes
- id: v-body
  source: '0x3386f8bb9f7b707b583d729122b6c2720744011b'
  file: contracts/Dao.sol
  has: getProposalState(_proposalId) == ProposalState.Active,
  says: the whole _vote body requires the proposal state to equal ProposalState.Active
  lines:
  - 624
  - 650
  for:
  - what
- id: j-hdr
  source: '0x3386f8bb9f7b707b583d729122b6c2720744011b'
  file: contracts/Dao.sol
  has: function castVoteJudgementBySig(
  says: header of castVoteJudgementBySig
  line: 404
  for:
  - notes
- id: j-body
  source: '0x3386f8bb9f7b707b583d729122b6c2720744011b'
  file: contracts/Dao.sol
  has: ecrecover(
  says: the whole castVoteJudgementBySig body recovers the signer with ecrecover
  lines:
  - 404
  - 431
  for:
  - notes
- id: j-act
  source: '0x3386f8bb9f7b707b583d729122b6c2720744011b'
  file: contracts/Dao.sol
  has: _voteJudgment(signatory, _proposalId, favourJudment);
  says: castVoteJudgementBySig then votes for the recovered signatory
  line: 430
  for:
  - notes
- id: jd-hdr
  source: '0x3386f8bb9f7b707b583d729122b6c2720744011b'
  file: contracts/Dao.sol
  has: function castVoteJudgement(
  says: header of castVoteJudgement
  line: 397
  for:
  - notes
- id: jd-act
  source: '0x3386f8bb9f7b707b583d729122b6c2720744011b'
  file: contracts/Dao.sol
  has: _voteJudgment(msg.sender, _proposalId, favourJudment);
  says: castVoteJudgement votes for the caller
  line: 401
  for:
  - notes
- id: jv-body
  source: '0x3386f8bb9f7b707b583d729122b6c2720744011b'
  file: contracts/Dao.sol
  has: require(_judgement.isSuspected,
  says: the whole _voteJudgment body requires isSuspected
  lines:
  - 652
  - 694
  for:
  - what
- id: no1271
  bytecode: '0x3386f8bb9f7b707b583d729122b6c2720744011b'
  has: 1626ba7e
  absent: true
  says: selector 1626ba7e is absent from the implementation's runtime code
  for:
  - justification
  - what
- id: count
  call: '0x691150d2776a524859124122ae76be1736cd95e4'
  fn: proposalCount()(uint256)
  is: '6'
  says: proposalCount reads 6
  for:
  - what
- id: st1
  call: '0x691150d2776a524859124122ae76be1736cd95e4'
  fn: getProposalState(uint256)(uint8)
  args:
  - '1'
  is: '4'
  says: getProposalState(1) reads 4
  for:
  - what
- id: st2
  call: '0x691150d2776a524859124122ae76be1736cd95e4'
  fn: getProposalState(uint256)(uint8)
  args:
  - '2'
  is: '4'
  says: getProposalState(2) reads 4
  for:
  - what
- id: st3
  call: '0x691150d2776a524859124122ae76be1736cd95e4'
  fn: getProposalState(uint256)(uint8)
  args:
  - '3'
  is: '0'
  says: getProposalState(3) reads 0
  for:
  - what
- id: st4
  call: '0x691150d2776a524859124122ae76be1736cd95e4'
  fn: getProposalState(uint256)(uint8)
  args:
  - '4'
  is: '3'
  says: getProposalState(4) reads 3
  for:
  - what
- id: st5
  call: '0x691150d2776a524859124122ae76be1736cd95e4'
  fn: getProposalState(uint256)(uint8)
  args:
  - '5'
  is: '3'
  says: getProposalState(5) reads 3
  for:
  - what
- id: st6
  call: '0x691150d2776a524859124122ae76be1736cd95e4'
  fn: getProposalState(uint256)(uint8)
  args:
  - '6'
  is: '4'
  says: getProposalState(6) reads 4
  for:
  - what
- id: jr1
  call: '0x691150d2776a524859124122ae76be1736cd95e4'
  fn: isJudgementRaised(uint256)(bool)
  args:
  - '1'
  is: 'false'
  says: isJudgementRaised(1) reads false
  for:
  - what
- id: jr2
  call: '0x691150d2776a524859124122ae76be1736cd95e4'
  fn: isJudgementRaised(uint256)(bool)
  args:
  - '2'
  is: 'false'
  says: isJudgementRaised(2) reads false
  for:
  - what
- id: jr3
  call: '0x691150d2776a524859124122ae76be1736cd95e4'
  fn: isJudgementRaised(uint256)(bool)
  args:
  - '3'
  is: 'false'
  says: isJudgementRaised(3) reads false
  for:
  - what
- id: jr4
  call: '0x691150d2776a524859124122ae76be1736cd95e4'
  fn: isJudgementRaised(uint256)(bool)
  args:
  - '4'
  is: 'false'
  says: isJudgementRaised(4) reads false
  for:
  - what
- id: jr5
  call: '0x691150d2776a524859124122ae76be1736cd95e4'
  fn: isJudgementRaised(uint256)(bool)
  args:
  - '5'
  is: 'false'
  says: isJudgementRaised(5) reads false
  for:
  - what
- id: jr6
  call: '0x691150d2776a524859124122ae76be1736cd95e4'
  fn: isJudgementRaised(uint256)(bool)
  args:
  - '6'
  is: 'false'
  says: isJudgementRaised(6) reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x691150d2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A voter whose account takes real code is not recovered by ecrecover; castVote
    needs no signature.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed. castVoteBySig: header s-hdr, whole-body ecrecover s-body (lines 163-190), act s-act (_vote(signatory...)); direct twin castVote: d-hdr and d-act (_vote(msg.sender...)); no ERC-1271 via no1271 (bytecode absent). Proposal count, getProposalState and isJudgementRaised numbers are each their own call check and are stated as plain reads, with the _vote Active guard (v-body) and _voteJudgment isSuspected guard (jv-body) as source checks; the card claims no meaning for the state numbers, and per the lane's rules avoids the words live/dormant/closed. The second signed function castVoteJudgementBySig and its twin castVoteJudgement are named with checks (j-hdr, j-body, j-act, jd-hdr, jd-act). Empty whose with usd 0 is correct."
  claims: "89028a050aadc1d7f9fe382dd419679a54b1d9634abcec67e574d2fc9af7c4f5"
related: []
---

## What happens

castVoteBySig recovers the signer with ecrecover and casts that account's vote; castVote casts the caller's vote. proposalCount reads 6; getProposalState reads 4, 4, 0, 3, 3 and 4 for proposals 1 to 6. isJudgementRaised reads false for proposals 1 to 6.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x3386f8bb9f7b707b583d729122b6c2720744011b#code) recovers the signer with ecrecover and passes it to _vote.

## Reviewer notes

### Mechanism

s-hdr, s-body and s-act show castVoteBySig: ecrecover, then _vote for the recovered signatory; d-hdr and d-act show castVote reaching _vote for the caller. v-body shows _vote requires the Active state; count and st1 to st6 read the proposals. j-hdr, j-body, j-act show castVoteJudgementBySig and jd-hdr, jd-act its twin; jv-body shows _voteJudgment requires isSuspected; jr1 to jr6 read it. impl shows the proxy's implementation slot.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no1271 reads selector 1626ba7e absent from the implementation's runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
