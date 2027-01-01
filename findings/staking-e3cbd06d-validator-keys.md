---
id: staking-e3cbd06d-validator-keys
format: 2
title: "Two forged operator keys send mETH stakers' ETH to an attacker's validators"
status: confirmed
severity: LOW
justification: "All ETH waiting to be staked is taken; Mantle's role admin can give both roles to post-quantum contracts."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f"
  name: "Staking"
  project: mantle
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f#code
  proxy_of: "0x01a360392c74b5b8bf4973f438ff3983507a06a2"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc26016f1166be7b6c5611aab104122e0f6c2ace2"
value:
  usd: 5292790
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Give the allocator and initiator roles to contracts that check a post-quantum signature, and revoke the two accounts."
evidence_level: executed
checks:
- id: allocate
  source: '0x01a360392c74b5b8bf4973f438ff3983507a06a2'
  file: src/Staking.sol
  line: 431
  has: 'function allocateETH('
  says: "the allocator sets ETH aside for validators"
  for: [what, evidence-1]
- id: allocator-only
  source: '0x01a360392c74b5b8bf4973f438ff3983507a06a2'
  file: src/Staking.sol
  line: 433
  has: 'onlyRole(ALLOCATOR_SERVICE_ROLE)'
  says: "only the allocator role"
  for: [what, evidence-1]
- id: initiate-only
  source: '0x01a360392c74b5b8bf4973f438ff3983507a06a2'
  file: src/Staking.sol
  line: 467
  has: 'onlyRole(INITIATOR_SERVICE_ROLE)'
  says: "only the initiator role names the validator keys"
  for: [what, evidence-1]
- id: root
  source: '0x01a360392c74b5b8bf4973f438ff3983507a06a2'
  file: src/Staking.sol
  line: 480
  has: 'if (expectedDepositRoot != actualRoot) {'
  says: "the deposit root must be current; the forged initiator names the current one"
  for: [notes]
- id: own-address
  source: '0x01a360392c74b5b8bf4973f438ff3983507a06a2'
  file: src/Staking.sol
  line: 502
  has: '_requireProtocolWithdrawalAccount(validator.withdrawalCredentials);'
  says: "the deposit names Mantle's own withdrawal address, which the beacon chain ignores for a known key"
  for: [notes]
- id: allocator
  call: '0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe6ef7125bfa79685f3bd2e4c4cea243c1e988ebbc0801ab7641ae36b9e2c5291'
  - 0
  is: '0xc62ce6fdff7b1374971a5f6f04f4aabc464e1447'
  says: "the allocator's account"
  for: [what, evidence-1, notes]
- id: allocator-key
  code: '0xc62ce6fdff7b1374971a5f6f04f4aabc464e1447'
  is: 'empty'
  says: "it is a plain account, one key"
  for: [what, notes]
- id: allocator-sent
  nonce: '0xc62ce6fdff7b1374971a5f6f04f4aabc464e1447'
  min: 14000
  says: "it has sent transactions, so its public key is known"
  for: [notes]
- id: initiator
  call: '0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe30bb2df90b65284acd0e8b5ebe3483bb2bbe65a08e43f0f9e8300fd8607ee11'
  - 0
  is: '0x0ec6a4ed8bea13f939a9cb7bbe1871cee2b12046'
  says: "the initiator's account"
  for: [what, evidence-1, notes]
- id: initiator-key
  code: '0x0ec6a4ed8bea13f939a9cb7bbe1871cee2b12046'
  is: 'empty'
  says: "it is a plain account, one key"
  for: [what, notes]
- id: initiator-sent
  nonce: '0x0ec6a4ed8bea13f939a9cb7bbe1871cee2b12046'
  min: 2300
  says: "it has sent transactions, so its public key is known"
  for: [notes]
- id: one-allocator
  call: '0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe6ef7125bfa79685f3bd2e4c4cea243c1e988ebbc0801ab7641ae36b9e2c5291'
  is: 1
  says: "nobody else holds the allocator role"
  for: [notes]
- id: one-initiator
  call: '0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe30bb2df90b65284acd0e8b5ebe3483bb2bbe65a08e43f0f9e8300fd8607ee11'
  is: 1
  says: "nobody else holds the initiator role"
  for: [notes]
- id: free
  call: '0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f'
  fn: unallocatedETH()(uint256)
  is: 3438024597170193150582
  says: "3,438 ETH paid in by stakers waits to be set aside"
  for: [whose, evidence-2, notes]
- id: role-admin
  call: '0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4e59e778a0fb77fbb305637435c62faed9aed40f'
  is: true
  says: "Mantle's six-signature Safe holds the admin role for both roles"
  for: [action, justification, notes]
