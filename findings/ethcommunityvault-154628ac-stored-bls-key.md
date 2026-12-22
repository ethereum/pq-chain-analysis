---
id: ethcommunityvault-154628ac-stored-bls-key
format: 2
title: StakeWise community vault cannot top up validators once keys turn post-quantum
status: confirmed
severity: LOW
justification: "Top-ups need a recorded key, and none is live after the fork; an approved consolidation or an upgrade records new ones."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-20
block: 26670009
contract:
  address: "0x154628ac72533aad39abdcae2055dced0b4eef4d"
  name: "EthCommunityVault"
  project: stakewise
  label:
  code: verified
  code_url: https://etherscan.io/address/0x154628ac72533aad39abdcae2055dced0b4eef4d#code
  proxy_of: "0x90e4ddfd84127a147932c0d5926b26e5e28a1404"
  copies: 1
  family: 
  upgradeable: "yes"
  admin: "0x144a98cb1cdbb23610501fe6108858d9b7d24934"
value:
  usd: 0
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Record each validator's new key, by an oracle-approved consolidation or an upgrade, before topping it up after the fork."
evidence_level: source
checks:
- id: tracked-map
  source: "0x90e4ddfd84127a147932c0d5926b26e5e28a1404"
  file: contracts/vaults/modules/VaultValidators.sol
  line: 61
  has: "mapping(bytes32 publicKeyHash => bool isRegistered) public override v2Validators;"
  says: "the vault tracks its validators by the hash of their keys"
  for: [what]
- id: topup-check
  source: "0x90e4ddfd84127a147932c0d5926b26e5e28a1404"
  file: contracts/libraries/ValidatorUtils.sol
  line: 139
  has: "if (!v2Validators[keccak256(valDeposit.publicKey)]) {"
  says: "a top-up must name a key the vault recorded"
  for: [what, evidence-1]
- id: fund
  source: "0x90e4ddfd84127a147932c0d5926b26e5e28a1404"
  file: contracts/vaults/modules/VaultValidators.sol
  line: 119
  has: "function fundValidators(bytes calldata validators, bytes calldata validatorsManagerSignature) external override {"
  says: "fundValidators is the top-up path"
  for: [what]
- id: admin-upgrade
  source: "0x90e4ddfd84127a147932c0d5926b26e5e28a1404"
  file: contracts/vaults/modules/VaultVersion.sol
  line: 34
  has: "_checkAdmin();"
  says: "the vault's admin can upgrade it to a registered implementation"
  for: [justification, action]
- id: consolidate-records
  source: "0x90e4ddfd84127a147932c0d5926b26e5e28a1404"
  file: contracts/libraries/ValidatorUtils.sol
  lines: [274, 275]
  has: "v2Validators[destPubKeyHash] = true;"
  says: "an approved consolidation records its destination key"
  for: [justification, action, notes]
- id: admin
  call: "0x154628ac72533aad39abdcae2055dced0b4eef4d"
  fn: "admin()(address)"
  says: "the vault's admin"
  for: [admin, justification, action]
  is: "0x144a98cb1cdbb23610501fe6108858d9b7d24934"
- id: total-assets
  call: "0x154628ac72533aad39abdcae2055dced0b4eef4d"
  fn: "totalAssets()(uint256)"
  says: "the vault's total assets are 1 gwei at the block"
  for: [notes]
  is: 1000000000
- id: spec-fork
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md"
  says: "at the fork each validator takes its registered XMSS key (16 zero bytes and the 32-byte key in the 48-byte field) or exits"
  for: [what, evidence-2]
- id: spec-deposit
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit"
  says: "a deposit naming a BLS key goes to the validator keyed by its hash and a new one exits at once"
  for: [what, evidence-3]
- id: team
  source: "0x90e4ddfd84127a147932c0d5926b26e5e28a1404"
  file: contracts/vaults/ethereum/custom/EthCommunityVault.sol
  line: 18
  has: "@author StakeWise"
  says: "the verified source names StakeWise as its author"
  for: [project]
- id: security-deposit
  source: "0x90e4ddfd84127a147932c0d5926b26e5e28a1404"
  file: contracts/vaults/modules/VaultEthStaking.sol
  line: 30
  has: "uint256 private constant _securityDeposit = 1e9;"
  says: "every vault is created with a fixed 1 gwei security deposit"
  for: [notes]
sources:
- who: "skylenet:T-01a2923c-ffd4-75ad-bc8a-f30acc5776d8"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: top-ups need a recorded key (ValidatorUtils 139); totalAssets is the 1 gwei security deposit, so no validator funded: dormant; consolidation or admin upgrade records new keys. LOW"
  claims: "512189785aac272b2462f2a72952a3dfd65f830257f21737d74c5316bca149e7"
related: []
---

## What happens

This StakeWise community vault records each validator's 48-byte key and tops it up only if the deposit names a recorded key. At EIP-8530's fork every validator takes a new XMSS key or exits, so a top-up with the stored key funds no live validator and one with the new key is refused.

## Evidence

- The [vault](https://etherscan.io/address/0x154628ac72533aad39abdcae2055dced0b4eef4d#code) records registered keys and refuses a top-up whose key it did not record.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key, or exits without one.
- A [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) that names a BLS key goes to the exited validator keyed by its hash, or creates one that exits at once.

## Reviewer notes

### Mechanism

registerValidators marks keccak256 of each V2 validator's 48-byte key in v2Validators (VaultValidators.sol 61); fundValidators (VaultValidators.sol 119) calls getValidatorDeposits with isTopUp, which reverts unless v2Validators holds keccak256 of the deposit's key (ValidatorUtils.sol 139). Under the pq fork every registered validator takes its XMSS key and every unregistered one is exited; a deposit naming a BLS key is credited to compute_legacy_xmss_pubkey(key), an exited validator or a new legacy validator exited at once. So the stored key no longer reaches a live validator and the new key fails the check. An oracle-approved consolidation records its destination key (ValidatorUtils.sol 274-275), and the vault's admin (admin() 0x144a98cb1cdbb23610501fe6108858d9b7d24934) can upgrade it (VaultVersion.sol 28-35). At the block totalAssets is 1 gwei, the fixed security deposit every vault makes at creation (VaultEthStaking.sol 30), so the vault has funded no validator and recorded no key: it is dormant. A validator it registers before the fork has its top-ups refused after it; one registered after the fork records the new key.

### Checks

- eth_getCode at block 26,670,009: 89 bytes
- EIP-1967 implementation slot at block 26,670,009: 0x90e4ddfd84127a147932c0d5926b26e5e28a1404
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,670,009: no answer
- the verified source of 0x90e4ddfd84127a147932c0d5926b26e5e28a1404 can upgrade: _authorizeUpgrade in VaultVersion does not always revert
- Sourcify/Blockscout/Routescan for 0x154628ac72533aad39abdcae2055dced0b4eef4d: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0x90e4ddfd84127a147932c0d5926b26e5e28a1404: verified, name EthCommunityVault
- value at block 26,670,009: 0.00 ETH + 0 priced tokens = $0
- admin() at block 26,670,009: 0x144a98cb1cdbb23610501fe6108858d9b7d24934
- totalAssets() at block 26,670,009: 1 gwei; validatorsManager() 0x5674848102d29d0652f03acdc548c342eca13592

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: judgment written for issue #3917.
- 2026-12-20: #3983: the question answered (no validator funded; dormant).

