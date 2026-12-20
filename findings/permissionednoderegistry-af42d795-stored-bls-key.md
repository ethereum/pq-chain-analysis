---
id: permissionednoderegistry-af42d795-stored-bls-key
format: 2
title: Stader permissioned node registry cannot match validators to their new keys
status: confirmed
severity: LOW
justification: "Deposits and withdrawals look validators up by their stored key; the Stader timelock can upgrade the registry."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-20
block: 26670009
contract:
  address: "0xaf42d795a6d279e9dcc19dc0ee1ce3ecd4ecf5dd"
  name: "PermissionedNodeRegistry"
  project: stader
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaf42d795a6d279e9dcc19dc0ee1ce3ecd4ecf5dd#code
  proxy_of: "0x549cfb2ebbb21c20e1c35bf3b944cc76d13177b9"
  copies: 1
  family: 
  upgradeable: "yes"
  admin: "0x67b12264ca3e0037fc7e22f2457b42643a04c86e"
value:
  usd: 0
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
  source: "0x549cfb2ebbb21c20e1c35bf3b944cc76d13177b9"
  file: contracts/PermissionedNodeRegistry.sol
  line: 47
  has: "mapping(bytes => uint256) public override validatorIdByPubkey;"
  says: "the registry maps each 48-byte key to its validator id"
  for: [what, evidence-1]
- id: add-key
  source: "0x549cfb2ebbb21c20e1c35bf3b944cc76d13177b9"
  file: contracts/PermissionedNodeRegistry.sol
  line: 171
  has: "validatorIdByPubkey[_pubkey[i]] = nextValidatorId;"
  says: "adding a validator key records its 48-byte pubkey in the map"
  for: [what, evidence-1]
- id: only-pre-deposit
  source: "0x549cfb2ebbb21c20e1c35bf3b944cc76d13177b9"
  file: contracts/PermissionedNodeRegistry.sol
  line: 667
  has: "function onlyPreDepositValidator(bytes calldata _pubkey) external view override {"
  says: "the pool's check looks a pre-deposit validator up by key"
  for: [what, evidence-2]
- id: ready-report
  source: "0x549cfb2ebbb21c20e1c35bf3b944cc76d13177b9"
  file: contracts/PermissionedNodeRegistry.sol
  line: 248
  has: "function markValidatorReadyToDeposit("
  says: "the oracle's ready-to-deposit report resolves keys through the map"
  for: [what]
- id: ready-lookup
  source: "0x549cfb2ebbb21c20e1c35bf3b944cc76d13177b9"
  file: contracts/PermissionedNodeRegistry.sol
  line: 267
  has: "uint256 validatorId = validatorIdByPubkey[_frontRunPubkey[i]];"
  says: "reported keys are resolved by the stored key map"
  for: [what]
- id: withdrawn-report
  source: "0x549cfb2ebbb21c20e1c35bf3b944cc76d13177b9"
  file: contracts/PermissionedNodeRegistry.sol
  line: 305
  has: "function withdrawnValidators(bytes[] calldata _pubkeys) external override {"
  says: "withdrawal reports resolve reported keys through the same map"
  for: [what]
- id: withdrawn-lookup
  source: "0x549cfb2ebbb21c20e1c35bf3b944cc76d13177b9"
  file: contracts/PermissionedNodeRegistry.sol
  line: 312
  has: "uint256 validatorId = validatorIdByPubkey[_pubkeys[i]];"
  says: "a withdrawn key must match the stored key to find its validator"
  for: [what]
- id: pool-deposit
  source: "0xf393d241258164e9779972447284fc4d47c3b4d1"
  file: contracts/PermissionedPool.sol
  line: 126
  has: "function fullDepositOnBeaconChain(bytes[] calldata _pubkey) external nonReentrant {"
  says: "the pool's full deposit takes the key and resolves its validator id"
  for: [what, evidence-2]
- id: pool-check
  source: "0xf393d241258164e9779972447284fc4d47c3b4d1"
  file: contracts/PermissionedPool.sol
  lines: [135, 136]
  has: "onlyPreDepositValidator(_pubkey[i]); uint256 validatorId = INodeRegistry(nodeRegistryAddress).validatorIdByPubkey(_pubkey[i]);"
  says: "the pool requires the pre-deposit state and id found by the passed key"
  for: [what, evidence-2]
- id: pool-send
  source: "0xf393d241258164e9779972447284fc4d47c3b4d1"
  file: contracts/PermissionedPool.sol
  line: 152
  has: "IDepositContract(ethDepositContract).deposit{value: fullDepositSize}("
  says: "the pool deposits the key it was given"
  for: [what]
- id: timelock-admin
  call: "0xaf42d795a6d279e9dcc19dc0ee1ce3ecd4ecf5dd"
  fn: "hasRole(bytes32,address)(bool)"
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - "0x1112d5c55670cb5144bf36114c20a122908068b9"
  says: "the Stader timelock holds the registry's admin role"
  for: [justification, action]
  is: true
