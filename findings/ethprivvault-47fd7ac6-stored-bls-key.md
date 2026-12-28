---
id: ethprivvault-47fd7ac6-stored-bls-key
format: 2
title: StakeWise private vault cannot top up its validators once keys turn post-quantum
status: confirmed
severity: LOW
justification: "No key recorded today is live after the fork; an approved consolidation or an upgrade records the new ones."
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
  copies: 14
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
- id: register-v2-only
  source: "0xd2037ca73ed58b3f97f471ade4384ac52ee7becc"
  file: contracts/libraries/ValidatorUtils.sol
  lines: [162, 165]
  has: "if (isV1Validators) {"
  says: "only the V2 (compounding) branch of a registration records the key"
  for: [what, justification, notes]
- id: register-approved
  source: "0xd2037ca73ed58b3f97f471ade4384ac52ee7becc"
  file: contracts/vaults/modules/VaultValidators.sol
  line: 98
  has: "IKeeperValidators(_keeper).approveValidators(keeperParams);"
  says: "a registration needs the Keeper's approval"
  for: [notes]
- id: register-minimum
  source: "0xd2037ca73ed58b3f97f471ade4384ac52ee7becc"
  file: contracts/libraries/ValidatorUtils.sol
  lines: [154, 158]
  has: "valDeposit.depositAmount < _validatorMinEffectiveBalance"
  says: "a registration deposits at least 32 ETH per validator"
  for: [notes]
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
- id: copy-05e03f96
  storage: "0x05e03f967ed56514d817f77238bf9f719ae11f36"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d2037ca73ed58b3f97f471ade4384ac52ee7becc"
  says: "this copy runs the EthPrivVault implementation at the block"
  for: [notes]
- id: copy-07f5caab
  storage: "0x07f5caab6d2bb1589ae326e6e99081173ec1d32e"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d2037ca73ed58b3f97f471ade4384ac52ee7becc"
  says: "this copy runs the EthPrivVault implementation at the block"
  for: [notes]
- id: copy-0af0a267
  storage: "0x0af0a2671bb19d4be5d6c6899ec712341e472d4b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d2037ca73ed58b3f97f471ade4384ac52ee7becc"
  says: "this copy runs the EthPrivVault implementation at the block"
  for: [notes]
- id: copy-1f3101e2
  storage: "0x1f3101e2fe47cd042381f3865c9ceab0d733c8d3"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d2037ca73ed58b3f97f471ade4384ac52ee7becc"
  says: "this copy runs the EthPrivVault implementation at the block"
  for: [notes]
- id: copy-233ae399
  storage: "0x233ae3999c696da44f3bb16431c2d878336a7bf5"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d2037ca73ed58b3f97f471ade4384ac52ee7becc"
  says: "this copy runs the EthPrivVault implementation at the block"
  for: [notes]
- id: copy-47fd7ac6
  storage: "0x47fd7ac6c6bc73f2d419a18d0692f37df3f48034"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d2037ca73ed58b3f97f471ade4384ac52ee7becc"
  says: "this copy runs the EthPrivVault implementation at the block"
  for: [proxy_of, notes]
- id: copy-4e8af3b0
  storage: "0x4e8af3b04370f3756857409f6a576f00a7613453"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d2037ca73ed58b3f97f471ade4384ac52ee7becc"
  says: "this copy runs the EthPrivVault implementation at the block"
  for: [notes]
- id: copy-663a8c9e
  storage: "0x663a8c9e88c5cdc565cc4bf0b2bec8d862d744a6"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d2037ca73ed58b3f97f471ade4384ac52ee7becc"
  says: "this copy runs the EthPrivVault implementation at the block"
  for: [notes]
- id: copy-729970a3
  storage: "0x729970a33b1680b763f941aa2da9fa46c5dbdf5a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d2037ca73ed58b3f97f471ade4384ac52ee7becc"
  says: "this copy runs the EthPrivVault implementation at the block"
  for: [notes]
- id: copy-a071d03d
  storage: "0xa071d03d96554e185a86ab178ea3d76c9caaaad8"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d2037ca73ed58b3f97f471ade4384ac52ee7becc"
  says: "this copy runs the EthPrivVault implementation at the block"
  for: [notes]
- id: copy-b1e3ca42
  storage: "0xb1e3ca426d3a3810edb58017a4d6a71fc6221f44"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d2037ca73ed58b3f97f471ade4384ac52ee7becc"
  says: "this copy runs the EthPrivVault implementation at the block"
  for: [notes]
- id: copy-b7cb3468
  storage: "0xb7cb3468c32242137a5d3cbf51d7db1d4f24932d"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d2037ca73ed58b3f97f471ade4384ac52ee7becc"
  says: "this copy runs the EthPrivVault implementation at the block"
  for: [notes]
