---
id: depositmanager-b3d9cf8e-stored-bls-key
format: 2
title: Swell swETH deposit manager cannot set up validators with new keys
status: confirmed
severity: LOW
justification: "Setup needs a key the registry stored; operators can add new keys and the platform admin can delete pending ones."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-20
block: 26670009
contract:
  address: "0xb3d9cf8e163bbc840195a97e81f8a34e295b8f39"
  name: "DepositManager"
  project: swell
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb3d9cf8e163bbc840195a97e81f8a34e295b8f39#code
  proxy_of: "0xeee6207d514c2845394b5f4b9f12b6d155f4524b"
  copies: 1
  family: 
  upgradeable: "yes"
  admin: "0x25eaf579ca2255faa5463c635eec28697b5b8846"
value:
  usd: 105120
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
  source: "0xeee6207d514c2845394b5f4b9f12b6d155f4524b"
  file: contracts/implementations/DepositManager.sol
  line: 85
  has: "function setupValidators("
  says: "setupValidators sets up validators from the registry's stored keys"
  for: [what, evidence-1]
- id: registry-call
  source: "0xeee6207d514c2845394b5f4b9f12b6d155f4524b"
  file: contracts/implementations/DepositManager.sol
  line: 115
  has: ".usePubKeysForValidatorSetup(_pubKeys);"
  says: "the manager takes each validator's key and signature from the registry"
  for: [what, evidence-1]
- id: deposit-call
  source: "0xeee6207d514c2845394b5f4b9f12b6d155f4524b"
  file: contracts/implementations/DepositManager.sol
  line: 130
  has: "DepositContract.deposit{value: depositAmount}("
  says: "the manager deposits the stored key and signature"
  for: [what, evidence-1]
- id: whose-withdraw
  source: "0xeee6207d514c2845394b5f4b9f12b6d155f4524b"
  file: contracts/implementations/DepositManager.sol
  lines: [145, 150]
  has: "function transferETHForWithdrawRequests(uint256 _amount) external override { if (msg.sender != address(AccessControlManager.swEXIT())) { revert OnlySwEXITCanWithdrawETH(); } AddressUpgradeable.sendValue(payable(msg.sender), _amount);"
  says: "the manager sends its ETH to swEXIT to pay withdrawal requests"
  for: [whose]
- id: registry-map
  source: "0xea6c9a14b96777a448687272bf0e6f6d9ce0e68a"
  file: contracts/implementations/NodeOperatorRegistry.sol
  line: 49
  has: "mapping(bytes => uint128) public override getOperatorIdForPubKey;"
  says: "the registry maps each stored key to its operator"
  for: [what, evidence-2]
- id: use-pubkeys
  source: "0xea6c9a14b96777a448687272bf0e6f6d9ce0e68a"
  file: contracts/implementations/NodeOperatorRegistry.sol
  line: 189
  has: "function usePubKeysForValidatorSetup("
  says: "the registry marks keys in use only from its stored pending list"
  for: [what, evidence-2]
- id: key-lookup
  source: "0xea6c9a14b96777a448687272bf0e6f6d9ce0e68a"
  file: contracts/implementations/NodeOperatorRegistry.sol
  line: 201
  has: "uint128 operatorId = _getOperatorIdForPubKeySafe(_pubKeys[i]);"
  says: "a supplied key must be a stored key to find its operator"
  for: [what, evidence-2]
- id: key-match
  source: "0xea6c9a14b96777a448687272bf0e6f6d9ce0e68a"
  file: contracts/implementations/NodeOperatorRegistry.sol
  line: 219
  has: "if (keccak256(deletedValidatorDetails.pubKey) != keccak256(_pubKeys[i])) {"
  says: "the supplied key must equal the operator's next stored pending key"
  for: [what, evidence-2]
- id: add-details
  source: "0xea6c9a14b96777a448687272bf0e6f6d9ce0e68a"
  file: contracts/implementations/NodeOperatorRegistry.sol
  line: 249
  has: "function addNewValidatorDetails("
  says: "an operator adds new validator keys"
  for: [action, justification]
- id: add-map
  source: "0xea6c9a14b96777a448687272bf0e6f6d9ce0e68a"
  file: contracts/implementations/NodeOperatorRegistry.sol
  line: 294
  has: "getOperatorIdForPubKey[_validatorDetails[i].pubKey] = operatorId;"
  says: "an added key is recorded under its bytes"
  for: [action, what]
