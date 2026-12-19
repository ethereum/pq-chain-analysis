---
id: ethvault-e6d8d8ac-stored-bls-key
format: 2
title: StakeWise vault cannot top up its validators once their keys turn post-quantum
status: candidate
severity: LOW
justification: Top-ups check a stored BLS key no live validator has after the fork; the vault's admin can upgrade.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe6d8d8ac54461b1c5ed15740eee322043f696c08"
  name: "EthVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe6d8d8ac54461b1c5ed15740eee322043f696c08#code
  proxy_of: "0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc"
  copies: 30
  family: '0xe6381554eb02cdb8fa2814920f1af952ed1580d43877f357045910fbad0ea20f'
  upgradeable: "yes"
  admin:
value:
  usd: 3911348
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade to an implementation that tracks validators by their new keys, and register those keys before topping up.
evidence_level: source
checks:
- id: tracked-map
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/modules/VaultValidators.sol
  line: 61
  has: 'mapping(bytes32 publicKeyHash => bool isRegistered) public override v2Validators;'
  says: the vault tracks its validators by the hash of their keys
  for:
  - what
- id: register-key
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/libraries/ValidatorUtils.sol
  line: 165
  has: 'v2Validators[keccak256(valDeposit.publicKey)] = true;'
  says: registration records the 48-byte key of each new validator
  for:
  - what
  - evidence-1
- id: key-48
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/libraries/ValidatorUtils.sol
  line: 75
  has: 'validatorDeposit.publicKey = validator[:48];'
  says: the key is the deposit's 48-byte public key field
  for:
  - what
- id: topup-check
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/libraries/ValidatorUtils.sol
  line: 139
  has: 'if (!v2Validators[keccak256(valDeposit.publicKey)]) {'
  says: a top-up must name a key the vault recorded
  for:
  - what
  - evidence-1
- id: fund
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/modules/VaultValidators.sol
  line: 121
  has: 'function fundValidators(bytes calldata validators, bytes calldata validatorsManagerSignature) external override {'
  says: fundValidators is the top-up path
  for:
  - what
- id: admin-upgrade
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/modules/VaultVersion.sol
  line: 34
  has: '_checkAdmin();'
  says: the vault's admin can upgrade it to a registered implementation
  for:
  - justification
  - action
- id: implementation-slot
  storage: '0xe6d8d8ac54461b1c5ed15740eee322043f696c08'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  says: the vault runs this EthVault implementation
  for:
  - proxy_of
- id: admin
  call: '0xe6d8d8ac54461b1c5ed15740eee322043f696c08'
  fn: admin()(address)
  is: '0xa54fbd150518b6131e15b1514466d89d08bdd54c'
  says: the vault's admin
  for:
  - admin
  - justification
- id: total-assets
  call: '0xe6d8d8ac54461b1c5ed15740eee322043f696c08'
  fn: totalAssets()(uint256)
  is: 58576315452819000000000
  says: the vault accounts for 58,576 ETH of staked and held assets
  for:
  - notes
- id: spec-fork
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md
  says: at the fork each validator takes its registered XMSS key, and each validator without a registration is exited
  for:
  - evidence-2
  - what
- id: spec-deposit
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit
  says: a deposit naming a BLS key goes to the validator keyed by its hash, and a new validator from a BLS key is exited at once
  for:
  - evidence-3
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This StakeWise vault records each validator's 48-byte BLS key and tops a validator up only if the deposit names a recorded key. At EIP-8530's fork every validator that stays active takes a new XMSS key, so a top-up with the stored key funds no live validator, and one with the new key is refused.

## Evidence

- The [vault](https://etherscan.io/address/0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc#code) records registered keys and refuses a top-up whose key it did not record.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key, and one without a registration is exited.
- A [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) that names a BLS key goes to the exited validator keyed by its hash, or makes a new one that exits at once.

## Reviewer notes

### Mechanism

registerValidators marks keccak256 of each V2 validator's 48-byte key in v2Validators (ValidatorUtils.sol 165; key taken from validator[:48], line 75). fundValidators (VaultValidators.sol 121) calls getValidatorDeposits with isTopUp, which reverts unless v2Validators holds keccak256 of the deposit's key (line 139). Under the pq fork every registered validator takes its XMSS key and every unregistered one is exited; a deposit naming a BLS key is credited to compute_legacy_xmss_pubkey(key), which after the fork is an exited validator or a new legacy validator exited at once. So the stored key no longer reaches a live validator, and the new key (16 zero bytes and the XMSS key in the 48-byte field) fails the check. The ETH of such a top-up returns to the vault's withdrawal credentials after the exit delay; nothing is lost, but top-ups stop. consolidateValidators applies the same check to a target unless the oracles approve it. The vault's admin can upgrade it (VaultVersion.sol 33-42) to an implementation that StakeWise registers.

### Checks

- eth_getCode at block 26,660,000: 130 bytes
- EIP-1967 implementation slot at block 26,660,000: 0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,660,000: no answer
- the verified source of 0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc can upgrade: _authorizeUpgrade in VaultVersion does not always revert
- Sourcify/Blockscout/Routescan for 0xe6d8d8ac54461b1c5ed15740eee322043f696c08: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc: verified, name EthVault
- value at block 26,660,000: 2,608.61 ETH + 2 priced tokens = $3,911,348
- Copies: XATU traces show 30 vault proxies delegatecalling implementation 0x927a83c6 in the million blocks to 26,660,000, all pointing at it at the block; this card is the largest (58,576 ETH totalAssets), the family is the implementation's code hash. Other StakeWise vault types (EthPrivVault 0xd2037ca7, EthGenesisVault 0xf113bfd6, EthFoxVault 0xaeae7d60) share ValidatorUtils and are not read here.
- Read the verified source on Etherscan. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judgment written for issue #3679.
