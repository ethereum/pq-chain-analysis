---
id: ethgenesisvault-ac0f906e-stored-bls-key
format: 2
title: StakeWise Genesis vault cannot top up its validators once keys turn post-quantum
status: confirmed
severity: LOW
justification: "Top-ups need a recorded key, and none is live after the fork; an approved consolidation or an upgrade records new ones."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-20
block: 26670009
contract:
  address: "0xac0f906e433d58fa868f936e8a43230473652885"
  name: "EthGenesisVault"
  project: stakewise
  label:
  code: verified
  code_url: https://etherscan.io/address/0xac0f906e433d58fa868f936e8a43230473652885#code
  proxy_of: "0xf113bfd6423291b1dd2ca76f897bff54456e7c88"
  copies: 1
  family: 
  upgradeable: "yes"
  admin: "0xf330b5fe72e91d1a3782e65eed876cf3624c7802"
value:
  usd: 2722906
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
  source: "0xf113bfd6423291b1dd2ca76f897bff54456e7c88"
  file: contracts/vaults/modules/VaultValidators.sol
  line: 61
  has: "mapping(bytes32 publicKeyHash => bool isRegistered) public override v2Validators;"
  says: "the vault tracks its validators by the hash of their keys"
  for: [what]
- id: register-key
  source: "0xf113bfd6423291b1dd2ca76f897bff54456e7c88"
  file: contracts/libraries/ValidatorUtils.sol
  line: 165
  has: "v2Validators[keccak256(valDeposit.publicKey)] = true;"
  says: "registration records the 48-byte key of each new validator"
  for: [what, evidence-1]
- id: key-48
  source: "0xf113bfd6423291b1dd2ca76f897bff54456e7c88"
  file: contracts/libraries/ValidatorUtils.sol
  line: 75
  has: "validatorDeposit.publicKey = validator[:48];"
  says: "the key is the deposit's 48-byte public key field"
  for: [what]
- id: topup-check
  source: "0xf113bfd6423291b1dd2ca76f897bff54456e7c88"
  file: contracts/libraries/ValidatorUtils.sol
  line: 139
  has: "if (!v2Validators[keccak256(valDeposit.publicKey)]) {"
  says: "a top-up must name a key the vault recorded"
  for: [what, evidence-1]
- id: fund
  source: "0xf113bfd6423291b1dd2ca76f897bff54456e7c88"
  file: contracts/vaults/modules/VaultValidators.sol
  line: 121
  has: "function fundValidators(bytes calldata validators, bytes calldata validatorsManagerSignature) external override {"
  says: "fundValidators is the top-up path"
  for: [what]
- id: admin-upgrade
  source: "0xf113bfd6423291b1dd2ca76f897bff54456e7c88"
  file: contracts/vaults/modules/VaultVersion.sol
  line: 34
  has: "_checkAdmin();"
  says: "the vault's admin can upgrade it to a registered implementation"
  for: [justification, action]
- id: consolidate-approved
  source: "0xf113bfd6423291b1dd2ca76f897bff54456e7c88"
  file: contracts/vaults/modules/VaultValidators.sol
  lines: [165, 168]
  has: "consolidationsApproved = true;"
  says: "with the oracles' signatures, the validators manager's consolidation counts as approved"
  for: [justification, action, notes]
- id: consolidate-records
  source: "0xf113bfd6423291b1dd2ca76f897bff54456e7c88"
  file: contracts/libraries/ValidatorUtils.sol
  lines: [274, 275]
  has: "v2Validators[destPubKeyHash] = true;"
  says: "an approved consolidation records its destination key"
  for: [justification, action, notes]
- id: admin
  call: "0xac0f906e433d58fa868f936e8a43230473652885"
  fn: "admin()(address)"
  says: "the vault's admin"
  for: [admin, justification, action]
  is: "0xf330b5fe72e91d1a3782e65eed876cf3624c7802"
- id: total-assets
  call: "0xac0f906e433d58fa868f936e8a43230473652885"
  fn: "totalAssets()(uint256)"
  says: "the vault accounts for 141,249.34 ETH of staked and held assets"
  for: [evidence-2, notes]
  is: 141249336763174876787892
- id: whose-deposit
  source: "0xf113bfd6423291b1dd2ca76f897bff54456e7c88"
  file: contracts/vaults/modules/VaultEnterExit.sol
  line: 140
  has: "_mintShares(to, shares);"
  says: "a deposit mints the depositor shares in the vault's assets"
  for: [whose]
