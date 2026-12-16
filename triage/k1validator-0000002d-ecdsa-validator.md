---
id: k1validator-0000002d-ecdsa-validator
format: 2
title: Nexus validator lets a quantum attacker sign as smart account owners
status: candidate
severity: MEDIUM
justification: One ECDSA owner key per Nexus account approves operations; accounts can change owner or remove this module.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x0000002d6db27c52e3c11c1cf24072004ac75cba"
  name: "K1Validator"
  project: biconomy
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0000002d6db27c52e3c11c1cf24072004ac75cba#code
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
action: Ship a post-quantum validator so Nexus owners can install it and uninstall K1Validator.
evidence_level: source
checks:
- id: owner
  source: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  file: contracts/modules/validators/K1Validator.sol
  lines:
  - 74
  - 84
  has: smartAccountOwners[msg.sender] = newOwner;
  says: onInstall stores the owner for the calling account
  for:
  - action
  - what
  - whose
- id: uninstall
  source: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  file: contracts/modules/validators/K1Validator.sol
  lines:
  - 89
  - 92
  has: delete smartAccountOwners[msg.sender];
  says: onUninstall deletes the calling account's owner
  for:
  - action
  - justification
- id: transfer
  source: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  file: contracts/modules/validators/K1Validator.sol
  lines:
  - 96
  - 100
  has: smartAccountOwners[msg.sender] = newOwner;
  says: transferOwnership changes the calling account's owner
  for:
  - action
  - evidence-2
- id: validateuserop
  source: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  file: contracts/modules/validators/K1Validator.sol
  lines:
  - 143
  - 145
  has: 'return _validateSignatureForOwner(smartAccountOwners[userOp.sender], userOpHash, userOp.signature) ? VALIDATION_SUCCESS : VALIDATION_FAILED;'
  says: validateUserOp checks the signature against the owner stored for the account
  for:
  - evidence-1
  - what
- id: validateforowner
  source: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  file: contracts/modules/validators/K1Validator.sol
  lines:
  - 244
  - 250
  has: if (_recoverSigner(hash, signature) == owner) return true;
  says: the owner check recovers the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  file: contracts/modules/validators/K1Validator.sol
  lines:
  - 214
  - 216
  has: return hash.tryRecover(signature);
  says: tryRecover recovers the signer with secp256k1 ECDSA
  for:
  - what
- id: erc1271
  source: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  file: contracts/modules/validators/K1Validator.sol
  lines:
  - 222
  - 225
  has: return _validateSignatureForOwner(smartAccountOwners[msg.sender], hash, signature);
  says: ERC-1271 requests check the account's stored owner through the same ECDSA recovery
  for:
  - evidence-3
  - what
- id: team
  source: '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  file: contracts/modules/validators/K1Validator.sol
  line: 12
  has: developed by Biconomy
  says: the verified source names Biconomy as its developer
  for:
  - project
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0000002d6db27c52e3c11c1cf24072004ac75cba'
  is: '0'
  says: the module holds no ETH; the money is in the accounts that use it
  for:
  - whose
sources:
- who: "skylenet:T-01a27bce-c74f-7105-abdb-3ce3fc27bff5"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This validator approves user operations and ERC-1271 signatures for each Nexus account that installs it: a signature passes only when ECDSA recovers the stored owner. A quantum attacker who recovers the owner key signs for the account; the account can change its owner or remove this module.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x0000002d6db27c52e3c11c1cf24072004ac75cba#code) checks the signature against the owner stored for the account.
- [_validateSignatureForOwner](https://etherscan.io/address/0x0000002d6db27c52e3c11c1cf24072004ac75cba#code) recovers the signature with ECDSA and compares it with that owner.
- The [ERC-1271 path](https://etherscan.io/address/0x0000002d6db27c52e3c11c1cf24072004ac75cba#code) uses the same owner check for message signatures.

## Reviewer notes

### Mechanism

onInstall (lines 74-84) stores smartAccountOwners[msg.sender]; onUninstall (lines 89-92) deletes it; transferOwnership (lines 96-100) replaces it for the calling account. validateUserOp (lines 143-145) calls _validateSignatureForOwner with smartAccountOwners[userOp.sender]; _validateSignatureForOwner (lines 244-250) compares _recoverSigner(hash) and _recoverSigner(ethSignedHash) with the owner; _recoverSigner (lines 214-216) calls hash.tryRecover (Solady ECDSA). ERC-1271 requests go through _erc1271IsValidSignatureNowCalldata (lines 222-225), which calls the same _validateSignatureForOwner.

### Checks

- Header facts: this address alone, at block 26,600,000.
- Survey: no ModuleInstalled events for this module from block 19,000,000 to 26,600,000; Nexus v1.0.1 accounts use it as their default validator without emitting that event, so the survey gives no install count.
- Ruled out: proxy: the address is not a proxy; the card covers this address alone.
- Team: the verified source names Biconomy as its developer (line 12), so project is biconomy.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-16: filed for issue #2963.

### Questions

- How many Nexus accounts use this validator at the block? Nexus v1.0.1 bootstrap does not emit ModuleInstalled, so the survey could not count them.
