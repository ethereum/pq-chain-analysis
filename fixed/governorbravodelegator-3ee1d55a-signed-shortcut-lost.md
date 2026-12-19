---
id: governorbravodelegator-3ee1d55a-signed-shortcut-lost
format: 2
title: Unilend governor voters whose accounts take real code lose voting by signature
status: confirmed
severity: INFORMATIONAL
justification: A voter loses only the signed vote, and only by moving its account to real code; direct voting stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ee1d55acbbbb1af7b871e4df6b47888669a5e60'
  name: GovernorBravoDelegator
  code: verified
  code_url: https://etherscan.io/address/0x3ee1d55acbbbb1af7b871e4df6b47888669a5e60#code
  copies: 1
  admin: '0x6dc6456b093551eff2dc40002a0367258a8bac33'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell voters whose accounts take real code to vote with castVote from their own account instead of by signature.
evidence_level: source
checks:
- id: impl
  call: '0x3ee1d55acbbbb1af7b871e4df6b47888669a5e60'
  fn: implementation()(address)
  args: []
  is: '0x0ad63e93e51a134d381a2593f92ed38f553d63ae'
  says: the governor runs the Unilend GovernorBravoDelegate code at the block
  for:
  - evidence-2
  - what
- id: fallback
  source: '0x3ee1d55acbbbb1af7b871e4df6b47888669a5e60'
  file: GovernorBravoDelegator.sol
  line: 263
  has: (bool success, ) = implementation.delegatecall(msg.data);
  says: every other call runs the implementation's code on this address's state
  for:
  - evidence-2
  - what
- id: sig
  source: '0x0ad63e93e51a134d381a2593f92ed38f553d63ae'
  file: GovernorBravoDelegate.sol
  lines:
  - 445
  - 451
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the signer with ecrecover and casts the vote for that address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x0ad63e93e51a134d381a2593f92ed38f553d63ae'
  file: GovernorBravoDelegate.sol
  lines:
  - 427
  - 429
  has: castVoteInternal(msg.sender, proposalId, support)
  says: castVote casts the sender's own vote without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: initial
  call: '0x3ee1d55acbbbb1af7b871e4df6b47888669a5e60'
  fn: initialProposalId()(uint256)
  args: []
  is: '0'
  says: the governor was never activated at the block
  for:
  - evidence-2
  - what
- id: count
  call: '0x3ee1d55acbbbb1af7b871e4df6b47888669a5e60'
  fn: proposalCount()(uint256)
  args: []
  is: '0'
  says: no proposal exists at the block
  for:
  - evidence-2
  - what
- id: gate
  source: '0x0ad63e93e51a134d381a2593f92ed38f553d63ae'
  file: GovernorBravoDelegate.sol
  line: 271
  has: 'require(initialProposalId != 0, "GovernorBravo::propose: Governor Bravo not active");'
  says: propose reverts until the governor is activated
  for:
  - what
- id: initiate
  source: '0x0ad63e93e51a134d381a2593f92ed38f553d63ae'
  file: GovernorBravoDelegate.sol
  lines:
  - 562
  - 567
  has: 'require(msg.sender == admin, "GovernorBravo::_initiate: admin only");'
  says: the admin activates the governor with _initiate
  for:
  - what
- id: upgrade
  source: '0x3ee1d55acbbbb1af7b871e4df6b47888669a5e60'
  file: GovernorBravoDelegator.sol
  lines:
  - 231
  - 239
  has: 'require(msg.sender == admin, "GovernorBravoDelegator::_setImplementation: admin only");'
  says: the admin can replace the implementation
  for:
  - what
- id: adminx
  call: '0x3ee1d55acbbbb1af7b871e4df6b47888669a5e60'
  fn: admin()(address)
  args: []
  is: '0x6dc6456b093551eff2dc40002a0367258a8bac33'
  says: the admin is set at the block
  for:
  - what
- id: admincode
  code: '0x6dc6456b093551eff2dc40002a0367258a8bac33'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: adminnonce
  nonce: '0x6dc6456b093551eff2dc40002a0367258a8bac33'
  is: 94
  says: the admin account has sent 94 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3ee1d55a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unilend GovernorBravoDelegator: castVoteBySig counts the ecrecover result with no ERC-1271 path,
    beside a direct castVote: PQ-19, INFORMATIONAL. Never activated and no proposals at the block, but its admin,
    an account without code with 94 transactions, can activate or upgrade it, so dormant rather than closed. Refuter
    agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig counts the ecrecover signer (GovernorBravoDelegate.sol:445-451), castVote counts msg.sender (427-429); impl, zero counters and live EOA admin read ok"
  claims: "d4bd5a398f4678f24f028f2f638ef0f0c8bc8064d1a242ec9317af79f6a1baa2"
related: []
---

## What happens

This Unilend governor counts a vote by signature for the address it recovers, or a vote the voter sends directly. A voter whose account takes real code loses the signed vote; an EIP-7702 delegation keeps working. It has no proposals and was never activated; its admin can activate or upgrade it.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x0ad63e93e51a134d381a2593f92ed38f553d63ae#code) counts the vote for the address ecrecover returns; castVote counts the sender's own vote.
- [The governor](https://etherscan.io/address/0x3ee1d55acbbbb1af7b871e4df6b47888669a5e60#code) runs that code; its proposal counters are zero at the block.

## Reviewer notes

### Mechanism

The delegator forwards every unknown call by delegatecall to its implementation, 0x0ad63e93 (Unilend Governor Bravo). castVoteBySig builds the EIP-712 Ballot digest, recovers the signer with ecrecover, requires a non-zero result and casts the vote for that address through castVoteInternal. castVote and castVoteWithReason cast the same vote for msg.sender. Under EIP-8151 a voter whose account has real code recovers nothing, so only the direct call counts it. At the block initialProposalId and proposalCount are zero: propose reverts until the admin calls _initiate, and state() rejects every proposal id, so no vote of either kind can be cast today. The admin, an EOA with nonce 94, can call _initiate or replace the implementation with _setImplementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig has none, it only recovers with ecrecover.
- Ruled out: no direct path: castVote and castVoteWithReason count msg.sender's votes without a signature.
- Ruled out: a closed path: the admin at the block is an account without code that has sent 94 transactions, and it can activate the governor or replace its implementation.
- Ruled out: a gas budget fixed in code: castVoteBySig calls ecrecover as a Solidity builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