- id: whose-exit
  source: "0xf113bfd6423291b1dd2ca76f897bff54456e7c88"
  file: contracts/vaults/modules/VaultEnterExit.sol
  line: 43
  has: "function enterExitQueue(uint256 shares, address receiver)"
  says: "a shareholder takes assets back through the exit queue"
  for: [whose]
- id: whose-fee
  source: "0xf113bfd6423291b1dd2ca76f897bff54456e7c88"
  file: contracts/vaults/modules/VaultState.sol
  line: 198
  has: "_mintShares(_feeRecipient, feeRecipientShares);"
  says: "the operator's fee is minted as shares of the same assets"
  for: [whose]
- id: spec-fork
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md"
  says: "at the fork each validator takes its registered XMSS key (16 zero bytes and the 32-byte key in the 48-byte field) or exits"
  for: [what, evidence-3]
- id: spec-deposit
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit"
  says: "a deposit naming a BLS key goes to the validator keyed by its hash and a new one exits at once"
  for: [what, evidence-3]
- id: team
  source: "0xf113bfd6423291b1dd2ca76f897bff54456e7c88"
  file: contracts/vaults/ethereum/EthGenesisVault.sol
  line: 22
  has: "@author StakeWise"
  says: "the verified source names StakeWise as its author"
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
  claims: "d8576948b7868eb1b260ca899f30b8d90f75c7eef630e9b1625ceda15f9c106c"
related: []
---

## What happens

This StakeWise vault records each validator's 48-byte BLS key and tops a validator up only if the deposit names a recorded key. At EIP-8530's fork every validator that stays active takes a new XMSS key, so a top-up with the stored key funds no live validator, and one with the new key is refused.

## Evidence

- The [vault](https://etherscan.io/address/0xac0f906e433d58fa868f936e8a43230473652885#code) records registered keys and refuses a top-up whose key it did not record.
- The [vault](https://etherscan.io/address/0xac0f906e433d58fa868f936e8a43230473652885) accounts for about 141,249 ETH of staked and held assets.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key, or exits without one. A [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) that names a BLS key goes to the exited validator keyed by its hash, or creates one that exits at once.

## Reviewer notes

### Mechanism

registerValidators marks keccak256 of each V2 validator's 48-byte key in v2Validators (VaultValidators.sol 61; the key is validator[:48], ValidatorUtils.sol 75, and registration sets the map at 165). fundValidators (VaultValidators.sol 121) calls getValidatorDeposits with isTopUp, which reverts unless v2Validators holds keccak256 of the deposit's key (ValidatorUtils.sol 139). Under the pq fork every registered validator takes its XMSS key and every unregistered one is exited; a deposit naming a BLS key is credited to compute_legacy_xmss_pubkey(key), an exited validator or a new legacy validator exited at once. So the stored key no longer reaches a live validator and the new key (16 zero bytes and the XMSS key in the 48-byte field) fails the check. consolidateValidators (VaultValidators.sol 153-173) refuses an unrecorded destination key unless the oracles approve, and then records it (ValidatorUtils.sol 274-275): with the oracles' signatures the validators manager can record each new key without an upgrade. The vault's admin (admin() 0xf330b5fe72e91d1a3782e65eed876cf3624c7802) can upgrade it (VaultVersion.sol 28-35). The vault accounts for 141,249.34 ETH of staked and held assets (totalAssets); deposits are the users', and the operator's fee is minted as shares of the same assets.

### Checks

- eth_getCode at block 26,670,009: 130 bytes
- EIP-1967 implementation slot at block 26,670,009: 0xf113bfd6423291b1dd2ca76f897bff54456e7c88
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,670,009: no answer
- the verified source of 0xf113bfd6423291b1dd2ca76f897bff54456e7c88 can upgrade: _authorizeUpgrade in VaultVersion does not always revert
- Sourcify/Blockscout/Routescan for 0xac0f906e433d58fa868f936e8a43230473652885: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xf113bfd6423291b1dd2ca76f897bff54456e7c88: verified, name EthGenesisVault
- value at block 26,670,009: 1,764.61 ETH + 1 priced token = $2,722,906
- admin() at block 26,670,009: 0xf330b5fe72e91d1a3782e65eed876cf3624c7802
- totalAssets() at block 26,670,009: 141,249.336763 ETH; validatorsManager() 0xacdc961c6ddee379b0771d19f08dd9e5d949d7db

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: judgment written for issue #3917.
- 2026-12-20: confirmed by a second reader (#3950): every fact and check re-read on a node; LOW holds (an upgrade or a key replacement fixes it).
