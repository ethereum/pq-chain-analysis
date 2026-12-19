---
id: hopgovernor-ed8bdb58-signed-shortcut-lost
format: 2
title: Hop voters with real code lose the signed vote, keep castVote
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: the direct vote stays open to every voter.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed8bdb5895b8b7f9fdb3c087628fd8410e853d48'
  name: HOPGovernor
  code: verified
  code_url: https://etherscan.io/address/0xed8bdb5895b8b7f9fdb3c087628fd8410e853d48#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have voters who move their accounts to real code vote by calling castVote directly.
evidence_level: source
checks:
- id: bysig
  source: '0xed8bdb5895b8b7f9fdb3c087628fd8410e853d48'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  has: address voter = ECDSA.recover(
  says: the signed vote recovers the voter with ECDSA
  lines:
  - 332
  - 338
  for:
  - evidence-1
  - what
- id: direct
  source: '0xed8bdb5895b8b7f9fdb3c087628fd8410e853d48'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  has: address voter = _msgSender();
  says: castVote counts the caller's vote
  lines:
  - 305
  - 307
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ed8bdb58, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Hop voters with real code lose the signed vote, keep castVote. Hop''s governor counts a vote from
    the voter''s own call (castVote) or from the voter''s ECDSA signature relayed by anyone (castVoteBySig). A voter
    whose account takes real code loses the signed vote and keeps the direct one; an EIP-7702 delegation keeps both.
    Have voters who move their accounts to real code vote by calling castVote directly. INFORMATIONAL PQ-19 (confirmed),
    kept from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

Hop's governor counts a vote from the voter's own call (castVote) or from the voter's ECDSA signature relayed by anyone (castVoteBySig). A voter whose account takes real code loses the signed vote and keeps the direct one; an EIP-7702 delegation keeps both.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xed8bdb5895b8b7f9fdb3c087628fd8410e853d48#code) takes the voter from ECDSA.recover; castVote takes msg.sender.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol lines 325-339) recovers the voter from an EIP-712 ballot with ECDSA.recover and counts its vote; castVote (lines 305-308) counts msg.sender's vote. HOPGovernor overrides neither.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig uses ECDSA.recover only (line 332).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