- id: role-safe
  call: '0x4e59e778a0fb77fbb305637435c62faed9aed40f'
  fn: getThreshold()(uint256)
  is: 6
  says: "that Safe acts on six signatures"
  for: [action, justification, notes]
- id: role-safe-owners
  call: '0x4e59e778a0fb77fbb305637435c62faed9aed40f'
  fn: getOwners()(address[])
  is:
  - '0xc77e153e3c7ab09e9216a21bd3fa2e1f4c24118d'
  - '0xf73546da2f971bd0ed1b3c5f9c01092180db5089'
  - '0xa081e53597173e4e405ef907c630585c22ef089b'
  - '0x50dcf0b40e593301aa75dcb54f36f379607595ce'
  - '0xa3c8f55be8af7402d5192b343e8bfe4bb9795c2f'
  - '0xdc3644e172813adbf6d130262e2416975ac48af3'
  - '0x4a42577bf6e51127c490f3639f5c8b90ec53f5b1'
  - '0x4b6cfeca60f8bdf8abcee10f033f17cb2a928498'
  - '0xe6a04e34d329f912aca478df7fdbe378e30eb0e5'
  - '0xf5b16239f88b54894e03e0293d3d7fddeb9f9070'
  - '0xe75d7324d6bc4e70a200c5e268160332f43b2d2b'
  - '0x3000be80ad204d327990eb403654acd1eaa8eceb'
  - '0xc4143711aa5bd6d37f1b0a690120aa5859e32a93'
  - '0x63a7e8abd9a3771af5ac0bfdef04769c2f9e2916'
  says: "the 14 owners of the admin Safe; six of them make it act"
  for: [action, justification, notes]
- id: timelock-admin
  call: '0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd3f5f1c86ed68bac6ebc9be19eac6aa60c0186d2'
  is: true
  says: "a timelock also holds the admin role"
  for: [justification, notes]
- id: timelock-wait
  call: '0xd3f5f1c86ed68bac6ebc9be19eac6aa60c0186d2'
  fn: getMinDelay()(uint256)
  is: 259200
  says: "the timelock waits three days"
  for: [justification, notes]
- id: timelock-safe
  call: '0x849738999ba1f3d995d28bdb35efa2e47b4c8203'
  fn: getThreshold()(uint256)
  is: 6
  says: "a Safe that acts on six signatures proposes, executes and cancels the timelock's calls"
  for: [justification, notes]
- id: timelock-safe-owners
  call: '0x849738999ba1f3d995d28bdb35efa2e47b4c8203'
  fn: getOwners()(address[])
  is:
  - '0xb8cdc7a042244f9c922d621d271f496f5b09f0ed'
  - '0x4b6cfeca60f8bdf8abcee10f033f17cb2a928498'
  - '0x550e6bee0c63226234d9cbfe5badaed410f627b4'
  - '0xc5951ccac7f64dee496952c3a4d0f8dcd70a6063'
  - '0x4354f5c0cb633f41704e9ecc19b99c72a39468bc'
  - '0x7877c1f5c74d457b97691c110a80369044fcb94f'
  - '0xf9d2911ec24797e89cb3ab76da7d730479a1c540'
  - '0x086f79132176000231e5411be25b26c6e6e42c35'
  - '0x3000be80ad204d327990eb403654acd1eaa8eceb'
  - '0x8ed34fec445163f48bafa50846c2dc049afe354f'
  - '0xf5b16239f88b54894e03e0293d3d7fddeb9f9070'
  - '0xc4143711aa5bd6d37f1b0a690120aa5859e32a93'
  - '0xf73546da2f971bd0ed1b3c5f9c01092180db5089'
  - '0xe75d7324d6bc4e70a200c5e268160332f43b2d2b'
  says: "the 14 owners of the timelock Safe; six of them make it act"
  for: [justification, notes]
- id: timelock-proposer
  call: '0xd3f5f1c86ed68bac6ebc9be19eac6aa60c0186d2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x849738999ba1f3d995d28bdb35efa2e47b4c8203'
  is: true
  says: "the timelock Safe schedules calls"
  for: [justification, notes]
- id: timelock-executor
  call: '0xd3f5f1c86ed68bac6ebc9be19eac6aa60c0186d2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0x849738999ba1f3d995d28bdb35efa2e47b4c8203'
  is: true
  says: "the timelock Safe executes calls"
  for: [justification, notes]
