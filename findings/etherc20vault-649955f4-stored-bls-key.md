---
id: etherc20vault-649955f4-stored-bls-key
format: 2
title: StakeWise ERC-20 vault cannot top up its validators once keys turn post-quantum
status: confirmed
severity: LOW
justification: "Top-ups need a recorded key, and none is live after the fork; an approved consolidation or an upgrade records new ones."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-20
block: 26670009
contract:
  address: "0x649955f4189c3921df60e25f58cb1e81070fedb0"
  name: "EthErc20Vault"
  project: stakewise
  label:
  code: verified
  code_url: https://etherscan.io/address/0x649955f4189c3921df60e25f58cb1e81070fedb0#code
  proxy_of: "0x36f3584391023a566fc1394a6aa5ff2975a8abf7"
  copies: 17
  family: "0xaa2d30464c89b6d624d63002ccf044ea4a06c81030b99601f3859a49d8491959"
  upgradeable: "yes"
  admin: "0x50c2a3802dad228567d736094ffc5a273e9f7ab5"
value:
  usd: 1276
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Record each validator's new key, by an oracle-approved consolidation or an upgrade, before topping it up after the fork."
evidence_level: source
checks:
- id: tracked-map
  source: "0x36f3584391023a566fc1394a6aa5ff2975a8abf7"
  file: contracts/vaults/modules/VaultValidators.sol
  line: 61
  has: "mapping(bytes32 publicKeyHash => bool isRegistered) public override v2Validators;"
  says: "the vault tracks its validators by the hash of their keys"
  for: [what]
- id: register-key
  source: "0x36f3584391023a566fc1394a6aa5ff2975a8abf7"
  file: contracts/libraries/ValidatorUtils.sol
  line: 165
  has: "v2Validators[keccak256(valDeposit.publicKey)] = true;"
  says: "registration records the 48-byte key of each new validator"
  for: [what, evidence-1]
- id: key-48
  source: "0x36f3584391023a566fc1394a6aa5ff2975a8abf7"
  file: contracts/libraries/ValidatorUtils.sol
  line: 75
  has: "validatorDeposit.publicKey = validator[:48];"
  says: "the key is the deposit's 48-byte public key field"
  for: [what]
- id: topup-check
  source: "0x36f3584391023a566fc1394a6aa5ff2975a8abf7"
  file: contracts/libraries/ValidatorUtils.sol
  line: 139
  has: "if (!v2Validators[keccak256(valDeposit.publicKey)]) {"
  says: "a top-up must name a key the vault recorded"
  for: [what, evidence-1]
- id: fund
  source: "0x36f3584391023a566fc1394a6aa5ff2975a8abf7"
  file: contracts/vaults/modules/VaultValidators.sol
  line: 121
  has: "function fundValidators(bytes calldata validators, bytes calldata validatorsManagerSignature) external override {"
  says: "fundValidators is the top-up path"
  for: [what]
- id: admin-upgrade
  source: "0x36f3584391023a566fc1394a6aa5ff2975a8abf7"
  file: contracts/vaults/modules/VaultVersion.sol
  line: 34
  has: "_checkAdmin();"
  says: "the vault's admin authorizes an upgrade"
  for: [justification, action]
- id: upgrade-registered
  source: "0x36f3584391023a566fc1394a6aa5ff2975a8abf7"
  file: contracts/vaults/modules/VaultVersion.sol
  line: 39
  has: "IVaultsRegistry(_vaultsRegistry).vaultImpls(newImplementation)"
  says: "an upgrade must name an implementation registered in the VaultsRegistry"
  for: [justification, action]
- id: consolidate-approved
  source: "0x36f3584391023a566fc1394a6aa5ff2975a8abf7"
  file: contracts/vaults/modules/VaultValidators.sol
  lines: [165, 168]
  has: "consolidationsApproved = true;"
  says: "with the oracles' signatures, the validators manager's consolidation counts as approved"
  for: [justification, action, notes]
- id: consolidate-records
  source: "0x36f3584391023a566fc1394a6aa5ff2975a8abf7"
  file: contracts/libraries/ValidatorUtils.sol
  lines: [274, 275]
  has: "v2Validators[destPubKeyHash] = true;"
  says: "an approved consolidation records its destination key"
  for: [justification, action, notes]
- id: admin
  call: "0x649955f4189c3921df60e25f58cb1e81070fedb0"
  fn: "admin()(address)"
  says: "the vault's admin"
  for: [admin, justification, action]
  is: "0x50c2a3802dad228567d736094ffc5a273e9f7ab5"
- id: total-assets
  call: "0x649955f4189c3921df60e25f58cb1e81070fedb0"
  fn: "totalAssets()(uint256)"
  says: "the vault accounts for 240.37 ETH of staked and held assets"
  for: [notes]
  is: 240370179769969969523
- id: whose-deposit
  source: "0x36f3584391023a566fc1394a6aa5ff2975a8abf7"
  file: contracts/vaults/modules/VaultEnterExit.sol
  line: 140
  has: "_mintShares(to, shares);"
  says: "a deposit mints the depositor shares in the vault's assets"
  for: [whose]
- id: whose-exit
  source: "0x36f3584391023a566fc1394a6aa5ff2975a8abf7"
  file: contracts/vaults/modules/VaultEnterExit.sol
  line: 43
  has: "function enterExitQueue(uint256 shares, address receiver)"
  says: "a shareholder takes assets back through the exit queue"
  for: [whose]
