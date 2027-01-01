---
id: staderoracle-f64bae65-validator-check-quorum
format: 2
title: "Three forged keys send ETHx stakers' ETH to an attacker's validator"
status: confirmed
severity: LOW
justification: "Free stake is taken after a false report; Stader's manager can replace the reporting accounts by post-quantum contracts."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf64bae65f6f2a5277571143a24faafdfc0c2a737"
  name: "StaderOracle"
  project: stader
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf64bae65f6f2a5277571143a24faafdfc0c2a737#code
  proxy_of: "0x1c43cff3abbdae07e57e03f0bd3dd813f40b4785"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x67b12264ca3e0037fc7e22f2457b42643a04c86e"
value:
  usd: 763040
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Replace the trusted nodes by contracts that check post-quantum signatures, and do the same for operator accounts."
evidence_level: executed
checks:
- id: quorum-src
  source: '0x1c43cff3abbdae07e57e03f0bd3dd813f40b4785'
  file: contracts/StaderOracle.sol
  line: 511
  has: 'submissionCount >= trustedNodesCount / 2 + 1'
  says: "a majority of the trusted nodes decides"
  for: [what, evidence-1]
- id: nodes-count
  call: '0xf64bae65f6f2a5277571143a24faafdfc0c2a737'
  fn: trustedNodesCount()(uint256)
  is: 3
  says: "three trusted nodes, so two decide"
  for: [what, evidence-1]
- id: node-1
  call: '0xf64bae65f6f2a5277571143a24faafdfc0c2a737'
  fn: isTrustedNode(address)(bool)
  args:
  - '0x57ade103aa32756eedcd231353a6236b5ff1ee34'
  is: true
  says: "trusted node 1"
  for: [what, notes]
- id: node-1-key
  code: '0x57ade103aa32756eedcd231353a6236b5ff1ee34'
  is: 'empty'
  says: "it is a plain account, one key"
  for: [what, notes]
- id: node-1-sent
  nonce: '0x57ade103aa32756eedcd231353a6236b5ff1ee34'
  min: 2000
  says: "it has sent transactions, so its public key is known"
  for: [notes]
- id: node-2
  call: '0xf64bae65f6f2a5277571143a24faafdfc0c2a737'
  fn: isTrustedNode(address)(bool)
  args:
  - '0x621c413260b7945cf9bc9d20b4d4050f5610b22d'
  is: true
  says: "trusted node 2"
  for: [what, notes]
- id: node-2-key
  code: '0x621c413260b7945cf9bc9d20b4d4050f5610b22d'
  is: 'empty'
  says: "it is a plain account, one key"
  for: [what, notes]
- id: node-2-sent
  nonce: '0x621c413260b7945cf9bc9d20b4d4050f5610b22d'
  min: 2000
  says: "it has sent transactions, so its public key is known"
  for: [notes]
- id: node-3
  call: '0xf64bae65f6f2a5277571143a24faafdfc0c2a737'
  fn: isTrustedNode(address)(bool)
  args:
  - '0x7ca4125d456017fd994b758a51a8909f0f496f90'
  is: true
  says: "trusted node 3"
  for: [what, notes]
- id: node-3-key
  code: '0x7ca4125d456017fd994b758a51a8909f0f496f90'
  is: 'empty'
  says: "it is a plain account, one key"
  for: [what, notes]
- id: node-3-sent
  nonce: '0x7ca4125d456017fd994b758a51a8909f0f496f90'
  min: 2000
  says: "it has sent transactions, so its public key is known"
  for: [notes]
- id: operator-key
  code: '0xb851788fa34b0d9215f54531061d4e2e06a74aee'
  is: 'empty'
  says: "the operator account of the run is a plain account, one key"
  for: [what, notes]
- id: registry-open
  call: '0xaf42d795a6d279e9dcc19dc0ee1ce3ecd4ecf5dd'
  fn: paused()(bool)
  is: false
  says: "the registry of approved operators takes keys"
  for: [notes]
