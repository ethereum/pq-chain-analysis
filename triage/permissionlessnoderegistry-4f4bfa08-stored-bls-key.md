---
id: permissionlessnoderegistry-4f4bfa08-stored-bls-key
format: 2
title: Stader permissionless node registry cannot match validators to their new keys
status: candidate
severity: LOW
justification: "Queued deposits and withdrawals use the stored key; the Stader timelock can upgrade the registry."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-20
block: 26670009
contract:
  address: "0x4f4bfa0861f62309934a5551e0b2541ee82fdcf1"
  name: "PermissionlessNodeRegistry"
  project: stader
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4f4bfa0861f62309934a5551e0b2541ee82fdcf1#code
  proxy_of: "0xc2c4844b5b27a2395c2f16a07ac7bb2e7e0f07ad"
  copies: 1
  family: 
  upgradeable: "yes"
  admin: "0x67b12264ca3e0037fc7e22f2457b42643a04c86e"
value:
  usd: 4629
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Before the fork, upgrade the registry to key validators by the new format, or have operators register the new keys."
evidence_level: source
checks:
- id: registry-map
  source: "0xc2c4844b5b27a2395c2f16a07ac7bb2e7e0f07ad"
  file: contracts/PermissionlessNodeRegistry.sol
  line: 49
  has: "mapping(bytes => uint256) public override validatorIdByPubkey;"
  says: "the registry maps each 48-byte key to its validator id"
  for: [what, evidence-1]
- id: add-key
  source: "0xc2c4844b5b27a2395c2f16a07ac7bb2e7e0f07ad"
  file: contracts/PermissionlessNodeRegistry.sol
  line: 188
  has: "validatorIdByPubkey[_pubkey[i]] = nextValidatorId;"
  says: "adding a validator key records its 48-byte pubkey in the map"
  for: [what, evidence-1]
- id: ready-report
  source: "0xc2c4844b5b27a2395c2f16a07ac7bb2e7e0f07ad"
  file: contracts/PermissionlessNodeRegistry.sol
  line: 217
  has: "function markValidatorReadyToDeposit("
  says: "the oracle's ready-to-deposit report resolves keys through the map"
  for: [what, evidence-1]
- id: ready-lookup
  source: "0xc2c4844b5b27a2395c2f16a07ac7bb2e7e0f07ad"
  file: contracts/PermissionlessNodeRegistry.sol
  line: 234
  has: "uint256 validatorId = validatorIdByPubkey[_readyToDepositPubkey[i]];"
  says: "a ready-to-deposit key must match the stored key to find its id"
  for: [what, evidence-1]
- id: withdrawn-report
  source: "0xc2c4844b5b27a2395c2f16a07ac7bb2e7e0f07ad"
  file: contracts/PermissionlessNodeRegistry.sol
  line: 275
  has: "function withdrawnValidators(bytes[] calldata _pubkeys) external override {"
  says: "withdrawal reports resolve reported keys through the same map"
  for: [what]
- id: withdrawn-lookup
  source: "0xc2c4844b5b27a2395c2f16a07ac7bb2e7e0f07ad"
  file: contracts/PermissionlessNodeRegistry.sol
  line: 282
  has: "uint256 validatorId = validatorIdByPubkey[_pubkeys[i]];"
  says: "a withdrawn key must match the stored key to find its validator"
  for: [what]
- id: pool-stake
  source: "0x30c2501b3b2031fba3000daa6f8ed0a42fbbb3f0"
  file: contracts/PermissionlessPool.sol
  line: 126
  has: "function stakeUserETHToBeaconChain() external payable override nonReentrant {"
  says: "the pool stakes user ETH for the queued validators"
  for: [what, evidence-2]
- id: pool-deposit
  source: "0x30c2501b3b2031fba3000daa6f8ed0a42fbbb3f0"
  file: contracts/PermissionlessPool.sol
  line: 241
  has: "function fullDepositOnBeaconChain("
  says: "the full deposit reads each queued validator's stored key"
  for: [what, evidence-2]
- id: pool-registry
  source: "0x30c2501b3b2031fba3000daa6f8ed0a42fbbb3f0"
  file: contracts/PermissionlessPool.sol
  line: 250
  has: ").validatorRegistry(_validatorId);"
  says: "the stored validator record supplies the pubkey and signature"
  for: [what, evidence-2]
- id: pool-send
  source: "0x30c2501b3b2031fba3000daa6f8ed0a42fbbb3f0"
  file: contracts/PermissionlessPool.sol
  line: 262
  has: "IDepositContract(_ethDepositContract).deposit{value: _DEPOSIT_SIZE}("
  says: "the pool deposits the stored key"
  for: [what, evidence-2]
- id: timelock-admin
  call: "0x4f4bfa0861f62309934a5551e0b2541ee82fdcf1"
  fn: "hasRole(bytes32,address)(bool)"
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - "0x1112d5c55670cb5144bf36114c20a122908068b9"
  says: "the Stader timelock holds the registry's admin role"
  for: [justification, action]
  is: true
