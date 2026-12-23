---
id: unlockprotocolgovernor-7757f7f2-signed-shortcut-lost
format: 2
title: Unlock governor voters whose accounts take real code lose signed ballots
status: confirmed
severity: INFORMATIONAL
justification: A voter that moves to real code loses only the signed ballot; it can still vote by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7757f7f21f5fa9b1fd168642b79416051cd0bb94'
  name: UnlockProtocolGovernor
  project: unlock-protocol
  code: verified
  code_url: https://etherscan.io/address/0x7757f7f21f5fa9b1fd168642b79416051cd0bb94#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Vote by calling castVote from the account itself once it has real code; signed ballots stop counting.
evidence_level: source
checks:
- id: bysig
  source: '0x7757f7f21f5fa9b1fd168642b79416051cd0bb94'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 300
  - 314
  has: address voter = ECDSAUpgradeable.recover(
  says: castVoteBySig counts the vote of the address ECDSA recovers from the ballot
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x7757f7f21f5fa9b1fd168642b79416051cd0bb94'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 280
  - 283
  has: address voter = _msgSender();
  says: castVote counts the caller's vote without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: queue
  source: '0x7757f7f21f5fa9b1fd168642b79416051cd0bb94'
  file: '@openzeppelin/contracts-upgradeable/governance/extensions/GovernorTimelockControlUpgradeable.sol'
  line: 103
  has: _timelock.scheduleBatch(targets, values, calldatas, 0, descriptionHash, delay);
  says: queuing a passed proposal schedules it at the timelock
  for:
  - what
- id: team
  source: '0x7757f7f21f5fa9b1fd168642b79416051cd0bb94'
  file: contracts/UnlockProtocolGovernor.sol
  line: 25
  has: __Governor_init('Unlock Protocol Governor');
  says: the verified source names the governor Unlock Protocol's
  for:
  - project
- id: name
  call: '0x7757f7f21f5fa9b1fd168642b79416051cd0bb94'
  fn: name()(string)
  is: Unlock Protocol Governor
  says: the governor is initialized at this address with Unlock's name
  for:
  - what
- id: token
  call: '0x7757f7f21f5fa9b1fd168642b79416051cd0bb94'
  fn: token()(address)
  is: '0x90de74265a416e1393a450752175aed98fe11517'
  says: the voting token this governor counts
  for:
  - what
- id: symbol
  call: '0x90de74265a416e1393a450752175aed98fe11517'
  fn: symbol()(string)
  is: UDT
  says: the voting token is UDT
  for:
  - what
- id: timelock
  call: '0x7757f7f21f5fa9b1fd168642b79416051cd0bb94'
  fn: timelock()(address)
  is: '0x17eedfb0a6e6e06e95b3a1f928dc4024240bc76b'
  says: the timelock this governor queues proposals at
  for:
  - evidence-2
  - what
- id: noproposer
  call: '0x17eedfb0a6e6e06e95b3a1f928dc4024240bc76b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x7757f7f21f5fa9b1fd168642b79416051cd0bb94'
  is: false
  says: the governor does not hold the timelock's PROPOSER_ROLE
  for:
  - evidence-2
  - what
- id: schedrevert
  call: '0x17eedfb0a6e6e06e95b3a1f928dc4024240bc76b'
  fn: scheduleBatch(address[],uint256[],bytes[],bytes32,bytes32,uint256)()
  args:
  - - '0x7757f7f21f5fa9b1fd168642b79416051cd0bb94'
  - - 0
  - - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 259200
  from: '0x7757f7f21f5fa9b1fd168642b79416051cd0bb94'
  reverts_with: is missing role
  says: the timelock refuses to schedule an operation sent by this governor
  for:
  - evidence-2
  - what
- id: admin
  call: '0x17eedfb0a6e6e06e95b3a1f928dc4024240bc76b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5f58e3a2316349923ce3780f8d587db2d72378aed66a8261c916544fa6846ca5'
  - '0x17eedfb0a6e6e06e95b3a1f928dc4024240bc76b'
  is: true
  says: the timelock administers its own roles, so governance could grant the proposer role again
  for:
  - notes
- id: init
  storage: '0x7757f7f21f5fa9b1fd168642b79416051cd0bb94'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the Initializable flag is set at this address
  for:
  - notes
- id: proxyimpl
  storage: '0x440d9d4e66d39bb28fb58729cb4d3ead2a595591'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007e33dd3955b7b4a699ce75d507bfb2f044d5df87'
  says: the Unlock governor proxy runs other code
  for:
  - notes
- id: proxyproposer
  call: '0x17eedfb0a6e6e06e95b3a1f928dc4024240bc76b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x440d9d4e66d39bb28fb58729cb4d3ead2a595591'
  is: true
  says: the governor proxy holds the timelock's proposer role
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
- who: r-7757f7f2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unlock Protocol governor (standalone, initialized here, used: quorum changed by governance):
    castVoteBySig accepts only the voter''s ECDSA signature (no ERC-1271); castVote stays open. Dormant: it lacks
    the timelock''s proposer role, which the self-administered timelock could grant again. LOW to INFORMATIONAL
    PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "440031e57fc7b28b6eeae029a60440644e20270d96a993600580581981eab50e"
related: []
---

## What happens

This Unlock governor counts UDT votes cast directly or by an ECDSA-signed ballot. A voter whose account takes real code loses signed ballots but still votes directly; an EIP-7702 delegation keeps working. It is dormant: it lacks its timelock's proposer role, so nothing it passes can be queued.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x7757f7f21f5fa9b1fd168642b79416051cd0bb94#code) counts the vote of whatever address ECDSA recovers; castVote counts the caller.
- [The timelock](https://etherscan.io/address/0x17eedfb0a6e6e06e95b3a1f928dc4024240bc76b#readContract) refuses to schedule for this governor: it lacks the proposer role.

## Reviewer notes

### Mechanism

castVoteBySig (GovernorUpgradeable, lines 300-314) recovers the voter from an EIP-712 ballot with ECDSA and counts its UDT weight through _castVote; castVote and castVoteWithReason (lines 280-295) count msg.sender with the same weight. Under EIP-8151 a voter whose account has real code recovers to nothing and loses the signed ballot; the direct call stays open. There is no ERC-1271 path. This address is a standalone, initialized governor (Initializable slot 0 is 1; name, token and timelock answer). Its queue (GovernorTimelockControl line 103) calls the timelock's scheduleBatch, which requires PROPOSER_ROLE; the governor does not hold it at the block, and a scheduleBatch from it reverts with the AccessControl missing-role reason. So a proposal passed here cannot be queued or executed. The role's admin is TIMELOCK_ADMIN_ROLE, which the timelock itself holds, so a DAO proposal through the timelock could grant it again: the governor is dormant, not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with real code: the governor source has no isValidSignature call.
- Ruled out: an unused implementation: storage slot 0 (Initializable) is 1 and name(), token() and timelock() answer at this address, so it was initialized on its own.
- Ruled out: a proxy running this code: the Unlock governor proxy 0x440d9d4e66d39bb28fb58729cb4d3ead2a595591, which holds the timelock's proposer role, points its EIP-1967 implementation slot at 0x7e33dd3955b7b4a699ce75d507bfb2f044d5df87, not here.
- Ruled out: a rated issue: castVoteBySig hands all gas to ECDSA recovery with no fixed gas amount, and the governor holds no ETH and no UDT at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
