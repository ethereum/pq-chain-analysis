---
id: ethvault-e6d8d8ac-stored-bls-key
format: 2
title: StakeWise vault cannot top up its validators once their keys turn post-quantum
status: confirmed
severity: LOW
justification: Top-ups need a recorded key, and none is live after the fork; an approved consolidation or an upgrade records new ones.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe6d8d8ac54461b1c5ed15740eee322043f696c08"
  name: "EthVault"
  project: stakewise
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe6d8d8ac54461b1c5ed15740eee322043f696c08#code
  proxy_of: "0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc"
  copies: 44
  family: '0xe6381554eb02cdb8fa2814920f1af952ed1580d43877f357045910fbad0ea20f'
  upgradeable: "yes"
  admin: "0xa54fbd150518b6131e15b1514466d89d08bdd54c"
value:
  usd: 3911348
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Record each validator's new key, by an oracle-approved consolidation or an upgrade, before topping it up after the fork.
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
  says: the vault's admin authorizes an upgrade
  for:
  - justification
  - action
- id: upgrade-registered
  source: '0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc'
  file: contracts/vaults/modules/VaultVersion.sol
  line: 39
  has: 'IVaultsRegistry(_vaultsRegistry).vaultImpls(newImplementation)'
  says: an upgrade must name an implementation registered in the VaultsRegistry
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
  says: at the fork each validator takes its registered XMSS key (16 zero bytes and the 32-byte key in the 48-byte field) or exits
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
  - notes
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
  - notes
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: top-ups need a recorded key (ValidatorUtils 139); the pq spec sends legacy-key deposits to exited validators; approved consolidations (274-275) or an upgrade record new keys"
  claims: "2a0154d3ea988c1e8f61ddfcbe9849a3fdeefe490eacc914510aaa79822ac72e"
- who: "skylenet:T-01a2923c-ffd4-75ad-bc8a-f30acc5776d8, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ValidatorUtils records v2 validator keys by keccak256 of the 48-byte key and rejects a top-up unless the deposit's key is recorded; the fork changes every validator's key."
  claims: "acffb1395068b60d01440826e7b1a466012ec888538290a50dceb42a295d2e1a"
related: []
---

## What happens

This StakeWise vault records each validator's 48-byte key and tops it up only if the deposit names a recorded key. At EIP-8530's fork every validator takes a new XMSS key or exits, so a top-up with the stored key funds no live validator and one with the new key is refused.

## Evidence

- The [vault](https://etherscan.io/address/0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc#code) records registered keys and refuses a top-up whose key it did not record.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key, or exits without one.
- A [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) that names a BLS key goes to the exited validator keyed by its hash, or creates one that exits at once.

## Reviewer notes

### Mechanism

registerValidators records keccak256 of each V2 validator's 48-byte key in v2Validators (ValidatorUtils.sol 165; key is validator[:48], line 75). fundValidators (VaultValidators.sol 121) calls getValidatorDeposits with isTopUp, which reverts unless v2Validators holds keccak256 of the deposit's key (line 139). Under the pq fork every validator takes its XMSS key or exits; a deposit naming a BLS key is credited to compute_legacy_xmss_pubkey(key), an exited validator or a new one exited at once. So the stored key reaches no live validator, and the new key (16 zero bytes and the XMSS key in the 48-byte field) fails the check. The ETH returns to the vault's withdrawal credentials after the exit delay; nothing is lost, but top-ups stop. consolidateValidators (VaultValidators.sol 153-173) refuses an unrecorded destination key unless the oracles approve, and then records it (ValidatorUtils.sol 274-276): with their signatures the validators manager records each new key without an upgrade, and top-ups resume. The assets are the depositors', who exit through the queue (VaultEnterExit.sol 43, shares minted at 140), and partly the operator's, whose fee is minted as shares of the same assets (VaultState.sol 198). The vault's admin (admin() 0xa54fbd150518b6131e15b1514466d89d08bdd54c) can upgrade it (VaultVersion.sol 33-42) to a new registered implementation.

### Checks

- eth_getCode at block 26,660,000: 130 bytes
- EIP-1967 implementation slot at block 26,660,000: 0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,660,000: no answer
- the verified source of 0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc can upgrade: _authorizeUpgrade in VaultVersion does not always revert
- Sourcify/Blockscout/Routescan for 0xe6d8d8ac54461b1c5ed15740eee322043f696c08: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc: verified, name EthVault
- value at block 26,660,000: 2,608.61 ETH + 2 priced tokens = $3,911,348
- Read the verified source on Etherscan; EIP-8530 at ethereum/EIPs 94433ac7 and consensus-specs 901d0903.
- copies: 44 proxies emitted Upgraded(0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc) by block 26,660,000 in the public Xatu execution logs; all 44 EIP-1967 implementation slots read 0x927a83c679a5e1a6435d6bfaef7f20d4db23e2cc at the block.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judgment written for issue #3679.
- 2026-12-19: #3734: checked by a second reader; kept a candidate with the copies question.
- 2026-12-20: #3943: confirmed; copies settled to 44 from the EIP-1967 implementation slots of the 44 proxies that emitted Upgraded to 0x927a83c6 at the block, all 44 still pointing at it; admin set to admin() 0xa54fbd150518b6131e15b1514466d89d08bdd54c; re-checked with tools/verify_card.py.
