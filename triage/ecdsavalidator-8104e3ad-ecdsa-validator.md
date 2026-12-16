---
id: ecdsavalidator-8104e3ad-ecdsa-validator
format: 2
title: Kernel validator lets a quantum attacker sign for accounts that use it
status: candidate
severity: MEDIUM
justification: One ECDSA owner key per account approves operations; accounts can change validator or uninstall it.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x8104e3ad430ea6d354d013a6789fdfc71e671c43"
  name: "ECDSAValidator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8104e3ad430ea6d354d013a6789fdfc71e671c43#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Ship a post-quantum validator so Kernel owners can change their root validator and uninstall this one.
evidence_level: source
checks:
- id: store
  source: '0x8104e3ad430ea6d354d013a6789fdfc71e671c43'
  file: src/validator/ECDSAValidator.sol
  line: 56
  has: address owner = ecdsaValidatorStorage[msg.sender].owner;
  says: validateUserOp reads the owner stored for the calling account
  for:
  - what
  - whose
- id: recover-op
  source: '0x8104e3ad430ea6d354d013a6789fdfc71e671c43'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 56
  - 66
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: validateUserOp accepts only when ECDSA recovers the stored owner from the hash or its eth-signed form
  for:
  - evidence-1
  - justification
  - what
- id: recover-sig
  source: '0x8104e3ad430ea6d354d013a6789fdfc71e671c43'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 75
  - 84
  has: if (owner == ECDSA.recover(hash, sig)) {
  says: isValidSignatureWithSender accepts only when ECDSA recovers the stored owner
  for:
  - evidence-2
  - what
- id: install
  source: '0x8104e3ad430ea6d354d013a6789fdfc71e671c43'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 26
  - 31
  has: ecdsaValidatorStorage[msg.sender].owner = owner;
  says: onInstall stores the owner the calling account gives
  for:
  - action
  - justification
- id: uninstall
  source: '0x8104e3ad430ea6d354d013a6789fdfc71e671c43'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 33
  - 36
  has: delete ecdsaValidatorStorage[msg.sender];
  says: onUninstall deletes the calling account's owner, so a new one can be installed
  for:
  - action
  - justification
- id: change-root
  source: '0xd830d15d3dc0c269f3dbaa0f3e8626d33cfdabe1'
  file: src/Kernel.sol
  line: 125
  has: function changeRootValidator(
  says: the Kernel implementation has changeRootValidator
  for:
  - action
  - justification
- id: root-guard
  source: '0xd830d15d3dc0c269f3dbaa0f3e8626d33cfdabe1'
  file: src/core/ValidationManager.sol
  line: 178
  has: revert RootValidatorCannotBeRemoved();
  says: uninstalling the root validator reverts, so an account whose root this is changes root first
  for:
  - action
  - justification
- id: root
  call: '0x77c96623065dcdb53e8bc629a624a0dd1d4db643'
  fn: rootValidator()(bytes21)
  is: '0x018104e3ad430ea6d354d013a6789fdfc71e671c43'
  says: the Kernel account's root validator is this module
  for:
  - evidence-3
- id: owner
  call: '0x8104e3ad430ea6d354d013a6789fdfc71e671c43'
  fn: ecdsaValidatorStorage(address)(address)
  args:
  - '0x77c96623065dcdb53e8bc629a624a0dd1d4db643'
  is: '0x2b6e03a177563bdc625a6557200b7922e0b25cec'
  says: the owner stored for that account
  for:
  - evidence-3
- id: accbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x77c96623065dcdb53e8bc629a624a0dd1d4db643'
  is: '127087105328393673'
  says: the Kernel account holds 0.127 ETH; the module holds none
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8104e3ad430ea6d354d013a6789fdfc71e671c43'
  is: '0'
  says: the module holds no ETH; the money is in the accounts that use it
  for:
  - whose
sources:
- who: "skylenet:T-01a27bce-c74f-7105-abdb-3ce3fc27bff5"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This validator approves operations and ERC-1271 signatures for each Kernel account that uses it: a signature passes only when ECDSA recovers the stored owner. A quantum attacker who recovers the owner key signs for the account; the account can change its root validator or remove this module.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x8104e3ad430ea6d354d013a6789fdfc71e671c43#code) reads the stored owner and accepts only an ECDSA recovery.
- [isValidSignatureWithSender](https://etherscan.io/address/0x8104e3ad430ea6d354d013a6789fdfc71e671c43#code) does the same for ERC-1271 requests.
- Account [0x77c9…b643](https://etherscan.io/address/0x77c96623065dcdb53e8bc629a624a0dd1d4db643) uses this module as its root validator and stores owner [0x2b6e…5cec](https://etherscan.io/address/0x2b6e03a177563bdc625a6557200b7922e0b25cec).

## Reviewer notes

### Mechanism

onInstall (lines 26-31) stores the owner per msg.sender; onUninstall (lines 33-36) deletes it. validateUserOp (lines 50-67) loads the owner (line 56) and returns success only when ECDSA.recover on the userOpHash (line 58) or the eth-signed hash (line 62) equals it. isValidSignatureWithSender (lines 69-85) does the same for ERC-1271 (line 76). The Kernel implementation 0xd830d15d has changeRootValidator (src/Kernel.sol line 125), and uninstalling the root validator reverts RootValidatorCannotBeRemoved (src/core/ValidationManager.sol line 178), so an account whose root this is changes root first.

### Checks

- Header facts: this address alone, at block 26,600,000.
- Survey: ModuleInstalled and ModuleUninstalled logs from block 19,000,000 to 26,600,000 leave 45 accounts with this module installed net at the block; none also has a passkey validator installed.
- Ruled out: proxy or copies: the address is not a proxy and no other address runs this code.
- Team: the verified source names no team, so project stays empty.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-15: filed for issue #2963.
