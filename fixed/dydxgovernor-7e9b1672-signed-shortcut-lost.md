---
id: dydxgovernor-7e9b1672-signed-shortcut-lost
format: 2
title: dYdX voters with real code lose the signed vote, keep submitVote
status: candidate
severity: INFORMATIONAL
justification: 'Nothing locks: the direct vote stays open to every voter.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e9b1672616ff6d6629ef2879419aae79a9018d2'
  name: DydxGovernor
  code: verified
  code_url: https://etherscan.io/address/0x7e9b1672616ff6d6629ef2879419aae79a9018d2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have voters who move their accounts to real code vote by calling submitVote directly.
evidence_level: source
checks:
- id: bysig
  source: '0x7e9b1672616ff6d6629ef2879419aae79a9018d2'
  file: contracts/governance/DydxGovernor.sol
  has: return _submitVote(signer, proposalId, support);
  says: the signed vote counts for the recovered signer
  lines:
  - 299
  - 301
  for:
  - evidence-1
  - what
- id: direct
  source: '0x7e9b1672616ff6d6629ef2879419aae79a9018d2'
  file: contracts/governance/DydxGovernor.sol
  has: return _submitVote(msg.sender, proposalId, support);
  says: submitVote counts the caller's vote
  lines:
  - 266
  - 267
  for:
  - action
  - evidence-1
  - justification
  - what
- id: count
  call: '0x7e9b1672616ff6d6629ef2879419aae79a9018d2'
  fn: getProposalsCount()(uint256)
  is: 17
  says: 17 proposals
  for:
  - what
- id: last
  call: '0x7e9b1672616ff6d6629ef2879419aae79a9018d2'
  fn: getProposalState(uint256)(uint8)
  is: 7
  says: proposal 16, the latest, is in state 7
  args:
  - 16
  for:
  - what
- id: enum
  source: '0x7e9b1672616ff6d6629ef2879419aae79a9018d2'
  file: contracts/interfaces/IDydxGovernor.sol
  has: Executed
  says: state 7 is Executed
  lines:
  - 9
  - 17
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7e9b1672, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: dYdX voters with real code lose the signed vote, keep submitVote. dYdX''s governor counts a vote
    from the voter''s own call or from its ECDSA signature relayed by anyone; its latest of 17 proposals is executed,
    none open. A voter whose account takes real code loses the signed vote and keeps the direct one; an EIP-7702
    delegation keeps both. Have voters who move their accounts to real code vote by calling submitVote directly.
    INFORMATIONAL PQ-19 (candidate), kept from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

dYdX's governor counts a vote from the voter's own call or from its ECDSA signature relayed by anyone; its latest of 17 proposals is executed, none open. A voter whose account takes real code loses the signed vote and keeps the direct one; an EIP-7702 delegation keeps both.

## Evidence

- [submitVoteBySignature](https://etherscan.io/address/0x7e9b1672616ff6d6629ef2879419aae79a9018d2#code) takes the voter from ecrecover; submitVote takes msg.sender.

## Reviewer notes

### Mechanism

submitVoteBySignature (DydxGovernor.sol lines 278-302) recovers the voter from an EIP-712 vote with ecrecover and submits its vote; submitVote (lines 266-268) submits msg.sender's vote.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: submitVoteBySignature uses ecrecover only (line 299).

### Questions

- When was the last VoteEmitted log (topic 0x0c611e7b6ae0de26f4772260e1bbdb5f58cbb7c275fe2de14671968d29add8d6) from 0x7e9b1672616ff6d6629ef2879419aae79a9018d2 before block 26,438,999, and how many of those votes came through submitVoteBySignature?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