- id: timelock-canceller
  call: '0xd3f5f1c86ed68bac6ebc9be19eac6aa60c0186d2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783'
  - '0x849738999ba1f3d995d28bdb35efa2e47b4c8203'
  is: true
  says: "the timelock Safe cancels calls"
  for: [justification, notes]
- id: pauser
  call: '0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f'
  fn: pauser()(address)
  is: '0x29ab878aed032e2e2c86ff4a9a9b05e3276cf1f8'
  says: "the contract's pauser"
  for: [notes]
- id: pauser-impl
  storage: '0x29ab878aed032e2e2c86ff4a9a9b05e3276cf1f8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000052b5e5c0e18a3566332f05246e78b9043e41bdd1'
  says: "the pauser runs the source cited below"
  for: [notes]
- id: allocate-paused
  call: '0x29ab878aed032e2e2c86ff4a9a9b05e3276cf1f8'
  fn: isAllocateETHPaused()(bool)
  is: false
  says: "setting ETH aside is not paused at the block"
  for: [what, notes]
- id: initiate-paused
  call: '0x29ab878aed032e2e2c86ff4a9a9b05e3276cf1f8'
  fn: isInitiateValidatorsPaused()(bool)
  is: false
  says: "naming validators is not paused at the block"
  for: [what, notes]
- id: pauser-oracle
  call: '0x29ab878aed032e2e2c86ff4a9a9b05e3276cf1f8'
  fn: oracle()(address)
  is: '0x8735049f496727f824cc0f2b174d826f5c408192'
  says: "the pauser's oracle contract"
  for: [notes]
- id: pauser-role-safe
  call: '0x29ab878aed032e2e2c86ff4a9a9b05e3276cf1f8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0x432abccb04ddd86db9aa91fa3e03fb566270c9ff'
  is: true
  says: "a Safe holds the pauser role"
  for: [notes]
- id: pauser-safe
  call: '0x432abccb04ddd86db9aa91fa3e03fb566270c9ff'
  fn: getThreshold()(uint256)
  is: 3
  says: "that Safe acts on three signatures"
  for: [notes]
- id: pauser-role-key
  call: '0x29ab878aed032e2e2c86ff4a9a9b05e3276cf1f8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0x96fa4e22a56c4a7dbcb09eaacd0f2becd80e24ae'
  is: true
  says: "a plain account holds the pauser role too"
  for: [notes]
- id: pauser-key
  code: '0x96fa4e22a56c4a7dbcb09eaacd0f2becd80e24ae'
  is: empty
  says: "it is a plain account"
  for: [notes]
- id: pauser-key-sent
  nonce: '0x96fa4e22a56c4a7dbcb09eaacd0f2becd80e24ae'
  is: 0
  says: "it has sent no transaction, so its public key is not public"
  for: [notes]
- id: unpauser-safe
  call: '0x29ab878aed032e2e2c86ff4a9a9b05e3276cf1f8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x427da25fe773164f88948d3e215c94b6554e2ed5e5f203a821c9f2f6131cf75a'
  - '0x4e59e778a0fb77fbb305637435c62faed9aed40f'
  is: true
  says: "the six-signature Safe holds the unpauser role"
  for: [notes]
- id: pause-role
  source: '0x52b5e5c0e18a3566332f05246e78b9043e41bdd1'
  file: src/Pauser.sol
  line: 184
  has: '_checkRole(PAUSER_ROLE);'
  says: "pausing needs the pauser role"
  for: [notes]
- id: pause-all
  source: '0x52b5e5c0e18a3566332f05246e78b9043e41bdd1'
  file: src/Pauser.sol
  line: 145
  has: 'if (hasRole(PAUSER_ROLE, msg.sender) || msg.sender == address(oracle)) {'
  says: "the pauser role or the oracle contract can pause every action"
  for: [notes]
- id: pause-all-init
  source: '0x52b5e5c0e18a3566332f05246e78b9043e41bdd1'
  file: src/Pauser.sol
  line: 128
  has: '_setIsInitiateValidatorsPaused(true);'
  says: "pausing all stops new validator keys"
  for: [notes]
- id: pause-all-alloc
  source: '0x52b5e5c0e18a3566332f05246e78b9043e41bdd1'
  file: src/Pauser.sol
  line: 130
  has: '_setIsAllocateETHPaused(true);'
  says: "pausing all stops setting ETH aside"
  for: [notes]
- id: min-deposit
  call: '0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f'
  fn: minimumDepositAmount()(uint256)
  is: 32000000000000000000
  says: "the minimum deposit per validator is 32 ETH"
  for: [notes]