- id: validators
  call: "0xaf42d795a6d279e9dcc19dc0ee1ce3ecd4ecf5dd"
  fn: "nextValidatorId()(uint256)"
  says: "the registry has assigned 5,075 validator ids at the block"
  for: [notes]
  is: 5075
- id: active
  call: "0xaf42d795a6d279e9dcc19dc0ee1ce3ecd4ecf5dd"
  fn: "getTotalActiveValidatorCount()(uint256)"
  says: "735 validators are active at the block"
  for: [notes]
  is: 735
- id: spec-fork
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md"
  says: "at the fork each validator takes its registered XMSS key (16 zero bytes and the 32-byte key in the 48-byte field) or exits"
  for: [what, evidence-3]
- id: spec-deposit
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit"
  says: "a deposit naming a BLS key is credited to the key derived from it, and a new validator exits at once"
  for: [what, evidence-3]
- id: project
  source: "0x549cfb2ebbb21c20e1c35bf3b944cc76d13177b9"
  file: contracts/PermissionedNodeRegistry.sol
  line: 12
  has: "import { IStaderConfig }"
  says: "the verified source names the Stader config contract"
  for: [project]
sources:
- who: "skylenet:T-01a2923c-ffd4-75ad-bc8a-f30acc5776d8"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the contract gates a deposit or top-up on a stored 48-byte BLS key, which EIP-8530 replaces at its fork; every fact and check re-ran ok on the node; LOW per the protocol-change rubric, since an upgrade or an operator key replacement fixes it; no duplicate card for this address and pattern"
  claims: "f57f3f4f0d56068b2bee48c634ebdb543b61de0fd01a5ebdcddd460ea5005d02"
related: []
---

## What happens

This Stader registry stores each validator's 48-byte BLS key and maps it to its validator id. Full deposits, ready-to-deposit reports and withdrawal reports look validators up by that key, so after EIP-8530 a new XMSS key finds no id and a deposit of the stored key reaches only an exited validator.

## Evidence

- The [registry](https://etherscan.io/address/0xaf42d795a6d279e9dcc19dc0ee1ce3ecd4ecf5dd#code) maps each stored 48-byte key to its validator id and resolves full deposits by it.
- The [permissioned pool](https://etherscan.io/address/0x09134c643a6b95d342bdaf081fa473338f066572#code) resolves a pre-deposit validator through that map and deposits its stored signature.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key or exits, and a [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) naming a BLS key creates a validator that exits at once.

## Reviewer notes

### Mechanism

PermissionedNodeRegistry.sol 47 holds validatorIdByPubkey (bytes => uint256); addValidatorKeys stores each validator's 48-byte pubkey in validatorRegistry and the map (171). markValidatorReadyToDeposit (248) resolves ready pubkeys through the map (267) and calls PermissionedPool.fullDepositOnBeaconChain (PermissionedPool.sol 126), which requires onlyPreDepositValidator(_pubkey[i]) (135; registry 667-670) and validatorIdByPubkey(_pubkey[i]) (136), then deposits _pubkey[i] with the stored signature (152). withdrawnValidators (305) resolves reported keys through the map (312). After the fork a validator's new XMSS key has no entry in the map; the stored key resolves to the validator id, but a deposit naming a BLS key is credited to compute_legacy_xmss_pubkey(key), an unregistered validator exited at the fork or a new one exited at once. The registry is a TransparentUpgradeableProxy whose admin is 0x67b12264ca3e0037fc7e22f2457b42643a04c86e; the Stader timelock 0x1112D5C55670Cb5144BF36114C20a122908068B9 holds DEFAULT_ADMIN_ROLE (hasRole true) and can upgrade it. nextValidatorId() is 5,075 and 735 validators are active at the block.

### Checks

- eth_getCode at block 26,670,009: 2,227 bytes
- EIP-1967 implementation slot at block 26,670,009: 0x549cfb2ebbb21c20e1c35bf3b944cc76d13177b9
- EIP-1967 admin slot at block 26,670,009: 0x67b12264ca3e0037fc7e22f2457b42643a04c86e
- Sourcify/Blockscout/Routescan for 0xaf42d795a6d279e9dcc19dc0ee1ce3ecd4ecf5dd: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0x549cfb2ebbb21c20e1c35bf3b944cc76d13177b9: verified, name PermissionedNodeRegistry
- value at block 26,670,009: 0.00 ETH + 0 priced tokens = $0
- nextValidatorId() at block 26,670,009: 5,075; getTotalActiveValidatorCount() 735
- hasRole(DEFAULT_ADMIN_ROLE, 0x1112D5C55670Cb5144BF36114C20a122908068B9) at block 26,670,009: true

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: judgment written for issue #3917.
- 2026-12-20: confirmed by a second reader (#3950): every fact and check re-read on a node; LOW holds (an upgrade or a key replacement fixes it).
