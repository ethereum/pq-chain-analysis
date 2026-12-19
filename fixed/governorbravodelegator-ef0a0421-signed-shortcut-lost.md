---
id: governorbravodelegator-ef0a0421-signed-shortcut-lost
format: 2
title: Hifi governance voters lose signed votes once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed votes fail for a voter whose account takes real code; voting by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef0a0421ea43b602e5be35e9018dd3e34bcee007'
  name: GovernorBravoDelegator
  project: hifi
  code: verified
  code_url: https://etherscan.io/address/0xda161d0cfb4f836070e31fbf46bd771fae2f8e87#code
  proxy_of: '0xda161d0cfb4f836070e31fbf46bd771fae2f8e87'
  copies: 1
  upgradeable: 'yes'
  admin: '0xac46db50b44bbef8dc25f778359e1834248147f7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell voters whose accounts will take real code to vote with castVote from their own address; their signed
  votes stop counting.
evidence_level: source
checks:
- id: impl
  call: '0xef0a0421ea43b602e5be35e9018dd3e34bcee007'
  fn: implementation()(address)
  is: '0xda161d0cfb4f836070e31fbf46bd771fae2f8e87'
  says: the governor runs the implementation at 0xda161d0c
  for:
  - proxy_of
  - what
- id: fallback
  source: '0xef0a0421ea43b602e5be35e9018dd3e34bcee007'
  file: contracts/GovernorBravoDelegator.sol
  line: 75
  has: (bool success, ) = implementation.delegatecall(msg.data);
  says: every other call is forwarded by delegatecall to the implementation
  for:
  - proxy_of
- id: setimpl
  source: '0xef0a0421ea43b602e5be35e9018dd3e34bcee007'
  file: contracts/GovernorBravoDelegator.sol
  lines:
  - 40
  - 48
  has: implementation = implementation_;
  says: the admin can replace the implementation
  for:
  - upgradeable
- id: admin
  call: '0xef0a0421ea43b602e5be35e9018dd3e34bcee007'
  fn: admin()(address)
  is: '0xac46db50b44bbef8dc25f778359e1834248147f7'
  says: the governor's admin is the Hifi Timelock
  for:
  - upgradeable
- id: tladmin
  call: '0xac46db50b44bbef8dc25f778359e1834248147f7'
  fn: admin()(address)
  is: '0xef0a0421ea43b602e5be35e9018dd3e34bcee007'
  says: the Timelock's admin is this governor, so governance proposals can upgrade it
  for:
  - upgradeable
- id: sigvote
  source: '0xda161d0cfb4f836070e31fbf46bd771fae2f8e87'
  file: contracts/GovernorBravoDelegate.sol
  lines:
  - 355
  - 357
  has: address signatory = ecrecover(digest, v, r, s);
  says: a signed vote is counted for the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xda161d0cfb4f836070e31fbf46bd771fae2f8e87'
  file: contracts/GovernorBravoDelegate.sol
  lines:
  - 321
  - 323
  has: castVoteInternal(msg.sender, proposalId, support)
  says: castVote counts the caller's own vote without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nosig1271
  bytecode: '0xda161d0cfb4f836070e31fbf46bd771fae2f8e87'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - what
- id: nosig1271s
  bytecode: '0xda161d0cfb4f836070e31fbf46bd771fae2f8e87'
  has: 0b135d3f
  absent: true
  says: the implementation has no shifted ERC-1271 selector
  for:
  - what
- id: active
  call: '0xef0a0421ea43b602e5be35e9018dd3e34bcee007'
  fn: state(uint256)(uint8)
  args:
  - 23
  is: '1'
  says: proposal 23 is Active at the block
  for:
  - what
- id: team
  call: '0xef0a0421ea43b602e5be35e9018dd3e34bcee007'
  fn: name()(string)
  is: Hifi Governor Bravo
  says: the governor names itself Hifi Governor Bravo on chain
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ef0a0421, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Hifi governor proxy (GovernorBravo, runs 0xda161d0c): castVoteBySig counts the vote of the address
    ecrecover returns, with no ERC-1271 path; a voter whose account takes real code can still vote with castVote.
    Proposal 23 is active. proxy_of, upgradeable (admin is the Timelock, whose admin is this governor) and project
    hifi (on-chain name) each backed by a check for that fact. PQ-19, INFORMATIONAL. Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig counts the ecrecover signatory (GovernorBravoDelegate.sol:355-357); castVote counts msg.sender (321-323); no 1271; proposal 23 active."
  claims: "2f5c966596fa2f33181e324fd1bd3d52352e974f28da243ccbb3c9f2d86a2151"
related: []
---

## What happens

Hifi's governor counts HIFI holders' votes, sent by the voter or signed by the voter and sent by anyone. A signed vote counts for the address ecrecover returns, so it fails once the voter's account takes real code; an EIP-7702 delegation keeps working. Proposal 23 is open for voting.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xda161d0cfb4f836070e31fbf46bd771fae2f8e87#code) counts the vote for the address ecrecover returns; castVote counts the caller's own vote.

## Reviewer notes

### Mechanism

The delegator forwards every call by delegatecall to its implementation (read through implementation() at the block). In the implementation, castVoteBySig (lines 343-358) builds the EIP-712 ballot digest, recovers the signer with ecrecover, requires a non-zero result and calls castVoteInternal for that address, which counts the voter's prior HIFI votes from the token. castVote (lines 321-323) and castVoteWithReason do the same for msg.sender with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so castVoteBySig reverts with invalid signature for such a voter; the voter can still call castVote. The admin of the delegator is the Timelock, whose admin is this governor, so the implementation can be replaced by a governance proposal through _setImplementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: the implementation's runtime code holds neither 1626ba7e nor 0b135d3f, and castVoteBySig has none (lines 343-358).
- Ruled out: a dormant governor: proposal 23 is Active at the block and the Timelock's admin is this governor.
- Ruled out: a rated issue: nothing here fails under EIP-8151 with nobody migrating; ecrecover is called at the language level with all gas, and the signature is not rechecked later. The HIFI token's own delegateBySig is a separate contract and not this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