- id: max-deposit
  call: '0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f'
  fn: maximumDepositAmount()(uint256)
  is: 32000000000000000000
  says: "the maximum deposit per validator is 32 ETH"
  for: [notes]
- id: staked-in
  source: '0x01a360392c74b5b8bf4973f438ff3983507a06a2'
  file: src/Staking.sol
  line: 342
  has: 'unallocatedETH += msg.value;'
  says: "ETH users stake is added to the ETH waiting to be set aside"
  for: [whose, notes]
- id: team
  source: '0x01a360392c74b5b8bf4973f438ff3983507a06a2'
  file: src/Staking.sol
  line: 23
  has: 'receives mETH'
  says: "the source is the staking contract that issues mETH, Mantle's token"
  for: [project]
- id: spec-rule
  ref: 'https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md'
  says: "a deposit for a validator key that is already registered only raises its balance"
  for: [what, evidence-3, notes]
- id: run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/79589ce2a4e2bcab853db6a6fe0e1f6894637873/validator-withdrawals/first-deposit-mantle-output.txt'
  says: "on a fork, the two accounts send all 107 lots of 32 ETH to the attacker's keys; strangers are refused"
  for: [what, evidence-2, justification, notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2caef-535e-74f2-9bd3-064745bed36a, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim matches the source and the node at block 26,740,000: two plain role holders, 3,438 ETH free, the pause and admin guards read, and a fix through the six-signature Safe."
  claims: "e7e25029a376d29143ed881ec6f6ed8ded373d6af5059db65947e621d03098af"
related: []
---

## What happens

This contract holds ETH that mETH stakers paid in until it is staked. One account sets it aside and another names the validators. An attacker who forges both keys names validators he registered first with his own address, and the ETH is his.

## Evidence

- [The contract](https://etherscan.io/address/0x01a360392c74b5b8bf4973f438ff3983507a06a2#code) gives the two steps, allocateETH and initiateValidatorsWithDeposits, to one plain account each.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/79589ce2a4e2bcab853db6a6fe0e1f6894637873/validator-withdrawals/first-deposit-mantle-output.txt), the two accounts sent 3,424 of the 3,438 free ETH to the attacker's keys, in lots of 32.
- [The consensus rules](https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md) keep the withdrawal address of a key's first valid deposit; a later one only adds to its balance.

## Reviewer notes

### Mechanism

allocateETH (line 431, allocator only) moves free ETH to the part for deposits. initiateValidatorsWithDeposits (line 465, initiator only) checks the deposit root (line 480) and that the deposit names Mantle's withdrawal address (line 502), then deposits 32 ETH per key (line 527). The beacon chain keeps the address of the first valid deposit for a key, so an attacker who put 1 ETH on each key before gets the 32. The root check stops a rogue node operator, not the forged initiator, who names the root with those deposits in it.

Rating: LOW, one known operator changes a setting. The six-signature Safe that holds the admin role can grant both roles to contracts and revoke the accounts, with no wait; a timelock with a three-day wait holds the admin role too. Both roles only check who calls, so a contract can hold them.

### Checks

- The accounts' calls in the run stand for forged signatures. Each lot takes one new key and 1 ETH, which comes back with it. The beacon chain's part ran with the consensus spec's code, for one key of each call.
- A deposit is 32 ETH, the contract's minimum and maximum. Pausing new keys or setting ETH aside stops the route; both flags are false at the block. Pausing needs the pauser role on the pauser contract `0x29ab878a`: a Safe that acts on three signatures and a plain account that has sent no transaction hold it, and the oracle contract `0x8735049f` can pause all. The six-signature Safe holds the unpauser role.
- The role admin is held by the six-signature Safe `0x4e59e778` and by a timelock with a three-day wait; a Safe that acts on six signatures proposes, executes and cancels its calls. What the Safe's keys can take is on that Safe's own card. ETH paid in by stakers is added to the ETH waiting to be set aside.
- eth_getCode at block 26,740,000: 2,882 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x01a360392c74b5b8bf4973f438ff3983507a06a2
- EIP-1967 admin slot at block 26,740,000: 0xc26016f1166be7b6c5611aab104122e0f6c2ace2
- Sourcify for 0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f: verified, name TransparentUpgradeableProxy
- Sourcify for 0x01a360392c74b5b8bf4973f438ff3983507a06a2: verified, name Staking
- value at block 26,740,000: 3,438.02 ETH + 0 priced tokens = $5,292,790

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-31: found while looking for other pools with the gap of StakeWise's Keeper (#209); judgment written, run on a fork.
- 2027-01-01: #7098: confirmed by a second reader (not the finder): every fact and check re-read at the block; LOW stands.
