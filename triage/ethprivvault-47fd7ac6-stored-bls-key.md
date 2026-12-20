---
id: ethprivvault-47fd7ac6-stored-bls-key
format: 2
title: StakeWise private vault cannot top up its validators once keys turn post-quantum
status: candidate
severity: LOW
justification: "Top-ups need a recorded key, and none is live after the fork; an approved consolidation or an upgrade records new ones."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-20
block: 26670009
contract:
  address: "0x47fd7ac6c6bc73f2d419a18d0692f37df3f48034"
  name: "EthPrivVault"
  project: stakewise
  label:
  code: verified
  code_url: https://etherscan.io/address/0x47fd7ac6c6bc73f2d419a18d0692f37df3f48034#code
  proxy_of: "0xd2037ca73ed58b3f97f471ade4384ac52ee7becc"
  copies: 2
  family: "0x34d5189d3785222b4a1e81e176afb98669d6f0bc51456c2a7b03d84f67ca16db"
  upgradeable: "yes"
  admin: "0x830b0c3f0b06cb0d72f3c26c449f3317dbc230e2"
value:
  usd: 155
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
  source: "0xd2037ca73ed58b3f97f471ade4384ac52ee7becc"
  file: contracts/vaults/modules/VaultValidators.sol
  line: 61
  has: "mapping(bytes32 publicKeyHash => bool isRegistered) public override v2Validators;"
  says: "the vault tracks its validators by the hash of their keys"
  for: [what]
- id: register-key
  source: "0xd2037ca73ed58b3f97f471ade4384ac52ee7becc"
  file: contracts/libraries/ValidatorUtils.sol
  line: 165
  has: "v2Validators[keccak256(valDeposit.publicKey)] = true;"
  says: "registration records the 48-byte key of each new validator"
  for: [what, evidence-1]
- id: key-48
  source: "0xd2037ca73ed58b3f97f471ade4384ac52ee7becc"
  file: contracts/libraries/ValidatorUtils.sol
  line: 75
  has: "validatorDeposit.publicKey = validator[:48];"
  says: "the key is the deposit's 48-byte public key field"
  for: [what]
- id: topup-check
  source: "0xd2037ca73ed58b3f97f471ade4384ac52ee7becc"
  file: contracts/libraries/ValidatorUtils.sol
  line: 139
  has: "if (!v2Validators[keccak256(valDeposit.publicKey)]) {"
  says: "a top-up must name a key the vault recorded"
  for: [what, evidence-1]
- id: fund
  source: "0xd2037ca73ed58b3f97f471ade4384ac52ee7becc"
  file: contracts/vaults/modules/VaultValidators.sol
  line: 121
  has: "function fundValidators(bytes calldata validators, bytes calldata validatorsManagerSignature) external override {"
  says: "fundValidators is the top-up path"
  for: [what]
- id: admin-upgrade
  source: "0xd2037ca73ed58b3f97f471ade4384ac52ee7becc"
  file: contracts/vaults/modules/VaultVersion.sol
  line: 34
  has: "_checkAdmin();"
  says: "the vault's admin can upgrade it to a registered implementation"
  for: [justification, action]
- id: consolidate-approved
  source: "0xd2037ca73ed58b3f97f471ade4384ac52ee7becc"
  file: contracts/vaults/modules/VaultValidators.sol
  lines: [165, 168]
  has: "consolidationsApproved = true;"
  says: "with the oracles' signatures, the validators manager's consolidation counts as approved"
  for: [justification, action, notes]
- id: consolidate-records
  source: "0xd2037ca73ed58b3f97f471ade4384ac52ee7becc"
  file: contracts/libraries/ValidatorUtils.sol
  lines: [274, 275]
  has: "v2Validators[destPubKeyHash] = true;"
  says: "an approved consolidation records its destination key"
  for: [justification, action, notes]
- id: admin
  call: "0x47fd7ac6c6bc73f2d419a18d0692f37df3f48034"
  fn: "admin()(address)"
  says: "the vault's admin"
  for: [admin, justification, action]
  is: "0x830b0c3f0b06cb0d72f3c26c449f3317dbc230e2"
- id: total-assets
  call: "0x47fd7ac6c6bc73f2d419a18d0692f37df3f48034"
  fn: "totalAssets()(uint256)"
  says: "the vault accounts for 5,138.71 ETH of staked and held assets"
  for: [notes]
  is: 5138706496287937655498
- id: second-total-assets
  call: "0x663a8c9e88c5cdc565cc4bf0b2bec8d862d744a6"
  fn: "totalAssets()(uint256)"
  says: "the second proxy accounts for 8,686.40 ETH of staked and held assets"
  for: [notes]
  is: 8686399556760520868564
