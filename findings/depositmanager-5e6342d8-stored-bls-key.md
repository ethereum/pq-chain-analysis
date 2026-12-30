---
id: depositmanager-5e6342d8-stored-bls-key
format: 2
title: Swell rswETH deposit manager cannot set up validators with new keys
status: confirmed
severity: LOW
justification: "Setup needs a key the registry stored; operators can add new keys and the registry maintainer can delete pending ones."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x5e6342d8090665be14eeb8154c8a87b7249a4889"
  name: "DepositManager"
  project: swell
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5e6342d8090665be14eeb8154c8a87b7249a4889#code
  proxy_of: "0xee33c44a30e6e8a79e33c45fe0deeaf069d33181"
  copies: 1
  family: 
  upgradeable: "yes"
  admin: "0xd750b84845f1cadfeac63f96ec74635e949bfd14"
value:
  usd: 125967
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Before the fork, delete pending BLS keys, have operators add the validators' new keys, and set up validators with them."
evidence_level: source
checks:
- id: setup-validators
  source: "0xee33c44a30e6e8a79e33c45fe0deeaf069d33181"
  file: contracts/implementations/DepositManager.sol
  line: 132
  has: "function setupValidators("
  says: "setupValidators sets up validators from the registry's stored keys"
  for: [what, evidence-1]
- id: registry-call
  source: "0xee33c44a30e6e8a79e33c45fe0deeaf069d33181"
  file: contracts/implementations/DepositManager.sol
  line: 163
  has: ".usePubKeysForValidatorSetup(_pubKeys);"
  says: "the manager takes each validator's key and signature from the registry"
  for: [what, evidence-1]
- id: deposit-call
  source: "0xee33c44a30e6e8a79e33c45fe0deeaf069d33181"
  file: contracts/implementations/DepositManager.sol
  line: 177
  has: "DEPOSIT_CONTRACT.deposit{value: DEPOSIT_AMOUNT}("
  says: "the manager deposits the stored key and signature"
  for: [what, evidence-1]
- id: whose-withdraw
  source: "0xee33c44a30e6e8a79e33c45fe0deeaf069d33181"
  file: contracts/implementations/DepositManager.sol
  lines: [212, 217]
  has: "function transferETHForWithdrawRequests(uint256 _amount) external override { if (msg.sender != address(AccessControlManager.rswEXIT())) { revert OnlyRswEXITCanWithdrawETH(); } AddressUpgradeable.sendValue(payable(msg.sender), _amount);"
  says: "the manager sends its ETH to rswEXIT to pay withdrawal requests"
  for: [whose]
- id: registry-map
  source: "0xf3deaee3b6775fd33a25f728012c0ae01c38c7b8"
  file: contracts/implementations/NodeOperatorRegistry.sol
  line: 49
  has: "mapping(bytes => uint128) public override getOperatorIdForPubKey;"
  says: "the registry maps each stored key to its operator"
  for: [what, evidence-2]
- id: use-pubkeys
  source: "0xf3deaee3b6775fd33a25f728012c0ae01c38c7b8"
  file: contracts/implementations/NodeOperatorRegistry.sol
  line: 189
  has: "function usePubKeysForValidatorSetup("
  says: "the registry marks keys in use only from its stored pending list"
  for: [what, evidence-2]
- id: key-lookup
  source: "0xf3deaee3b6775fd33a25f728012c0ae01c38c7b8"
  file: contracts/implementations/NodeOperatorRegistry.sol
  line: 201
  has: "uint128 operatorId = _getOperatorIdForPubKeySafe(_pubKeys[i]);"
  says: "a supplied key must be a stored key to find its operator"
  for: [what, evidence-2]
- id: key-match
  source: "0xf3deaee3b6775fd33a25f728012c0ae01c38c7b8"
  file: contracts/implementations/NodeOperatorRegistry.sol
  line: 219
  has: "if (keccak256(deletedValidatorDetails.pubKey) != keccak256(_pubKeys[i])) {"
  says: "the supplied key must equal the operator's next stored pending key"
  for: [what, evidence-2]
- id: add-details
  source: "0xf3deaee3b6775fd33a25f728012c0ae01c38c7b8"
  file: contracts/implementations/NodeOperatorRegistry.sol
  line: 249
  has: "function addNewValidatorDetails("
  says: "an operator adds new validator keys"
  for: [action, justification]
- id: add-map
  source: "0xf3deaee3b6775fd33a25f728012c0ae01c38c7b8"
  file: contracts/implementations/NodeOperatorRegistry.sol
  line: 294
  has: "getOperatorIdForPubKey[_validatorDetails[i].pubKey] = operatorId;"
  says: "an added key is recorded under its bytes"
  for: [action, what]
