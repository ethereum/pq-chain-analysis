---
id: staking-e3cbd06d-validator-keys
format: 2
title: "Two forged operator keys send mETH stakers' ETH to an attacker's validators"
status: candidate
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
  says: "Mantle's Safe holds the admin role for both roles"
  for: [action, justification, notes]
- id: role-safe
  call: '0x4e59e778a0fb77fbb305637435c62faed9aed40f'
  fn: getThreshold()(uint256)
  is: 6
  says: "that Safe acts on six signatures"
  for: [notes]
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
reviews: []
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

Rating: LOW, one known operator changes a setting. The Safe that is the role admin can grant both roles to contracts and revoke the accounts, with no wait. Both roles only check who calls, so a contract can hold them.

### Checks

- The accounts' calls in the run stand for forged signatures. Each lot takes one new key and 1 ETH, which comes back with it. The beacon chain's part ran with the consensus spec's code, for one key of each call.
- A pause of deposits (`isInitiateValidatorsPaused`) stops the route; who can set it wasn't read.
- What six forged keys of the admin Safe can take is on that Safe's own card.
- eth_getCode at block 26,740,000: 2,882 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x01a360392c74b5b8bf4973f438ff3983507a06a2
- EIP-1967 admin slot at block 26,740,000: 0xc26016f1166be7b6c5611aab104122e0f6c2ace2
- Sourcify for 0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f: verified, name TransparentUpgradeableProxy
- Sourcify for 0x01a360392c74b5b8bf4973f438ff3983507a06a2: verified, name Staking
- value at block 26,740,000: 3,438.02 ETH + 0 priced tokens = $5,292,790

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-31: found while looking for other pools with the gap of StakeWise's Keeper (#209); judgment written, run on a fork.