- id: manager
  source: '0x1c43cff3abbdae07e57e03f0bd3dd813f40b4785'
  file: contracts/StaderOracle.sol
  line: 95
  has: 'function addTrustedNode(address _nodeAddress) external override {'
  says: "Stader's manager adds a trusted node"
  for: [action, justification, notes]
- id: pool
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcf5ea1b38380f6af39068375516daf40ed70d299'
  is: 528371581250854671923
  says: "the pool holds 528 ETH of ETHx stakers"
  for: [whose, notes]
- id: oracle-paused
  call: '0xf64bae65f6f2a5277571143a24faafdfc0c2a737'
  fn: paused()(bool)
  is: false
  says: "the oracle is not paused at the block"
  for: [what, notes]
- id: open-registry-paused
  call: '0x4f4bfa0861f62309934a5551e0b2541ee82fdcf1'
  fn: paused()(bool)
  is: true
  says: "the permissionless registry is paused at the block"
  for: [notes]
- id: queued
  call: '0x09134c643a6b95d342bdaf081fa473338f066572'
  fn: getTotalQueuedValidatorCount()(uint256)
  is: 0
  says: "no key waits in the permissioned pool's line"
  for: [notes]
- id: asked-back
  call: '0x9f0491b32dbce587c50c4c43ab303b06478193a7'
  fn: ethRequestedForWithdraw()(uint256)
  is: 32725479388849480080
  says: "stakers asked back 32.7 ETH of the pool manager's ETH"
  for: [whose, notes]
- id: withdraw-mgr
  call: '0x4abef2263d5a5ed582fc9a9789a41d85b68d69db'
  fn: getUserWithdrawManager()(address)
  is: '0x9f0491b32dbce587c50c4c43ab303b06478193a7'
  says: "the withdraw manager named by StaderConfig"
  for: [whose, notes]
- id: stake-pool-mgr
  call: '0x4abef2263d5a5ed582fc9a9789a41d85b68d69db'
  fn: getStakePoolManager()(address)
  is: '0xcf5ea1b38380f6af39068375516daf40ed70d299'
  says: "the pool manager named by StaderConfig"
  for: [whose, notes]
- id: pool-mgr-impl
  storage: '0xcf5ea1b38380f6af39068375516daf40ed70d299'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000716df97ebc05ccb2745bf04cd67df75cf2d11ee9'
  says: "the pool manager runs the source cited below"
  for: [whose, notes]
- id: pool-mgr-src
  source: '0x716df97ebc05ccb2745bf04cd67df75cf2d11ee9'
  file: contracts/StaderStakePoolsManager.sol
  line: 343
  has: 'ETHx(staderConfig.getETHxToken()).mint(_receiver, _shares);'
  says: "ETH staked into the pool mints ETHx to the depositor"
  for: [whose, notes]
- id: update-frequency
  call: '0xf64bae65f6f2a5277571143a24faafdfc0c2a737'
  fn: updateFrequencyMap(bytes32)(uint256)
  args:
  - '0x6a7b51c29672c0ed412394a3e65ab758361d7c963b8657ce8c1f43dc0770b162'
  is: 2400
  says: "a verification report is due every 2,400 blocks"
  for: [notes]
- id: last-report
  call: '0xf64bae65f6f2a5277571143a24faafdfc0c2a737'
  fn: lastReportingBlockNumberForValidatorVerificationDetailByPoolId(uint8)(uint256)
  args:
  - 2
  is: 26402400
  says: "the last report for the permissioned pool was at block 26,402,400"
  for: [notes]
- id: cooling
  call: '0xf64bae65f6f2a5277571143a24faafdfc0c2a737'
  fn: trustedNodeChangeCoolingPeriod()(uint256)
  is: 0
  says: "a trusted node change waits no cooling period"
  for: [notes]
- id: min-nodes
  call: '0xf64bae65f6f2a5277571143a24faafdfc0c2a737'
  fn: MIN_TRUSTED_NODES()(uint256)
  is: 3
  says: "the trusted node count cannot drop below three"
  for: [notes]