- id: delete-pending
  source: "0xf3deaee3b6775fd33a25f728012c0ae01c38c7b8"
  file: contracts/implementations/NodeOperatorRegistry.sol
  line: 432
  has: "function deletePendingValidators("
  says: "the registry maintainer deletes pending keys"
  for: [action, justification]
- id: pending
  call: "0xaae0b305b3f1edde7b11b680d4fa9252f7a1c524"
  fn: "numPendingValidators()(uint256)"
  says: "the registry has 869 pending validator keys at the block"
  for: [notes]
  is: 869
- id: operators
  call: "0xaae0b305b3f1edde7b11b680d4fa9252f7a1c524"
  fn: "numOperators()(uint128)"
  says: "the registry has 9 node operators at the block"
  for: [notes]
  is: 9
- id: spec-fork
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md"
  says: "at the fork each validator takes its registered XMSS key (16 zero bytes and the 32-byte key in the 48-byte field) or exits"
  for: [what, evidence-3]
- id: spec-deposit
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit"
  says: "a deposit naming a BLS key is credited to the key derived from it, and a new validator exits at once"
  for: [what, evidence-3]
- id: project
  source: "0xee33c44a30e6e8a79e33c45fe0deeaf069d33181"
  file: contracts/implementations/DepositManager.sol
  line: 16
  has: "import {SwellLib}"
  says: "the verified source names the Swell library"
  for: [project]
- id: eth-held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x5e6342d8090665be14eeb8154c8a87b7249a4889"]
  is: "82163991515948407958"
  says: "the manager holds 82.16 ETH at the block"
  for: [notes]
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
  claims: "db2b175bdce08020602d65e225ad11ec8b313054acde5f3a8784e7af698f3ea9"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok on the manager and registry at the new block; the LOW fix (operators add keys, the maintainer deletes pending ones, the admin can upgrade) is backed by source lines. LOW fits."
  claims: "716eb45f20954a8c73635e212243a27c5217a5bb0efed8991b5d20063482fbc2"
related: []
---

## What happens

This Swell deposit manager sets up validators only from keys the rswETH node registry stored as pending, checking each against the stored key. At EIP-8530's fork a new XMSS key is refused, and a setup with the stored key creates a validator that exits at once.

## Evidence

- The [deposit manager](https://etherscan.io/address/0x5e6342d8090665be14eeb8154c8a87b7249a4889#code) sets up validators only from keys that match the registry's stored pending list.
- The [registry](https://etherscan.io/address/0xaae0b305b3f1edde7b11b680d4fa9252f7a1c524#code) refuses a key that differs from the operator's next stored pending key.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key or exits, and a [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) naming a BLS key creates a validator that exits at once.

## Reviewer notes

### Mechanism

setupValidators (DepositManager.sol 132) calls the registry's usePubKeysForValidatorSetup(_pubKeys) (163) and deposits the returned stored pubkey and signature (177). NodeOperatorRegistry (impl 0xf3deaee3) maps each key to its operator in getOperatorIdForPubKey (line 49), filled by addNewValidatorDetails (249, 294); usePubKeysForValidatorSetup (189) looks the key up (201) and requires it to equal the operator's next pending key (219-220, revert NextOperatorPubKeyMismatch), marks the key active and returns the stored details. After the fork the new XMSS key is not in the map or pending list, and a deposit of the old key resolves to compute_legacy_xmss_pubkey(old), an unregistered validator exited at the fork or a new one exited at once. The registry maintainer can delete pending keys with deletePendingValidators (432, role OPERATOR_REGISTRY_MAINTAINER) and operators add new keys with addNewValidatorDetails (249); the proxy admin 0xd750b84845f1cadfeac63f96ec74635e949bfd14 can upgrade the proxy. The registry has 9 operators and 901 pending validators at the block.

### Checks

- eth_getCode at block 26,738,500: 2,112 bytes
- EIP-1967 implementation slot at block 26,738,500: 0xee33c44a30e6e8a79e33c45fe0deeaf069d33181
- EIP-1967 admin slot at block 26,738,500: 0xd750b84845f1cadfeac63f96ec74635e949bfd14
- Sourcify/Blockscout/Routescan for 0x5e6342d8090665be14eeb8154c8a87b7249a4889: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0xee33c44a30e6e8a79e33c45fe0deeaf069d33181: verified, name DepositManager
- value at block 26,738,500: 82.16 ETH + 1 priced token = $125,967
- numPendingValidators() on 0xAae0B305 at block 26,738,500: 869; numOperators() 9

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: judgment written for issue #3917.
- 2026-12-20: confirmed by a second reader (#3950): every fact and check re-read on a node; LOW holds (an upgrade or a key replacement fixes it).
- 2026-12-29: #6541: moved to block 26,738,500. The manager holds 82.16 ETH, down from 1,205.45; 869 keys are pending. LOW kept (a balance never changes a rating), back to candidate.
