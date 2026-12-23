---
id: governorbravodelegator-3133b4f4-signed-shortcut-lost
format: 2
title: Ooki governor voters whose accounts take real code lose signed ballots
status: confirmed
severity: INFORMATIONAL
justification: A voter whose account takes real code loses only the signed ballot; a direct vote still counts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3133b4f4dcffc083724435784fefad510fa659c6'
  name: GovernorBravoDelegator
  project: ooki
  code: verified
  code_url: https://etherscan.io/address/0xcc4128769826de0489f07869963b757e901f2453#code
  proxy_of: '0xcc4128769826de0489f07869963b757e901f2453'
  copies: 2
  family: f77fb26a3fd01f10915a9b4441a01658
  upgradeable: 'yes'
  admin: '0xfedc4dd5247b93feb41e899a09c44cfabec29cbc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell stakers to vote with castVote from their own account once it runs real code; ballots they sign stop
  counting.
evidence_level: source
checks:
- id: impl
  call: '0x3133b4f4dcffc083724435784fefad510fa659c6'
  fn: implementation()(address)
  is: '0xcc4128769826de0489f07869963b757e901f2453'
  says: the delegator runs the GovernorBravoDelegate at 0xcc41
  for:
  - proxy_of
  - what
- id: fallback
  source: '0x3133b4f4dcffc083724435784fefad510fa659c6'
  file: GovernorBravoDelegator.sol
  line: 70
  has: (bool success, ) = implementation.delegatecall(msg.data);
  says: every other call is delegated to the stored implementation
  for:
  - proxy_of
- id: set-impl
  source: '0x3133b4f4dcffc083724435784fefad510fa659c6'
  file: GovernorBravoDelegator.sol
  lines:
  - 38
  - 43
  has: 'require(msg.sender == admin, "GovernorBravoDelegator::_setImplementation: admin only");'
  says: the admin can replace the implementation
  for:
  - upgradeable
- id: admin
  call: '0x3133b4f4dcffc083724435784fefad510fa659c6'
  fn: admin()(address)
  is: '0xfedc4dd5247b93feb41e899a09c44cfabec29cbc'
  says: the delegator's admin is the timelock
  for:
  - upgradeable
- id: team
  source: '0xcc4128769826de0489f07869963b757e901f2453'
  file: GovernorBravoDelegate.sol
  line: 10
  has: string public constant name = "Ooki Governor Bravo";
  says: the verified implementation names itself Ooki Governor Bravo
  for:
  - project
  - what
- id: sig-recover
  source: '0xcc4128769826de0489f07869963b757e901f2453'
  file: GovernorBravoDelegate.sol
  lines:
  - 269
  - 274
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the ballot's signer with ecrecover only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-credit
  source: '0xcc4128769826de0489f07869963b757e901f2453'
  file: GovernorBravoDelegate.sol
  line: 275
  has: castVoteInternal(signatory, proposalId, support)
  says: the vote is credited to the recovered address
  for:
  - evidence-1
  - what
