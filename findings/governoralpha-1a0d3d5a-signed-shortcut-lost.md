---
id: governoralpha-1a0d3d5a-signed-shortcut-lost
format: 2
title: BTRST governor's signed votes stop counting for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a voter that moves its account to real code loses signed votes, and it can still vote by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a0d3d5a43e53510f80f16905bc96e907a47dd01'
  name: GovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0x1a0d3d5a43e53510f80f16905bc96e907a47dd01#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell voters whose accounts will run real code to vote with castVote from their own account; signed ballots
  stop counting.
evidence_level: source
checks:
- id: name
  source: '0x1a0d3d5a43e53510f80f16905bc96e907a47dd01'
  file: contracts/GovernorAlpha.sol
  line: 6
  has: string public constant name = "BTRST Governor Alpha";
  says: the verified source names this contract the BTRST governor
  for:
  - what
- id: sigvote
  source: '0x1a0d3d5a43e53510f80f16905bc96e907a47dd01'
  file: contracts/GovernorAlpha.sol
  lines:
  - 263
  - 269
  has: return _castVote(signatory, proposalId, support);
  says: castVoteBySig counts the vote for the signatory recovered from the ballot signature
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1a0d3d5a43e53510f80f16905bc96e907a47dd01'
  file: contracts/GovernorAlpha.sol
  lines:
  - 267
  - 268
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signatory comes from ecrecover alone and a zero result reverts; there is no ERC-1271 path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x1a0d3d5a43e53510f80f16905bc96e907a47dd01'
  file: contracts/GovernorAlpha.sol
  lines:
  - 259
  - 261
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote counts the caller's own votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: timelock
  call: '0x1a0d3d5a43e53510f80f16905bc96e907a47dd01'
  fn: timelock()(address)
  is: '0xb6f1f016175588a049fda12491cf3686de33990b'
  says: the timelock this governor queues and executes proposals through
  for:
  - what
- id: tladmin
  call: '0xb6f1f016175588a049fda12491cf3686de33990b'
  fn: admin()(address)
  is: '0x1a0d3d5a43e53510f80f16905bc96e907a47dd01'
  says: the timelock admin at the block is this governor, so its votes still decide
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a0d3d5a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GovernorAlpha for BTRST: castVoteBySig counts only the ecrecover result, beside castVote for
    the caller; it is still its timelock''s admin, so in use. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration
    notice; confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig counts only the ecrecover result (sigvote, recover); castVote stays direct (direct); still the timelock admin, so in use (timelock, tladmin)"
  claims: "05c7ba5d13f5aec7765ecea33bedd57cef302455cee9a47b1cc2df50093f2bde"
related: []
---

## What happens

This BTRST governor counts votes cast with castVote or by an ECDSA-signed ballot through castVoteBySig. A voter whose account takes real code loses signed ballots but can still call castVote; an EIP-7702 delegation keeps working. Its timelock, which runs passed proposals, has this governor as admin.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x1a0d3d5a43e53510f80f16905bc96e907a47dd01#code) counts the votes of the address recovered with ECDSA; castVote counts the caller's.

## Reviewer notes

### Mechanism

castVoteBySig (GovernorAlpha.sol, lines 263-270) builds the EIP-712 Ballot digest, recovers the signatory with ecrecover, requires it to be non-zero and passes it to _castVote as the voter. castVote (lines 259-261) passes msg.sender to the same _castVote. _castVote (lines 272-290) requires the proposal to be Active and the voter not to have voted, and adds BTRST.getPriorVotes(voter, startBlock). Under EIP-8151 ecrecover returns nothing for a signer with real code, so the require at line 268 reverts; the same holder still votes with castVote from its account. Proposals are queued and executed through the timelock, whose admin() at the block is this governor, so the governor is in use.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig has none (lines 263-270); the direct castVote is the alternative, so nothing is locked.
- Ruled out: a fixed gas amount on the recovery: ecrecover is called with all gas (line 267).
- Ruled out: a signature another party relied on: the ballot is checked and counted in the same call, so it is not rechecked later.
- Ruled out: a contract upgrade path: the governor has no upgrade or setter for timelock or token (lines 132-139); only the guardian functions at lines 292-310 touch the timelock admin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