- id: whose-deposit
  source: "0xd2037ca73ed58b3f97f471ade4384ac52ee7becc"
  file: contracts/vaults/modules/VaultEnterExit.sol
  line: 140
  has: "_mintShares(to, shares);"
  says: "a deposit mints the depositor shares in the vault's assets"
  for: [whose]
- id: whose-exit
  source: "0xd2037ca73ed58b3f97f471ade4384ac52ee7becc"
  file: contracts/vaults/modules/VaultEnterExit.sol
  line: 43
  has: "function enterExitQueue(uint256 shares, address receiver)"
  says: "a shareholder takes assets back through the exit queue"
  for: [whose]
- id: whose-fee
  source: "0xd2037ca73ed58b3f97f471ade4384ac52ee7becc"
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
  source: "0xd2037ca73ed58b3f97f471ade4384ac52ee7becc"
  file: contracts/vaults/ethereum/EthPrivVault.sol
  line: 16
  has: "@author StakeWise"
  says: "the verified source names StakeWise as its author"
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

This StakeWise private vault records each validator's 48-byte key and tops it up only if the deposit names a recorded key. At EIP-8530's fork every validator takes a new XMSS key or exits, so a top-up with the stored key funds no live validator and one with the new key is refused.

## Evidence

- The [vault](https://etherscan.io/address/0x47fd7ac6c6bc73f2d419a18d0692f37df3f48034#code) records registered keys and refuses a top-up whose key it did not record.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key, or exits without one.
- A [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) that names a BLS key goes to the exited validator keyed by its hash, or creates one that exits at once.

## Reviewer notes

### Mechanism

registerValidators marks keccak256 of each V2 validator's 48-byte key in v2Validators (VaultValidators.sol 61; the key is validator[:48], ValidatorUtils.sol 75, and registration sets the map at 165). fundValidators (VaultValidators.sol 121) calls getValidatorDeposits with isTopUp, which reverts unless v2Validators holds keccak256 of the deposit's key (ValidatorUtils.sol 139). Under the pq fork every registered validator takes its XMSS key and every unregistered one is exited; a deposit naming a BLS key is credited to compute_legacy_xmss_pubkey(key), an exited validator or a new legacy validator exited at once. So the stored key no longer reaches a live validator and the new key (16 zero bytes and the XMSS key in the 48-byte field) fails the check. consolidateValidators (VaultValidators.sol 153-173) refuses an unrecorded destination key unless the oracles approve (ConsolidationsChecker), and then records it (ValidatorUtils.sol 274-275): with the oracles' signatures the validators manager can record each new key without an upgrade. The vault's admin (admin() 0x830b0c3f0b06cb0d72f3c26c449f3317dbc230e2) can upgrade it (VaultVersion.sol 28-35). The vault accounts for 5,138.71 ETH of staked and held assets (totalAssets); deposits are the users', and the operator's fee is minted as shares of the same assets. A second proxy 0x663a8C9e88c5cdc565Cc4bF0b2BEC8d862D744a6 points at the same implementation and accounts for 8,686.40 ETH (totalAssets).

### Checks

- eth_getCode at block 26,670,009: 89 bytes
- EIP-1967 implementation slot at block 26,670,009: 0xd2037ca73ed58b3f97f471ade4384ac52ee7becc
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,670,009: no answer
- the verified source of 0xd2037ca73ed58b3f97f471ade4384ac52ee7becc can upgrade: _authorizeUpgrade in VaultVersion does not always revert
- Sourcify/Blockscout/Routescan for 0x47fd7ac6c6bc73f2d419a18d0692f37df3f48034: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xd2037ca73ed58b3f97f471ade4384ac52ee7becc: verified, name EthPrivVault
- value at block 26,670,009: 0.10 ETH + 0 priced tokens = $155
- admin() at block 26,670,009: 0x830b0c3f0b06cb0d72f3c26c449f3317dbc230e2
- totalAssets() at block 26,670,009: 5,138.706496 ETH; validatorsManager() 0x314dc8be0272b821b9055d24c9c46914f933aefa
- the second proxy 0x663a8c9e88c5cdc565cc4bf0b2bec8d862d744a6: implementation slot 0xd2037ca73ed58b3f97f471ade4384ac52ee7becc, totalAssets 8,686.399557 ETH

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: judgment written for issue #3917.
- 2026-12-20: #3983: checked by a second reader; kept a candidate with the copies question.

### Questions

- copies is 2: this vault and 0x663a8C9e88c5cdc565Cc4bF0b2BEC8d862D744a6, two active proxies on implementation 0xd2037ca73ed58b3f97f471ade4384ac52ee7becc found at the block; whether other proxies share it is not established.