- id: whose-fee
  source: "0x36f3584391023a566fc1394a6aa5ff2975a8abf7"
  file: contracts/vaults/modules/VaultState.sol
  line: 198
  has: "_mintShares(_feeRecipient, feeRecipientShares);"
  says: "the operator's fee is minted as shares of the same assets"
  for: [whose]
- id: spec-fork
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md"
  says: "at the fork each validator takes its registered XMSS key (16 zero bytes and the 32-byte key in the 48-byte field) or exits"
  for: [what, evidence-2]
- id: spec-deposit
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit"
  says: "a deposit naming a BLS key goes to the validator keyed by its hash and a new one exits at once"
  for: [what, evidence-3]
- id: team
  source: "0x36f3584391023a566fc1394a6aa5ff2975a8abf7"
  file: contracts/vaults/ethereum/EthErc20Vault.sol
  line: 26
  has: "@author StakeWise"
  says: "the verified source names StakeWise as its author"
  for: [project]
- id: implementation-slot
  storage: "0x649955f4189c3921df60e25f58cb1e81070fedb0"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000036f3584391023a566fc1394a6aa5ff2975a8abf7"
  says: "the vault runs this EthErc20Vault implementation"
  for: [proxy_of]
- id: withdraw-passthrough
  source: "0x36f3584391023a566fc1394a6aa5ff2975a8abf7"
  file: contracts/libraries/ValidatorUtils.sol
  line: 205
  has: "Address.functionCallWithValue(validatorsWithdrawals, validator, feePaid);"
  says: "withdrawValidators sends each validator's calldata bytes to the withdrawal contract"
  for: [notes]
sources:
- who: "skylenet:T-01a292b8-153d-710c-aba1-a993900a1b3e"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: top-ups need v2Validators[keccak256(key)] (ValidatorUtils.sol 139); approved consolidation records new keys (274-275); admin upgrade (VaultVersion.sol 34): PQ-25, LOW"
  claims: "435832833c6ffc93fb43f8cddfb2f9509382f85fc0ffdc5baa19f8ca166b9ac9"
related: []
---

## What happens

This StakeWise ERC-20 vault records each validator's 48-byte BLS key and tops it up only if the deposit names a recorded key. At EIP-8530's fork every validator takes a new XMSS key or exits, so a top-up with the stored key funds no live validator and one with the new key is refused.

## Evidence

- The [vault](https://etherscan.io/address/0x649955f4189c3921df60e25f58cb1e81070fedb0#code) records registered keys and refuses a top-up whose key it did not record.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key, or exits without one.
- A [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) that names a BLS key goes to the exited validator keyed by its hash, or creates one that exits at once.

## Reviewer notes

### Mechanism

registerValidators marks keccak256 of each V2 validator's 48-byte key in v2Validators (VaultValidators.sol 61; key validator[:48], ValidatorUtils.sol 75, set at 165). fundValidators (VaultValidators.sol 121) calls getValidatorDeposits with isTopUp, which reverts unless v2Validators holds keccak256 of the deposit's key (ValidatorUtils.sol 139). Under the pq fork every registered validator takes its XMSS key and every unregistered one is exited; a deposit naming a BLS key is credited to compute_legacy_xmss_pubkey(key), an exited validator or one that exits at once. So the stored key no longer reaches a live validator and the new key (16 zero bytes and the XMSS key in the 48-byte field) fails the check. consolidateValidators (VaultValidators.sol 153-173) refuses an unrecorded destination key unless the oracles approve, and then records it (ValidatorUtils.sol 274-277): with the oracles' signatures the validators manager can record each new key without an upgrade. The vault's admin (admin() 0x50c2a3802dad228567d736094ffc5a273e9f7ab5) can upgrade it (VaultVersion.sol 33-43). The vault accounts for 240.37 ETH of staked and held assets (totalAssets); deposits are the users', and the operator's fee is minted as shares of the same assets. The withdrawal path (withdrawValidators, VaultValidators.sol 139-150; ValidatorUtils.sol 185-205) takes keys from the validators manager's signed calldata and passes them on, so it does not read the stored map.

### Checks

- eth_getCode at block 26,670,009: 130 bytes
- EIP-1967 implementation slot at block 26,670,009: 0x36f3584391023a566fc1394a6aa5ff2975a8abf7
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,670,009: no answer
- the verified source of 0x36f3584391023a566fc1394a6aa5ff2975a8abf7 can upgrade: _authorizeUpgrade in VaultVersion does not always revert
- Sourcify/Blockscout/Routescan for 0x649955f4189c3921df60e25f58cb1e81070fedb0: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0x36f3584391023a566fc1394a6aa5ff2975a8abf7: verified, name EthErc20Vault
- value at block 26,670,009: 0.83 ETH + 1 priced token = $1,276
- admin() at block 26,670,009: 0x50c2a3802dad228567d736094ffc5a273e9f7ab5
- totalAssets() at block 26,670,009: 240.370180 ETH; validatorsManager() 0xa6d1900923d657080487de615a19df283f0ae98d
- copies: 17 proxies emitted Upgraded(0x36f3584391023a566fc1394a6aa5ff2975a8abf7) by block 26,670,009; all 17 EIP-1967 implementation slots read 0x36f3584391023a566fc1394a6aa5ff2975a8abf7 at the block
- EIP-8530 at ethereum/EIPs 94433ac7 and consensus-specs 901d0903.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: judgment written for issue #3953.
- 2026-12-20: copies settled to 17 from the EIP-1967 implementation slots of the 17 proxies that emitted Upgraded to 0x36f35843 at the block, all 17 still pointing at it.
- 2026-12-20: #4069: confirmed; LOW holds.