- id: copy-dcdfcb6c
  storage: "0xdcdfcb6c4e2655ace3cf24173d92a639e961dfa2"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d2037ca73ed58b3f97f471ade4384ac52ee7becc"
  says: "this copy runs the EthPrivVault implementation at the block"
  for: [notes]
- id: copy-f44c9316
  storage: "0xf44c9316bcf41bac57292f13c7635b6a22491fc9"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d2037ca73ed58b3f97f471ade4384ac52ee7becc"
  says: "this copy runs the EthPrivVault implementation at the block"
  for: [notes]
sources:
- who: "skylenet:T-01a2923c-ffd4-75ad-bc8a-f30acc5776d8"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fundValidators reverts unless v2Validators holds the key's hash (ValidatorUtils.sol:139); the pq spec sends a BLS-key deposit to an exited validator, so stored keys reach no live one."
  claims: "c17ff724ab2c5bd3d4d60237782cc5bb6084f6be1cd3b917f15dd1eb21a2896a"
related: []
---

## What happens

This StakeWise private vault records the key of each compounding validator it registers and tops one up only under a recorded key. At EIP-8530's fork every validator takes a new XMSS key or exits, so a top-up with the stored key funds no live validator and one with the new key is refused.

## Evidence

- The [vault](https://etherscan.io/address/0x47fd7ac6c6bc73f2d419a18d0692f37df3f48034#code) records registered keys and refuses a top-up whose key it did not record.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key, or exits without one.
- A [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) that names a BLS key goes to the exited validator keyed by its hash, or creates one that exits at once.

## Reviewer notes

### Mechanism

registerValidators marks keccak256 of each V2 validator's 48-byte key in v2Validators (VaultValidators.sol 61; key validator[:48], ValidatorUtils.sol 75, 165). fundValidators (VaultValidators.sol 121) calls getValidatorDeposits with isTopUp, reverting unless v2Validators holds keccak256 of the deposit's key (ValidatorUtils.sol 139). Under the pq fork every registered validator takes its XMSS key, every unregistered one is exited; a deposit naming a BLS key is credited to compute_legacy_xmss_pubkey(key), an exited validator or one exited at once. So the stored key reaches no live validator and the new key (16 zero bytes and the XMSS key in the 48-byte field) fails the check. consolidateValidators (VaultValidators.sol 153-173) refuses an unrecorded destination key unless the oracles approve (ConsolidationsChecker), then records it (ValidatorUtils.sol 274-275): with their signatures the manager records each new key with no upgrade. registerValidators also records a key, with the Keeper's approval and at least 32 ETH (VaultValidators.sol 98, ValidatorUtils.sol 154-165), so a validator registered after the fork can be topped up. The vault's admin (admin() 0x830b0c3f0b06cb0d72f3c26c449f3317dbc230e2) can upgrade it (VaultVersion.sol 28-35). The vault accounts for 5,138.71 ETH of staked and held assets (totalAssets); deposits are the users', the operator's fee minted as shares of the same assets. Another proxy 0x663a8c9e88c5cdc565cc4bf0b2bec8d862d744a6 accounts for 8,686.40 ETH (totalAssets); 14 proxies point at it at the block.

### Checks

- eth_getCode at block 26,670,009: 89 bytes
- EIP-1967 implementation slot at block 26,670,009: 0xd2037ca73ed58b3f97f471ade4384ac52ee7becc
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,670,009: no answer
- the verified source of 0xd2037ca73ed58b3f97f471ade4384ac52ee7becc can upgrade: _authorizeUpgrade in VaultVersion does not always revert
- both the proxy and the implementation have verified source
- value at block 26,670,009: 0.10 ETH + 0 priced tokens = $155
- validatorsManager() at the block: 0x314dc8be0272b821b9055d24c9c46914f933aefa
- copies: 14 proxies emitted Upgraded(0xd2037ca73ed58b3f97f471ade4384ac52ee7becc) by block 26,670,009 in the public Xatu execution logs; all 14 EIP-1967 implementation slots read 0xd2037ca73ed58b3f97f471ade4384ac52ee7becc at the block

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: judgment written for issue #3917.
- 2026-12-20: #3983: checked by a second reader; kept a candidate with the copies question.
- 2026-12-20: copies settled to 14; each of the 14 proxies that emitted Upgraded to 0xd2037ca7 still points at it, backed by a slot check.
- 2026-12-22: #4241: read against the source and the pq specification, and confirmed. Only V2 (compounding) validators are recorded, and a later registration records its key too; the card now says so.