- id: delete-pending
  source: "0xea6c9a14b96777a448687272bf0e6f6d9ce0e68a"
  file: contracts/implementations/NodeOperatorRegistry.sol
  line: 432
  has: "function deletePendingValidators("
  says: "the platform admin deletes pending keys"
  for: [action, justification]
- id: pending
  call: "0x46ddc39e780088b1b146aba8cbbe15dc321a1a1d"
  fn: "numPendingValidators()(uint256)"
  says: "the registry has 1,397 pending validator keys at the block"
  for: [notes]
  is: 1397
- id: operators
  call: "0x46ddc39e780088b1b146aba8cbbe15dc321a1a1d"
  fn: "numOperators()(uint128)"
  says: "the registry has 8 node operators at the block"
  for: [notes]
  is: 8
- id: spec-fork
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md"
  says: "at the fork each validator takes its registered XMSS key (16 zero bytes and the 32-byte key in the 48-byte field) or exits"
  for: [what, evidence-3]
- id: spec-deposit
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit"
  says: "a deposit naming a BLS key is credited to the key derived from it, and a new validator exits at once"
  for: [what, evidence-3]
- id: project
  source: "0xeee6207d514c2845394b5f4b9f12b6d155f4524b"
  file: contracts/implementations/DepositManager.sol
  line: 13
  has: "import {SwellLib}"
  says: "the verified source names the Swell library"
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
  claims: "f2267196bc7be2d37ec858c8fd5dead6bd723486395730f8d1a1a73288db07a1"
related: []
---

## What happens

This Swell deposit manager sets up validators only from keys the swETH node registry stored as pending, checking each against the stored key. At EIP-8530's fork a new XMSS key is refused, and a setup with the stored key creates a validator that exits at once.

## Evidence

- The [deposit manager](https://etherscan.io/address/0xb3d9cf8e163bbc840195a97e81f8a34e295b8f39#code) sets up validators only from keys that match the registry's stored pending list.
- The [registry](https://etherscan.io/address/0x46ddc39e780088b1b146aba8cbbe15dc321a1a1d#code) refuses a key that differs from the operator's next stored pending key.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key or exits, and a [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) naming a BLS key creates a validator that exits at once.

## Reviewer notes

### Mechanism

setupValidators (DepositManager.sol 85) calls the registry's usePubKeysForValidatorSetup(_pubKeys) (115) and deposits the returned stored pubkey and signature (130). NodeOperatorRegistry (impl 0xea6c9a14) maps each key to its operator in getOperatorIdForPubKey (line 49), filled by addNewValidatorDetails (249, 294); usePubKeysForValidatorSetup (189) looks the key up (201) and requires it to equal the operator's next pending key (219-220, revert NextOperatorPubKeyMismatch), marks the key active and returns the stored details. After the fork the new XMSS key is not in the map or pending list, and a deposit of the old key resolves to compute_legacy_xmss_pubkey(old), an unregistered validator exited at the fork or a new one exited at once. The platform admin can delete pending keys with deletePendingValidators (432) and operators add new keys with addNewValidatorDetails (249); the proxy admin 0x25eaf579ca2255faa5463c635eec28697b5b8846 can upgrade the proxy. The registry has 8 operators and 1,397 pending validators at the block.

### Checks

- eth_getCode at block 26,670,009: 2,112 bytes
- EIP-1967 implementation slot at block 26,670,009: 0xeee6207d514c2845394b5f4b9f12b6d155f4524b
- EIP-1967 admin slot at block 26,670,009: 0x25eaf579ca2255faa5463c635eec28697b5b8846
- Sourcify/Blockscout/Routescan for 0xb3d9cf8e163bbc840195a97e81f8a34e295b8f39: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0xeee6207d514c2845394b5f4b9f12b6d155f4524b: verified, name DepositManager
- value at block 26,670,009: 68.12 ETH + 1 priced token = $105,120
- numPendingValidators() on 0x46DdC39E at block 26,670,009: 1,397; numOperators() 8

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: judgment written for issue #3917.
- 2026-12-20: confirmed by a second reader (#3950): every fact and check re-read on a node; LOW holds (an upgrade or a key replacement fixes it).