- id: remove-src
  source: '0x1c43cff3abbdae07e57e03f0bd3dd813f40b4785'
  file: contracts/StaderOracle.sol
  line: 113
  has: 'function removeTrustedNode(address _nodeAddress) external override {'
  says: "Stader's manager removes a trusted node"
  for: [action, justification, notes]
- id: remove-guard
  source: '0x1c43cff3abbdae07e57e03f0bd3dd813f40b4785'
  file: contracts/StaderOracle.sol
  line: 122
  has: 'if (trustedNodesCount <= MIN_TRUSTED_NODES) {'
  says: "a trusted node can be removed only while more than three remain"
  for: [action, justification, notes]
- id: manager-role
  call: '0x4abef2263d5a5ed582fc9a9789a41d85b68d69db'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xaf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c'
  - '0xaafb31780e4b9c95bc920e388f4925a874cd07af'
  is: true
  says: "a Safe holds the manager role on StaderConfig"
  for: [action, justification, notes]
- id: manager-safe
  call: '0xaafb31780e4b9c95bc920e388f4925a874cd07af'
  fn: getThreshold()(uint256)
  is: 3
  says: "that Safe acts on three signatures"
  for: [action, justification, notes]
- id: manager-safe-owners
  call: '0xaafb31780e4b9c95bc920e388f4925a874cd07af'
  fn: getOwners()(address[])
  is:
  - '0x1a857396002c84333af5c7f126352e63c22bacc8'
  - '0xe907915e674a347eb60dc0df2bb5a2b650b2cc9d'
  - '0x8fbcde7671c5a667df1373578352be2453e9b911'
  - '0xb859dd2cb50f19a53ad25b279750ba5dec76d306'
  - '0xc6160f5bc3c673ac390f11c492e8ed0d0693579a'
  - '0xdf83e84f1eb00f0230eb912e2ec823c979800b1c'
  says: "the six owners of the manager Safe; three of them make it act"
  for: [action, justification, notes]
- id: config-impl
  storage: '0x4abef2263d5a5ed582fc9a9789a41d85b68d69db'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000808e8783ba7e315517952d195e20bc8edba7da23'
  says: "StaderConfig runs the source cited below"
  for: [action, justification, notes]
- id: manager-src
  source: '0x808e8783ba7e315517952d195e20bc8edba7da23'
  file: contracts/StaderConfig.sol
  line: 535
  has: 'return hasRole(MANAGER, account);'
  says: "the manager role gates adding and removing trusted nodes"
  for: [action, justification, notes]
- id: operator-id
  call: '0xaf42d795a6d279e9dcc19dc0ee1ce3ecd4ecf5dd'
  fn: operatorIDByAddress(address)(uint256)
  args:
  - '0xb851788fa34b0d9215f54531061d4e2e06a74aee'
  is: 2
  says: "the operator account of the run is operator 2 of the permissioned registry"
  for: [notes]
- id: operator-active
  call: '0xaf42d795a6d279e9dcc19dc0ee1ce3ecd4ecf5dd'
  data: '0xc8a00e7a0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000b851788fa34b0d9215f54531061d4e2e06a74aee000000000000000000000000b851788fa34b0d9215f54531061d4e2e06a74aee00000000000000000000000000000000000000000000000000000000000000065374616b696e0000000000000000000000000000000000000000000000000000'
  says: "the operator is active in the permissioned registry"
  for: [notes]
- id: operator-keys
  call: '0xaf42d795a6d279e9dcc19dc0ee1ce3ecd4ecf5dd'
  fn: getOperatorTotalKeys(uint256)(uint256)
  args:
  - 2
  is: 600
  says: "the operator has 600 keys"
  for: [notes]
- id: operator-queued
  call: '0xaf42d795a6d279e9dcc19dc0ee1ce3ecd4ecf5dd'
  fn: nextQueuedValidatorIndexByOperatorId(uint256)(uint256)
  args:
  - 2
  is: 600
  says: "all 600 keys of the operator were queued, so none waits in line"
  for: [notes]
- id: operator-limit
  call: '0xaf42d795a6d279e9dcc19dc0ee1ce3ecd4ecf5dd'
  fn: inputKeyCountLimit()(uint16)
  is: 50
  says: "a call lists at most 50 keys"
  for: [notes]
