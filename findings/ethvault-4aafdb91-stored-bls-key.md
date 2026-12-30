---
id: ethvault-4aafdb91-stored-bls-key
format: 2
title: StakeWise vault cannot top up its validators once their keys turn post-quantum
status: confirmed
severity: LOW
justification: Top-ups need a recorded key, and none is live after the fork; an approved consolidation or an upgrade
  records new ones.
category: breaks-at-activation
pattern: PQ-25
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x4aafdb911085dd7703e57951279744dd713f744d'
  name: EthVault
  project: stakewise
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x4aafdb911085dd7703e57951279744dd713f744d#code
  proxy_of: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  copies: 44
  family: '0xe6381554eb02cdb8fa2814920f1af952ed1580d43877f357045910fbad0ea20f'
  upgradeable: 'yes'
  admin: '0x9136de31d17ce92563469a72cd9cc01f90becf89'
value:
  usd: 153962
  whose: mixed
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Record each validator's new key, by an oracle-approved consolidation or an upgrade, before topping it up
  after the fork.
evidence_level: source
checks:
- id: tracked-map
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/modules/VaultValidators.sol
  line: 61
  has: mapping(bytes32 publicKeyHash => bool isRegistered) public override v2Validators;
  says: the vault tracks its validators by the hash of their keys
  for:
  - what
- id: register-key
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/libraries/ValidatorUtils.sol
  line: 165
  has: v2Validators[keccak256(valDeposit.publicKey)] = true;
  says: registration records the 48-byte key of each new validator
  for:
  - what
  - evidence-1
- id: key-48
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/libraries/ValidatorUtils.sol
  line: 75
  has: validatorDeposit.publicKey = validator[:48];
  says: the key is the deposit's 48-byte public key field
  for:
  - what
- id: topup-check
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/libraries/ValidatorUtils.sol
  line: 139
  has: if (!v2Validators[keccak256(valDeposit.publicKey)]) {
  says: a top-up must name a key the vault recorded
  for:
  - what
  - evidence-1
- id: fund
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/modules/VaultValidators.sol
  line: 121
  has: function fundValidators(bytes calldata validators, bytes calldata validatorsManagerSignature) external override
    {
  says: fundValidators is the top-up path
  for:
  - what
- id: admin-upgrade
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/modules/VaultVersion.sol
  line: 34
  has: _checkAdmin();
  says: the vault's admin authorizes an upgrade
  for:
  - justification
  - action
- id: upgrade-registered
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/modules/VaultVersion.sol
  line: 39
  has: IVaultsRegistry(_vaultsRegistry).vaultImpls(newImplementation)
  says: an upgrade must name an implementation registered in the VaultsRegistry
  for:
  - justification
  - action
- id: implementation-slot
  storage: '0x4aafdb911085dd7703e57951279744dd713f744d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  says: the vault runs this EthVault implementation
  for:
  - proxy_of
- id: admin
  call: '0x4aafdb911085dd7703e57951279744dd713f744d'
  fn: admin()(address)
  is: '0x9136de31d17ce92563469a72cd9cc01f90becf89'
  says: the vault's admin
  for:
  - admin
  - justification
- id: spec-fork
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md
  says: at the fork each validator takes its registered XMSS key (16 zero bytes and the 32-byte key in the 48-byte
    field) or exits
  for:
  - evidence-2
  - what
- id: spec-deposit
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit
  says: a deposit naming a BLS key is credited to the key derived from it, and a new validator exits at once
  for:
  - evidence-3
- id: team
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/ethereum/EthVault.sol
  line: 23
  has: '@author StakeWise'
  says: the verified source names StakeWise as its author
  for:
  - project
- id: consolidate-approved
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/modules/VaultValidators.sol
  lines:
  - 165
  - 168
  has: consolidationsApproved = true;
  says: with the oracles' signatures, the validators manager's consolidation counts as approved
  for:
  - justification
  - action
- id: consolidate-records
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/libraries/ValidatorUtils.sol
  lines:
  - 274
  - 275
  has: v2Validators[destPubKeyHash] = true;
  says: an approved consolidation records its destination key
  for:
  - justification
  - action
- id: whose-deposit
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/modules/VaultEnterExit.sol
  line: 140
  has: _mintShares(to, shares);
  says: a deposit mints the depositor shares in the vault's assets
  for:
  - whose
- id: whose-exit
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/modules/VaultEnterExit.sol
  line: 43
  has: function enterExitQueue(uint256 shares, address receiver)
  says: a shareholder takes assets back through the exit queue
  for:
  - whose
- id: whose-fee
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/modules/VaultState.sol
  line: 198
  has: _mintShares(_feeRecipient, feeRecipientShares);
  says: the operator's fee is minted as shares of the same assets
  for:
  - whose
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Copy of confirmed parent e6d8d8ac: rating, judgment, pattern, body and kept checks identical; only implementation-slot and admin are its own and pass; no relay refusals. LOW and its fix hold."
  claims: "e935e1aa0b00e8a42a5882d2af3dbc221635bec5581aa7941a598074df52746b"
related:
- ethvault-e6d8d8ac-stored-bls-key
---

## What happens

This StakeWise vault records each validator's 48-byte key and tops it up only if the deposit names a recorded key. At EIP-8530's fork every validator takes a new XMSS key or exits, so a top-up with the stored key funds no live validator and one with the new key is refused.

## Evidence

- The [vault](https://etherscan.io/address/0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc#code) records registered keys and refuses a top-up whose key it did not record.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key, or exits without one.
- A [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) that names a BLS key goes to the exited validator keyed by its hash, or creates one that exits at once.

## Reviewer notes

### Mechanism

The same code family as 0xe6d8d8ac54461b1c5ed15740eee322043f696c08 (code hash 0xbe9b134a80964cfc56296969a5847cf361c6e214365fb210324ada41b9c55b5a), whose reviewed card (ethvault-e6d8d8ac-stored-bls-key) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,660,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (implementation-slot, admin) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check total-assets and what rests on it (notes), because it gives FAIL: 8168329669950908691856.

### History

- 2026-12-20: Written by script from the reviewed card of the same code (ethvault-e6d8d8ac-stored-bls-key), by tools/copies.py; no reader has read this address.