- id: validators
  call: "0x4f4bfa0861f62309934a5551e0b2541ee82fdcf1"
  fn: "nextValidatorId()(uint256)"
  says: "the registry has assigned 3,384 validator ids at the block"
  for: [notes]
  is: 3384
- id: queued
  call: "0x4f4bfa0861f62309934a5551e0b2541ee82fdcf1"
  fn: "nextQueuedValidatorIndex()(uint256)"
  says: "the next queued validator index is 3,370 at the block"
  for: [notes, what]
  is: 3370
- id: active
  call: "0x4f4bfa0861f62309934a5551e0b2541ee82fdcf1"
  fn: "getTotalActiveValidatorCount()(uint256)"
  says: "577 validators are active at the block"
  for: [notes]
  is: 577
- id: spec-fork
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md"
  says: "at the fork each validator takes its registered XMSS key (16 zero bytes and the 32-byte key in the 48-byte field) or exits"
  for: [what, evidence-3]
- id: spec-deposit
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit"
  says: "a deposit naming a BLS key is credited to the key derived from it, and a new validator exits at once"
  for: [what, evidence-3]
- id: project
  source: "0xc2c4844b5b27a2395c2f16a07ac7bb2e7e0f07ad"
  file: contracts/PermissionlessNodeRegistry.sol
  line: 11
  has: "import { IStaderConfig }"
  says: "the verified source names the Stader config contract"
  for: [project]
sources:
- who: "skylenet:T-01a2923c-ffd4-75ad-bc8a-f30acc5776d8"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Stader node registry stores each validator's 48-byte BLS key and maps it to its validator id. Queued full deposits and ready-to-deposit reports use the stored key, so after EIP-8530 a validator's new XMSS key finds no id and a deposit of the stored key reaches only an exited validator.

## Evidence

- The [registry](https://etherscan.io/address/0x4f4bfa0861f62309934a5551e0b2541ee82fdcf1#code) maps each stored 48-byte key to its validator id and resolves ready-to-deposit keys by it.
- The [permissionless pool](https://etherscan.io/address/0xd1a72bd052e0d65b7c26d3dd97a98b74acbbb6c5#code) deposits the stored key of each queued validator.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key or exits, and a [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) naming a BLS key creates a validator that exits at once.

## Reviewer notes

### Mechanism

PermissionlessNodeRegistry.sol 49 holds validatorIdByPubkey (bytes => uint256); addValidatorKeysWithUtilizeSD stores each validator's 48-byte pubkey in validatorRegistry and the map (188). markValidatorReadyToDeposit (217) resolves ready keys through the map (234); withdrawnValidators (275) resolves reported keys the same way (282). PermissionlessPool.stakeUserETHToBeaconChain (PermissionlessPool.sol 126) walks the queued validator ids and fullDepositOnBeaconChain (241) reads the stored pubkey and deposit signature from validatorRegistry(_validatorId) (248-250) and deposits them (262). After the fork a validator's new XMSS key has no entry in the map; the stored key resolves to the validator id, but a deposit naming a BLS key is credited to compute_legacy_xmss_pubkey(key), an unregistered validator exited at the fork or a new one exited at once. nextValidatorId() is 3,384, nextQueuedValidatorIndex() is 3,370 and 577 validators are active at the block. The registry is a TransparentUpgradeableProxy whose admin is 0x67b12264ca3e0037fc7e22f2457b42643a04c86e; the Stader timelock 0x1112D5C55670Cb5144BF36114C20a122908068B9 holds DEFAULT_ADMIN_ROLE (hasRole true) and can upgrade it.

### Checks

- eth_getCode at block 26,670,009: 2,227 bytes
- EIP-1967 implementation slot at block 26,670,009: 0xc2c4844b5b27a2395c2f16a07ac7bb2e7e0f07ad
- EIP-1967 admin slot at block 26,670,009: 0x67b12264ca3e0037fc7e22f2457b42643a04c86e
- Sourcify/Blockscout/Routescan for 0x4f4bfa0861f62309934a5551e0b2541ee82fdcf1: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0xc2c4844b5b27a2395c2f16a07ac7bb2e7e0f07ad: verified, name PermissionlessNodeRegistry
- value at block 26,670,009: 3.00 ETH + 1 priced token = $4,629
- nextValidatorId() at block 26,670,009: 3,384; nextQueuedValidatorIndex() 3,370; getTotalActiveValidatorCount() 577
- hasRole(DEFAULT_ADMIN_ROLE, 0x1112D5C55670Cb5144BF36114C20a122908068B9) at block 26,670,009: true

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: judgment written for issue #3917.

### Questions

- The registry holds ETH and a priced token at the block; whose funds they are is not established.
