---
id: ecdsavalidator-d9ab5096-ecdsa-validator
format: 2
title: Kernel v2 validator lets a quantum attacker sign for accounts
status: candidate
severity: MEDIUM
justification: One ECDSA owner key per account approves operations; accounts can set another owner or validator.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xd9ab5096a832b9ce79914329daee236f8eea0390"
  name: "ECDSAValidator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd9ab5096a832b9ce79914329daee236f8eea0390#code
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
action: Ship a post-quantum validator so Kernel v2 accounts can replace this validator or set a new owner.
evidence_level: source
checks:
- id: store
  source: '0xd9ab5096a832b9ce79914329daee236f8eea0390'
  file: src/validator/ECDSAValidator.sol
  line: 36
  has: address owner = ecdsaValidatorStorage[_userOp.sender].owner;
  says: validateUserOp reads the owner stored for the operation's account
  for:
  - evidence-1
  - what
  - whose
- id: rec-op
  source: '0xd9ab5096a832b9ce79914329daee236f8eea0390'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 38
  - 42
  has: if (owner == ECDSA.recover(hash, _userOp.signature)) {
  says: validateUserOp accepts only when ECDSA recovers that owner
  for:
  - evidence-1
  - justification
  - what
- id: rec-sig
  source: '0xd9ab5096a832b9ce79914329daee236f8eea0390'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 47
  - 54
  has: if (owner == ECDSA.recover(hash, signature)) {
  says: validateSignature accepts only when ECDSA recovers the calling account's owner
  for:
  - evidence-1
  - what
- id: enable
  source: '0xd9ab5096a832b9ce79914329daee236f8eea0390'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 23
  - 28
  has: ecdsaValidatorStorage[msg.sender].owner = owner;
  says: each account sets its own owner by calling enable
  for:
  - action
  - evidence-2
  - what
  - whose
- id: disable
  source: '0xd9ab5096a832b9ce79914329daee236f8eea0390'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 19
  - 21
  has: delete ecdsaValidatorStorage[msg.sender];
  says: each account deletes its own owner by calling disable
  for:
  - action
  - evidence-2
  - justification
- id: validcaller
  source: '0xd9ab5096a832b9ce79914329daee236f8eea0390'
  file: src/validator/ECDSAValidator.sol
  line: 60
  has: return ecdsaValidatorStorage[msg.sender].owner == _caller;
  says: validCaller approves a direct caller that is the account's stored owner, with no signature
  for:
  - notes
- id: default
  call: '0x99f1065f0a9b0900e0d27b100b49418028fc420e'
  fn: getDefaultValidator()(address)
  is: '0xd9ab5096a832b9ce79914329daee236f8eea0390'
  says: a Kernel account in use has this module as its default validator
  for:
  - evidence-3
- id: owner
  call: '0xd9ab5096a832b9ce79914329daee236f8eea0390'
  fn: ecdsaValidatorStorage(address)(address)
  args:
  - '0x99f1065f0a9b0900e0d27b100b49418028fc420e'
  is: '0xe7f1e3ff0a19d66b76001fb3fd2e238634a213a1'
  says: the owner stored for that account
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd9ab5096a832b9ce79914329daee236f8eea0390'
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

This validator approves user operations and ERC-1271 signatures for each Kernel v2 account that uses it: a signature passes only when ECDSA recovers the stored owner. A quantum attacker who recovers the owner key signs for the account; the account can replace its validator or set another owner.

## Evidence

- [validateUserOp and validateSignature](https://etherscan.io/address/0xd9ab5096a832b9ce79914329daee236f8eea0390#code) accept only when ECDSA recovers the account's stored owner.
- [enable and disable](https://etherscan.io/address/0xd9ab5096a832b9ce79914329daee236f8eea0390#code) let each account set or delete its own owner.
- Kernel account [0x99f1…420e](https://etherscan.io/address/0x99f1065f0a9b0900e0d27b100b49418028fc420e) uses this module as its default validator and stores owner [0xe7f1…13a1](https://etherscan.io/address/0xe7f1e3ff0a19d66b76001fb3fd2e238634a213a1).

## Reviewer notes

### Mechanism

enable (lines 23-28) stores ecdsaValidatorStorage[msg.sender].owner; disable (lines 19-21) deletes it. validateUserOp (lines 30-44) reads the owner for _userOp.sender (line 36) and accepts when ECDSA.recover of the eth-signed or raw hash equals it (lines 38-42). validateSignature (lines 46-57) reads the owner for msg.sender (line 47) and accepts on the same ECDSA recoveries (lines 47-54). validCaller (lines 59-61) returns true when the caller is the stored owner, a direct path without a signature.

### Checks

- Header facts: this address alone, at block 26,600,000.
- Survey: no ModuleInstalled events for this module from block 19,000,000 to 26,600,000; Kernel v2 accounts use it without emitting that event, so the survey gives no install count. Account 0x99f1065f is a live Kernel 0.2.3 account with this module as its default validator (existing PQ-19 card).
- Ruled out: proxy: the address is not a proxy; the card covers this address alone.
- Team: the verified source names no team, so project stays empty.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-16: filed for issue #2963.
