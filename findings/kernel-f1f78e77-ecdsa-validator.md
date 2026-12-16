---
id: kernel-f1f78e77-ecdsa-validator
format: 2
title: Kernel account still trusts an ECDSA owner key as root validator
status: confirmed
severity: MEDIUM
justification: The account's root validator checks one ECDSA owner key; the owner must switch to a post-quantum validator.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xf1f78e779c367b00b542a4de31b6275ab1d01e3f"
  name: "Kernel"
  project:
  label:
  code: verified
  code_url: https://sourcify.dev/#/lookup/0xd830d15d3dc0c269f3dbaa0f3e8626d33cfdabe1
  proxy_of: "0xd830d15d3dc0c269f3dbaa0f3e8626d33cfdabe1"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 147085
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Install a post-quantum validator, change the account's root validator to it, then uninstall the ECDSA validator.
evidence_level: source
checks:
- id: root
  call: '0xf1f78e779c367b00b542a4de31b6275ab1d01e3f'
  fn: rootValidator()(bytes21)
  is: '0x01845adb2c711129d4f3966735ed98a9f09fc4ce57'
  says: the account's root validator is the ECDSA validator module
  for:
  - evidence-1
  - justification
  - what
- id: installed
  call: '0xf1f78e779c367b00b542a4de31b6275ab1d01e3f'
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args:
  - 1
  - '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  - '0x'
  is: true
  says: the ECDSA validator module is installed on the account
  for:
  - evidence-1
  - what
- id: passkey
  call: '0xf1f78e779c367b00b542a4de31b6275ab1d01e3f'
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args:
  - 1
  - '0x7ab16ff354acb328452f1d445b3ddee9a91e9e69'
  - '0x'
  is: false
  says: no passkey validator module is installed on the account
  for:
  - notes
- id: owner
  call: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  fn: ecdsaValidatorStorage(address)(address)
  args:
  - '0xf1f78e779c367b00b542a4de31b6275ab1d01e3f'
  is: '0x66902b2c1dd99c4fdc6b631f58e3a60547ce4834'
  says: the module stores this owner for the account
  for:
  - evidence-2
  - whose
- id: owner-code
  code: '0x66902b2c1dd99c4fdc6b631f58e3a60547ce4834'
  is: empty
  says: the owner has no code
  for:
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x66902b2c1dd99c4fdc6b631f58e3a60547ce4834'
  min: 1
  says: the owner has sent transactions, so its public key is on chain
  for:
  - evidence-2
  - notes
- id: c1
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 58
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: validateUserOp succeeds when ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: c2
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 62
  has: address recovered = ECDSA.recover(ethHash, sig);
  says: validateUserOp also tries the eth-signed hash
  for:
  - what
- id: c3
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 76
  has: if (owner == ECDSA.recover(hash, sig)) {
  says: isValidSignatureWithSender accepts when ECDSA recovers the stored owner
  for:
  - evidence-1
  - what
- id: s-install
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 29
  has: ecdsaValidatorStorage[msg.sender].owner = owner;
  says: onInstall stores the owner for the calling account
  for:
  - action
  - what
  - whose
- id: s-uninstall
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 35
  has: delete ecdsaValidatorStorage[msg.sender];
  says: onUninstall removes the account's owner, allowing uninstall
  for:
  - action
- id: change-root
  source: '0xd830d15d3dc0c269f3dbaa0f3e8626d33cfdabe1'
  file: src/Kernel.sol
  line: 125
  has: function changeRootValidator(
  says: the Kernel implementation has changeRootValidator
  for:
  - action
  - justification
- id: upgrade
  source: '0xd830d15d3dc0c269f3dbaa0f3e8626d33cfdabe1'
  file: src/Kernel.sol
  line: 147
  has: function upgradeTo(address _newImplementation) external payable onlyEntryPointOrSelfOrRoot {
  says: the account or its root validator can upgrade the implementation
  for:
  - notes
  - justification
- id: root-guard
  source: '0xd830d15d3dc0c269f3dbaa0f3e8626d33cfdabe1'
  file: src/core/ValidationManager.sol
  line: 178
  has: revert RootValidatorCannotBeRemoved();
  says: uninstalling the root validator reverts, so the owner changes root first
  for:
  - action
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf1f78e779c367b00b542a4de31b6275ab1d01e3f'
  is: '12875962571062269716'
  says: the account holds 12.88 ETH; the module holds none
  for:
  - evidence-3
  - whose
sources:
- who: "skylenet:T-01a27bce-c74f-7105-abdb-3ce3fc27bff5"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rootValidator() is ECDSAValidator 0x845adb2c, which accepts only ECDSA recovery of the stored EOA owner; changeRootValidator exists; holdings read at the block"
  claims: "e03f77a88cd7d4c3fede12475c6d296538185bf784181a7afa2803cfee9b0198"
related: []
---

## What happens

This Kernel account's root validator checks one ECDSA owner key for every operation and signature. A quantum attacker who recovers that key can sign operations and move the account's funds; the owner must switch the account to a post-quantum validator before removing this one.

## Evidence

- The account's root validator is the [ECDSAValidator module](https://etherscan.io/address/0x845adb2c711129d4f3966735ed98a9f09fc4ce57#code), which accepts operations when ECDSA recovers the owner stored for the account.
- The account stores owner [0x6690…4834](https://etherscan.io/address/0x66902b2c1dd99c4fdc6b631f58e3a60547ce4834), a plain account with no code that has sent transactions.
- The [Kernel implementation](https://etherscan.io/address/0xd830d15d3dc0c269f3dbaa0f3e8626d33cfdabe1#code) has changeRootValidator; uninstalling the root validator reverts, so the owner changes root first.

## Reviewer notes

### Mechanism

The account is a Kernel proxy (EIP-1967 implementation 0xd830d15d) whose root validator is the ECDSAValidator module 0x845adb2c (rootValidator() returns 0x01845adb2c...). ECDSAValidator.validateUserOp (lines 56-66) loads ecdsaValidatorStorage[msg.sender].owner (line 56) and accepts only when ECDSA.recover on the userOpHash (line 58) or its eth-signed form (line 62) equals the owner; isValidSignatureWithSender (lines 75-84) does the same for ERC-1271 (line 76). The module stores the account's owner (line 29) and deletes it on uninstall (line 35). The Kernel implementation has changeRootValidator (src/Kernel.sol line 125) and upgradeTo (line 147), callable by the account or its root validator; uninstalling the root validator reverts RootValidatorCannotBeRemoved (src/core/ValidationManager.sol line 178), so the account changes root before removing this validator.

### Checks

- Header facts: this address alone, at block 26,600,000.
- Survey: ModuleInstalled and ModuleUninstalled logs from block 19,000,000 to 26,600,000 leave ECDSAValidator 0x845adb2c as the account's only installed module; no passkey or post-quantum validator is installed.
- Upgrade path: the scaffold's question is settled: the implementation has upgradeTo (src/Kernel.sol line 147), callable by the account or its root validator; the proxy admin slot is empty.
- Team: the verified source names no team, so project stays empty.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-16: filed for issue #2963; code_url points at the implementation's Sourcify page, where its verified source is.
- 2026-12-16: confirmed by parithosh's agent (#2983): root validator, its owner key and changeRootValidator re-read at the block. MEDIUM stands: the owner fixes it by migrating its account.
