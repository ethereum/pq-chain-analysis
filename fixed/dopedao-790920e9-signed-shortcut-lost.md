---
id: dopedao-790920e9-signed-shortcut-lost
format: 2
title: Voters moving to real code lose signed ballots on this governor
status: confirmed
severity: INFORMATIONAL
justification: A voter whose account takes real code loses signed ballots but still votes by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  name: DopeDAO
  code: verified
  code_url: https://etherscan.io/address/0x790920e98fd547abf518faa89b9b574d6d521ad4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters whose accounts will take real code to vote with castVote from their own account, not by signed
  ballot.
evidence_level: source
checks:
- id: name
  source: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  file: DopeDAO2.sol
  line: 9
  has: contract DopeDAO is Governor, GovernorCompatibilityBravo, GovernorVotesComp, GovernorTimelockCompound {
  says: the contract is the DopeDAO governor built on OpenZeppelin's Governor with Bravo counting and a Compound
    timelock
  for:
  - what
- id: oz-version
  source: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  file: DopeDAO2.sol
  line: 4
  has: import "@openzeppelin/contracts@4.3.0/governance/Governor.sol";
  says: the governor code is OpenZeppelin 4.3.0
  for:
  - notes
- id: sig-vote
  source: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  file: '@openzeppelin/contracts@4.3.0/governance/Governor.sol'
  line: 298
  has: address voter = ECDSA.recover(
  says: castVoteBySig takes the voter from an ECDSA recovery of the signed ballot
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-cast
  source: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  file: '@openzeppelin/contracts@4.3.0/governance/Governor.sol'
  line: 304
  has: return _castVote(proposalId, voter, support, "");
  says: the recovered address is counted as the voter
  for:
  - evidence-1
  - what
- id: direct-vote
  source: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  file: '@openzeppelin/contracts@4.3.0/governance/Governor.sol'
  lines:
  - 271
  - 274
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote through the same _castVote, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: active
  source: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  file: '@openzeppelin/contracts@4.3.0/governance/Governor.sol'
  line: 320
  has: 'require(state(proposalId) == ProposalState.Active, "Governor: vote not currently active");'
  says: a vote, signed or direct, needs an open proposal
  for:
  - what
- id: threshold
  source: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  file: DopeDAO2.sol
  line: 29
  has: return 50;
  says: the proposal threshold is 50 votes
  for:
  - what
- id: sig-zero
  source: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  file: '@openzeppelin/contracts@4.3.0/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 172
  has: if (signer == address(0)) {
  says: an empty recovery is treated as an invalid signature
  for:
  - justification
  - what
- id: sig-zero-revert
  source: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  file: '@openzeppelin/contracts@4.3.0/utils/cryptography/ECDSA.sol'
  line: 24
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts the signed vote
  for:
  - what
- id: queue-call
  source: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  file: '@openzeppelin/contracts@4.3.0/governance/extensions/GovernorTimelockCompound.sol'
  line: 160
  has: _timelock.queueTransaction(targets[i], values[i], "", calldatas[i], eta);
  says: queueing a passed proposal calls the timelock's queueTransaction
  for:
  - what
- id: no-1271
  bytecode: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - notes
- id: timelock
  call: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  fn: timelock()(address)
  args: []
  is: '0xb20adb7aa32361dadfdeb87dd6a072e7b75a7b59'
  says: the governor's timelock
  for:
  - evidence-2
  - what
- id: tl-admin
  call: '0xb20adb7aa32361dadfdeb87dd6a072e7b75a7b59'
  fn: admin()(address)
  args: []
  is: '0xea4a4a886aca47dd0167b4aee5b1345e18d20ee5'
  says: the timelock's admin is another account, not this governor
  for:
  - evidence-2
  - what
- id: tl-pending
  call: '0xb20adb7aa32361dadfdeb87dd6a072e7b75a7b59'
  fn: pendingAdmin()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: no pending admin is set on the timelock, so the governor cannot take it over by itself
  for:
  - evidence-2
  - what
- id: tl-queue
  call: '0xb20adb7aa32361dadfdeb87dd6a072e7b75a7b59'
  fn: queueTransaction(address,uint256,string,bytes,uint256)(bytes32)
  args:
  - '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  - 0
  - ''
  - 0x
  - 9999999999
  from: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  reverts_with: 'Timelock::queueTransaction: Call must come from admin.'
  says: the timelock refuses to queue for the governor
  for:
  - evidence-2
  - what
- id: no-proposal-1
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26380091
  to: 26381090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-2
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26381091
  to: 26382090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-3
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26382091
  to: 26383090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-4
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26383091
  to: 26384090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-5
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26384091
  to: 26385090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-6
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26385091
  to: 26386090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-7
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26386091
  to: 26387090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-8
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26387091
  to: 26388090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-9
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26388091
  to: 26389090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-10
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26389091
  to: 26390090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-11
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26390091
  to: 26391090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-12
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26391091
  to: 26392090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-13
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26392091
  to: 26393090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-14
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26393091
  to: 26394090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-15
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26394091
  to: 26395090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-16
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26395091
  to: 26396090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-17
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26396091
  to: 26397090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-18
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26397091
  to: 26398090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-19
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26398091
  to: 26399090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-20
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26399091
  to: 26400090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-21
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26400091
  to: 26401090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-22
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26401091
  to: 26402090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-23
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26402091
  to: 26403090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-24
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26403091
  to: 26404090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-25
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26404091
  to: 26405090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-26
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26405091
  to: 26406090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-27
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26406091
  to: 26407090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-28
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26407091
  to: 26408090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-29
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26408091
  to: 26409090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-30
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26409091
  to: 26410090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-31
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26410091
  to: 26411090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-32
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26411091
  to: 26412090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-33
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26412091
  to: 26413090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-34
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26413091
  to: 26414090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-35
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26414091
  to: 26415090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-36
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26415091
  to: 26416090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-37
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26416091
  to: 26417090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-38
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26417091
  to: 26418090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-39
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26418091
  to: 26419090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-40
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26419091
  to: 26420090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-41
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26420091
  to: 26421090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-42
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26421091
  to: 26422090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-43
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26422091
  to: 26423090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-44
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26423091
  to: 26424090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-45
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26424091
  to: 26425090
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-46
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26425091
  to: 26425907
  count: 0
  says: no proposal was created in these blocks, so none is open at the block
  for:
  - what
- id: no-proposal-47
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26425908
  to: 26426907
  count: 0
  says: no proposal was created in these blocks, so none is open or pending at the block
  for:
  - what
- id: no-proposal-48
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26426908
  to: 26427907
  count: 0
  says: no proposal was created in these blocks, so none is open or pending at the block
  for:
  - what
- id: no-proposal-49
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26427908
  to: 26428907
  count: 0
  says: no proposal was created in these blocks, so none is open or pending at the block
  for:
  - what
- id: no-proposal-50
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26428908
  to: 26429907
  count: 0
  says: no proposal was created in these blocks, so none is open or pending at the block
  for:
  - what
- id: no-proposal-51
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26429908
  to: 26430907
  count: 0
  says: no proposal was created in these blocks, so none is open or pending at the block
  for:
  - what
- id: no-proposal-52
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26430908
  to: 26431907
  count: 0
  says: no proposal was created in these blocks, so none is open or pending at the block
  for:
  - what
- id: no-proposal-53
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26431908
  to: 26432907
  count: 0
  says: no proposal was created in these blocks, so none is open or pending at the block
  for:
  - what
- id: no-proposal-54
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26432908
  to: 26433907
  count: 0
  says: no proposal was created in these blocks, so none is open or pending at the block
  for:
  - what
- id: no-proposal-55
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26433908
  to: 26434907
  count: 0
  says: no proposal was created in these blocks, so none is open or pending at the block
  for:
  - what
- id: no-proposal-56
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26434908
  to: 26435907
  count: 0
  says: no proposal was created in these blocks, so none is open or pending at the block
  for:
  - what
- id: no-proposal-57
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26435908
  to: 26436907
  count: 0
  says: no proposal was created in these blocks, so none is open or pending at the block
  for:
  - what
- id: no-proposal-58
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26436908
  to: 26437907
  count: 0
  says: no proposal was created in these blocks, so none is open or pending at the block
  for:
  - what
- id: no-proposal-59
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26437908
  to: 26438907
  count: 0
  says: no proposal was created in these blocks, so none is open or pending at the block
  for:
  - what
- id: no-proposal-60
  logs: '0x790920e98fd547abf518faa89b9b574d6d521ad4'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26438908
  to: 26438999
  count: 0
  says: no proposal was created in these blocks, so none is open or pending at the block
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
- who: r-790920e9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card must say the governor is dormant: passed proposals cannot be queued because
    the timelock''s admin is 0xea4a…20ee5, not this governor, and only that admin can hand the timelock back (setPendingAdmin
    through its own timelock, then __acceptAdmin). (the card was edited after this answer)'
- who: reader-137, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): DopeDAO''s governor counts ECDSA-signed
    votes (castVoteBySig) beside the direct castVote. Dormant: no proposal was created in blocks 26,380,091 to 26,438,999,
    and a passed proposal cannot be queued because the timelock''s admin is another account with no pending admin.
    The refuter''s objection (the card did not say the governor cannot act) is corrected on the card; the card check
    accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers the voter via ECDSA.recover (Governor.sol 298-304) beside castVote (271-274); no ProposalCreated log since 26,380,091 and the timelock queue revert back the dormant path"
  claims: "db758099ca63a4e43c1c025922cac709a14b7baba00d52cd229e67ad205135ae"
related: []
---

## What happens

No proposal is open on the DopeDAO governor, so signed and direct votes wait until someone with 50 votes opens one. A passed proposal cannot be queued: its timelock's admin is another account. A voter moving to real code loses signed votes and still votes directly; EIP-7702 keeps working.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x790920e98fd547abf518faa89b9b574d6d521ad4#code) counts the vote of the address ECDSA recovers; castVote counts the caller's own vote.
- Its [timelock](https://etherscan.io/address/0xb20adb7aa32361dadfdeb87dd6a072e7b75a7b59#readContract) names another account as admin, not this governor.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol 291-305, OpenZeppelin 4.3.0) recovers the voter with ECDSA.recover over an EIP-712 Ballot and passes it to _castVote; nothing is compared with a stored key. ECDSA.recover reverts when ecrecover returns zero (ECDSA.sol 170-172, 24), which EIP-8151 does for a signer with real code. castVote and castVoteWithReason (271-286) count msg.sender's vote by the same _castVote. _castVote requires the proposal to be Active (320), and _countVote one vote per account (Bravo 286). Weight is the token's getPriorVotes at the snapshot. Anyone with 50 votes at the previous block can propose (ProposalThreshold 22-25, DopeDAO2 29). queue (TimelockCompound 151-160) calls the timelock's queueTransaction; the timelock's admin at the block is another account, not this governor, its pendingAdmin is unset, and queueTransaction from the governor reverts (Call must come from admin). updateTimelock is onlyGovernance (234). No ProposalCreated log in blocks 26,380,091 to 26,438,999 (votingDelay 13,091, votingPeriod 45,818), so no proposal is pending or Active at the block: the signed vote is dormant until one is proposed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature in the verified source; the code has no 0x1626ba7e selector bytes.
- Ruled out: A fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin that forwards all gas (ECDSA.sol 170).
- Ruled out: A stored signer (rotate-signer): the recovered address becomes the voter and is compared with nothing stored.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