- id: castvote
  source: '0xcc4128769826de0489f07869963b757e901f2453'
  file: GovernorBravoDelegate.sol
  lines:
  - 251
  - 253
  has: castVoteInternal(msg.sender, proposalId, support)
  says: castVote credits the same vote to the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: guards
  source: '0xcc4128769826de0489f07869963b757e901f2453'
  file: GovernorBravoDelegate.sol
  lines:
  - 316
  - 323
  has: require(state(proposalId) == ProposalState.Active
  says: a vote counts only on an Active proposal, once per voter, weighted by the staking contract
  for:
  - notes
- id: no-1271
  bytecode: '0xcc4128769826de0489f07869963b757e901f2453'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 call
  for:
  - justification
  - what
- id: count
  call: '0x3133b4f4dcffc083724435784fefad510fa659c6'
  fn: proposalCount()(uint256)
  is: '20'
  says: the governor holds 20 proposals
  for:
  - what
- id: p20
  call: '0x3133b4f4dcffc083724435784fefad510fa659c6'
  fn: state(uint256)(uint8)
  args:
  - '20'
  is: '7'
  says: the latest proposal, 20, is Executed
  for:
  - what
- id: p19
  call: '0x3133b4f4dcffc083724435784fefad510fa659c6'
  fn: state(uint256)(uint8)
  args:
  - '19'
  is: '3'
  says: proposal 19 is Defeated
  for:
  - notes
- id: tl-admin-now
  call: '0xfedc4dd5247b93feb41e899a09c44cfabec29cbc'
  fn: admin()(address)
  is: '0x9b43a385e08ee3e4b402d4312dabd11296d09e93'
  says: the timelock's admin is the Safe 0x9b43
  for:
  - evidence-2
  - what
- id: tl-admin-before
  call: '0xfedc4dd5247b93feb41e899a09c44cfabec29cbc'
  fn: admin()(address)
  at: 22822922
  is: '0x3133b4f4dcffc083724435784fefad510fa659c6'
  says: the timelock's admin was this governor when proposal 20's vote ended
  for:
  - notes
- id: accept-tx
  tx: '0xcf32cd78b8679b0678154f02ae5425c828427366586ab01f2129031c6d293bcf'
  to: '0x9b43a385e08ee3e4b402d4312dabd11296d09e93'
  ok: true
  says: the Safe executed the transaction in which the timelock's admin changed to it
  for:
  - evidence-2
- id: safe-code
  code: '0x9b43a385e08ee3e4b402d4312dabd11296d09e93'
  is: contract
  says: the timelock's admin is a contract (a Safe)
  for:
  - what
- id: guardian
  call: '0x3133b4f4dcffc083724435784fefad510fa659c6'
  fn: guardian()(address)
  is: '0x9b43a385e08ee3e4b402d4312dabd11296d09e93'
  says: the governor's guardian is the same Safe
  for:
  - notes
- id: tl-queue-admin
  source: '0xfedc4dd5247b93feb41e899a09c44cfabec29cbc'
  file: Timelock.sol
  line: 215
  has: 'require(msg.sender == admin, "Timelock::queueTransaction: Call must come from admin.");'
  says: only the timelock's admin can queue
  for:
  - evidence-2
- id: gov-queue
  source: '0xcc4128769826de0489f07869963b757e901f2453'
  file: GovernorBravoDelegate.sol
  line: 144
  has: timelock.queueTransaction(target, value, signature, data, eta);
  says: the governor queues a passed proposal through the timelock
  for:
  - evidence-2
- id: tl-setpending
  source: '0xfedc4dd5247b93feb41e899a09c44cfabec29cbc'
  file: Timelock.sol
  line: 208
  has: require(msg.sender == address(this)
  says: a new timelock admin is set only by a call the timelock makes to itself, which its admin queues
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3133b4f4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice, INFORMATIONAL (was LOW); Ooki GovernorBravo proxy, castVoteBySig ecrecover only,
    castVote stays; voting dormant (no open proposal), any staker above threshold can reopen; refuter agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: castVoteBySig ecrecover (GovernorBravoDelegate.sol:273-275) beside castVote (251-253), no ERC-1271; dormant state read (proposals 19, 20 closed); Safe admin shown by NewAdmin in the cited tx."
  claims: "94192ee8e72c7f9cf6c7e3bb15f5de195933fa56751fef08d735f62b8d41ca4c"
related: []
---

## What happens

Ooki's governor counts a staker's vote from a direct call or from a ballot signed with ECDSA. A voter whose account takes real code loses only the signed ballot; an EIP-7702 delegation keeps working. Its latest proposal is executed, and its timelock now answers to a multisig.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xcc4128769826de0489f07869963b757e901f2453#code) credits the vote to the address ecrecover returns; castVote credits the caller.
- [The timelock](https://etherscan.io/address/0xfedc4dd5247b93feb41e899a09c44cfabec29cbc#code) queues only for its admin, now a multisig, so this governor cannot queue what passes.

## Reviewer notes

### Mechanism

The address is a GovernorBravoDelegator whose fallback delegates every call to the implementation read from its storage. castVoteBySig (implementation lines 269-276) builds the EIP-712 Ballot digest, recovers the signer with ecrecover, requires a non-zero result and credits the vote to that address through castVoteInternal. castVote (lines 251-253) and castVotes do the same for msg.sender. castVoteInternal (lines 316-323) requires the proposal to be Active, support at most 2, no earlier vote by that voter, and takes the weight from staking.votingBalanceOf. There is no ERC-1271 branch. State at block 26,438,999: proposalCount is 20; proposal 20 is Executed and proposal 19 Defeated, so the signed path is dormant: it reopens when a staker above the proposal threshold proposes. The timelock's admin was this governor at block 22,822,922 and is the Safe 0x9b43a385e08ee3e4b402d4312dabd11296d09e93 (also the governor's guardian) since that Safe called acceptAdmin in transaction 0xcf32cd78...; the timelock queues only for its admin, so a vote that passes here cannot be queued unless the Safe hands the timelock back through setPendingAdmin, which the timelock must call on itself. The delegator's admin is the timelock, so an upgrade goes through the Safe.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: the implementation's runtime code has no 0x1626ba7e selector and castVoteBySig has no code-size branch (lines 269-276).
- Ruled out: a lost act: castVote and castVotes let any voter cast the same vote from its own account, so nothing is locked.
- Ruled out: a retired address: the governor answers reads, holds 20 proposals and its signed path reopens on a new proposal; its timelock handoff can be reversed by the Safe, so the card states the dormancy instead of removing it.
- Ruled out: a break by itself under EIP-8151: castVoteBySig calls the precompile with all gas (Solidity ecrecover), no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
