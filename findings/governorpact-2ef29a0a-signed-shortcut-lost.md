---
id: governorpact-2ef29a0a-signed-shortcut-lost
format: 2
title: Signed votes stop for token holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: castVoteBySig recovers the voter with ecrecover; the holder's direct castVote call casts the same
  vote.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ef29a0a5a90d3205d901af3fb8f83cd79992817'
  name: GovernorPACT
  code: verified
  code_url: https://etherscan.io/address/0x2ef29a0a5a90d3205d901af3fb8f83cd79992817#code
  copies: 2
  family: 1869819905b89cd85231b55c1aa30fb4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Vote with castVote directly instead of signing, before moving an account to real code.
evidence_level: source
checks:
- id: cname
  source: '0x2ef29a0a5a90d3205d901af3fb8f83cd79992817'
  file: app/contracts/GovernorPACT.sol
  has: contract GovernorPACT is
  says: the contract is GovernorPACT
  line: 9
  for:
  - name
- id: sigfn
  source: '0x2ef29a0a5a90d3205d901af3fb8f83cd79992817'
  file: app/contracts/vendors/contracts/AbstractGovernor.sol
  has: function castVoteBySig(
  says: the whole castVoteBySig function
  lines:
  - 350
  - 357
  for:
  - evidence-1
  - justification
- id: sigh
  source: '0x2ef29a0a5a90d3205d901af3fb8f83cd79992817'
  file: app/contracts/vendors/contracts/AbstractGovernor.sol
  has: function castVoteBySig(uint proposalId, bool support, uint8 v, bytes32 r, bytes32 s) public {
  says: castVoteBySig header
  line: 350
  for:
  - what
- id: rec
  source: '0x2ef29a0a5a90d3205d901af3fb8f83cd79992817'
  file: app/contracts/vendors/contracts/AbstractGovernor.sol
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers with ecrecover
  line: 354
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0x2ef29a0a5a90d3205d901af3fb8f83cd79992817'
  file: app/contracts/vendors/contracts/AbstractGovernor.sol
  has: return _castVote(signatory, proposalId, support);
  says: the recovered address casts the vote
  line: 356
  for:
  - evidence-1
  - justification
  - what
- id: dirh
  source: '0x2ef29a0a5a90d3205d901af3fb8f83cd79992817'
  file: app/contracts/vendors/contracts/AbstractGovernor.sol
  has: function castVote(uint proposalId, bool support) public {
  says: castVote header
  line: 346
  for:
  - action
  - evidence-2
  - what
- id: dira
  source: '0x2ef29a0a5a90d3205d901af3fb8f83cd79992817'
  file: app/contracts/vendors/contracts/AbstractGovernor.sol
  has: return _castVote(_msgSender(), proposalId, support);
  says: castVote casts the vote for the caller
  line: 347
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noerc
  bytecode: '0x2ef29a0a5a90d3205d901af3fb8f83cd79992817'
  has: 1626ba7e
  absent: true
  says: the runtime code has no 1626ba7e byte sequence
  for:
  - justification
- id: cnt
  call: '0x2ef29a0a5a90d3205d901af3fb8f83cd79992817'
  fn: _proposalCount()(uint256)
  is: 1
  says: the proposal count reads 1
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
- who: r-0x2ef29a0a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: castVoteBySig recovers the voter with ecrecover; the holder''s direct castVote
    call casts the same vote.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig (AbstractGovernor.sol:350-357) recovers with ecrecover at 354 and casts via _castVote at 356; castVote (346-347) casts for the caller; selector 1626ba7e absent."
  claims: "da13e1e496bd8da1fbdafd32f0fdc6ed020d791f9da35f6780a08eca2e002bdb"
related: []
---

## What happens

castVoteBySig recovers the voter with ecrecover and casts that address's vote. The holder's own castVote call casts the vote for the caller. The proposal count reads 1.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x2ef29a0a5a90d3205d901af3fb8f83cd79992817#code) recovers the voter with ecrecover and calls _castVote for it.
- [castVote](https://etherscan.io/address/0x2ef29a0a5a90d3205d901af3fb8f83cd79992817#code) calls _castVote for the caller.

## Reviewer notes

### Mechanism

sigfn, sigh, rec and act show the signed path; dirh and dira show the direct twin; noerc shows no 1626ba7e sequence in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: the whole castVoteBySig body (sigfn) has none and the selector is absent (noerc).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
