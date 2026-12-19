---
id: governance-a7e1e180-signed-shortcut-lost
format: 2
title: Reserve Governor voters whose accounts take real code lose signed voting
status: confirmed
severity: INFORMATIONAL
justification: Signed votes use ECDSA only; a voter whose account takes real code still votes by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7e1e18082f3d7c5d58bc09123732d36befe7919'
  name: Governance
  code: verified
  code_url: https://etherscan.io/address/0xa7e1e18082f3d7c5d58bc09123732d36befe7919#code
  copies: 12
  family: 3f1d20bd712316073d320d344b512ef9
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Vote with castVote from the account itself, not by signature, before moving that account to real code.
evidence_level: source
checks:
- id: bysig
  source: '0xa7e1e18082f3d7c5d58bc09123732d36befe7919'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 453
  has: address voter = ECDSA.recover(
  says: the voter of a signed vote is whoever ECDSA recovers
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: direct
  source: '0xa7e1e18082f3d7c5d58bc09123732d36befe7919'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 414
  has: address voter = _msgSender();
  says: castVote takes the voter from the caller, with no signature
  for:
  - action
  - justification
  - what
  - whose
- id: name
  call: '0xa7e1e18082f3d7c5d58bc09123732d36befe7919'
  fn: name()(string)
  is: Reserve Governor
  says: the governor is named Reserve Governor
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a7e1e180, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Reserve Governor voters whose accounts take real code lose signed voting. A signed shortcut (permit,
    signed relay or vote) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19 INFORMATIONAL
    (a migration notice), was LOW. Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig/ReasonAndParamsBySig use ECDSA.recover only (Governor.sol 453-490), no ERC-1271; castVote* use _msgSender (414); name() returns Reserve Governor; fits PQ-19."
  claims: "2e8dfe92a91a24ccc4958a4b8c4ce8a764add675aa6c85e26bc7f83f07c7e450"
related: []
---

## What happens

Reserve Governor lets a voter cast a vote by an ECDSA signature or by a direct call. A voter whose account takes real code can no longer vote by signature; the direct call still works.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xa7e1e18082f3d7c5d58bc09123732d36befe7919#code) recovers the voter with ECDSA, with no ERC-1271 path.

## Reviewer notes

### Mechanism

castVoteBySig and castVoteWithReasonAndParamsBySig (Governor.sol, lines 446-490) take the voter from ECDSA.recover and cast that voter's vote. castVote, castVoteWithReason and castVoteWithReasonAndParams use the caller instead. Under EIP-8151 a signature from an account with real code recovers nothing; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path: the by-signature functions only call ECDSA.recover (Governor.sol 446-490).
- Ruled out: a fixed-gas recovery: the code gives the recovery no constant gas.
- Ruled out: holdings: the card makes no claim about what this governor holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