- id: team
  source: '0x1c43cff3abbdae07e57e03f0bd3dd813f40b4785'
  file: contracts/StaderOracle.sol
  line: 14
  has: 'IStaderOracle'
  says: "the verified source names Stader"
  for: [project]
- id: spec-rule
  ref: 'https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md'
  says: "a deposit for a validator key that is already registered only raises its balance"
  for: [what, evidence-3, notes]
- id: run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6f831973390f9359d788af5e803650464a0c299e/validator-withdrawals/first-deposit-stader-output.txt'
  says: "on a fork, an operator and two trusted nodes send 32 ETH to a key an attacker registered first; strangers can't"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim matches the source and the node at block 26,740,000: two of three trusted nodes decide, the operator is active, 496 ETH is free, and the manager Safe of three of six can replace nodes."
  claims: "f6dcd18b9053886d85cadf4b536acbff86374f54402c1d647b505e5f2e248331"
related: []
---

## What happens

Stader first puts 1 ETH of its stakers on a validator key and adds 31 once two of three accounts report here that nobody else registered it first. An attacker who forges two of them and an operator's account has the operator list a key he registered first, reports it as fine, and gets the ETH.

## Evidence

- [The contract](https://etherscan.io/address/0x1c43cff3abbdae07e57e03f0bd3dd813f40b4785#code) acts on a report as soon as a majority of its trusted nodes, two of three, sent the same one.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/6f831973390f9359d788af5e803650464a0c299e/validator-withdrawals/first-deposit-stader-output.txt), a forged operator and two forged nodes got 32 ETH of the pool onto a key the attacker had registered first.
- [The consensus rules](https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md) keep the withdrawal address of a key's first valid deposit; a later one only adds to its balance.

## Reviewer notes

### Mechanism

submitValidatorVerificationDetail (line 463) counts equal reports and, at a majority (line 511), tells the operators' registry which keys are ready; the pool then deposits the remaining 31 ETH on them. Nothing on chain compares the withdrawal address. A key gets there when an approved operator lists it and a stranger's call has the pool stake the first ETH.

Rating: LOW, one known operator changes a setting: Stader's manager adds and removes trusted nodes (lines 95 and 113). The count cannot drop below three, so a replacement adds the new node first. The manager role is held by a Safe that acts on three of six signatures. The check is only who calls, so contracts work as nodes, once they are the majority.

### Checks

- The permissionless registry is paused at the block; the approved-operators registry takes keys, and no key waits in the permissioned pool's line, so the run lists one through an approved operator's account. The operator is active in the permissioned registry, id 2, with 600 keys and room for 50 a call.
- The oracle is not paused. Two of its three trusted nodes decide a report; a report is due every 2,400 blocks and the last for the permissioned pool was at block 26,402,400.
- `value.usd` is the ETH free for validators at the block: 528.4 ETH held in the pool manager `0xcf5ea1b3`, less 32.7 that stakers asked back through the withdraw manager `0x9f0491b3`. Deposits into the manager mint ETHx to the depositor.
- Stader's manager can add a trusted node and remove one while more than three remain; the count is three at the block, so a replacement adds first, and a node change waits no cooling period. The manager role is held by a Safe that acts on three of six signatures.
- The calls in the run stand for forged keys. The beacon chain's part ran with the consensus spec's code.
- eth_getCode at block 26,740,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x1c43cff3abbdae07e57e03f0bd3dd813f40b4785
- EIP-1967 admin slot at block 26,740,000: 0x67b12264ca3e0037fc7e22f2457b42643a04c86e
- Sourcify for 0xf64bae65f6f2a5277571143a24faafdfc0c2a737: verified, name TransparentUpgradeableProxy
- Sourcify for 0x1c43cff3abbdae07e57e03f0bd3dd813f40b4785: verified, name StaderOracle
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-31: found while looking for other pools with the gap of StakeWise's Keeper (#209); judgment written, run on a fork.
- 2027-01-01: #7098: confirmed by a second reader (not the finder): every fact and check re-read at the block; LOW stands.
