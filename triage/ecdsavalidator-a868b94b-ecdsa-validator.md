---
id: ecdsavalidator-a868b94b-ecdsa-validator
format: 2
title: Kernel validator lets a quantum attacker sign as account owners
status: candidate
severity: MEDIUM
justification: One ECDSA owner key per account approves operations; accounts can set another owner or change validator.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xa868b94b286e69c4c21801672e4e19ff3ce95192"
  name: "ECDSAValidator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa868b94b286e69c4c21801672e4e19ff3ce95192#code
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
- id: install
  source: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 19
  - 23
  has: ecdsaValidatorStorage[msg.sender].owner = owner;
  says: onInstall stores an owner for the calling account
  for:
  - action
  - what
  - whose
- id: uninstall
  source: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 25
  - 28
  has: delete ecdsaValidatorStorage[msg.sender];
  says: onUninstall deletes the calling account's owner
  for:
  - action
  - justification
- id: userop-raw
  source: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  file: src/validator/ECDSAValidator.sol
  line: 52
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: validateUserOp succeeds when ECDSA recovers the owner from the raw hash
  for:
  - evidence-1
  - justification
  - what
- id: userop-eth
  source: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 56
  - 58
  has: return SIG_VALIDATION_FAILED_UINT;
  says: otherwise it recovers from the eth-signed hash and fails unless that equals the owner
  for:
  - evidence-1
  - what
- id: sig-raw
  source: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  file: src/validator/ECDSAValidator.sol
  line: 69
  has: if (owner == ECDSA.recover(hash, sig)) {
  says: isValidSignatureWithSender accepts when ECDSA recovers the owner
  for:
  - evidence-2
  - what
- id: sig-eth
  source: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 73
  - 75
  has: return ERC1271_INVALID;
  says: otherwise it recovers from the eth-signed hash and refuses unless that equals the owner
  for:
  - evidence-2
  - what
- id: recover
  source: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  file: lib/solady/src/utils/ECDSA.sol
  line: 70
  has: result := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: recovery calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: precheck
  source: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 85
  - 88
  has: msgSender == ecdsaValidatorStorage[msg.sender].owner,
  says: preCheck approves a call whose sender is the account's stored owner, with no signature
  for:
  - notes
- id: change-root
  source: '0x654f12417cb258e73d4a87aa71b24adac5490f94'
  file: src/Kernel.sol
  line: 135
  has: function changeRootValidator(
  says: the Kernel implementation has changeRootValidator
  for:
  - action
  - justification
- id: root-guard
  source: '0x654f12417cb258e73d4a87aa71b24adac5490f94'
  file: src/core/ValidationManager.sol
  line: 186
  has: revert RootValidatorCannotBeRemoved();
  says: uninstalling the root validator reverts, so an account whose root this is changes root first
  for:
  - action
  - justification
- id: account-id
  call: '0x43990e3f0032665fb7beede35a9c4b7bfdeb597b'
  fn: accountId()(string)
  is: kernel.advanced.v0.3.3
  says: the account is a Kernel v0.3.3 smart account
  for:
  - evidence-3
- id: root
  call: '0x43990e3f0032665fb7beede35a9c4b7bfdeb597b'
  fn: rootValidator()(bytes21)
  is: '0x01a868b94b286e69c4c21801672e4e19ff3ce95192'
  says: the account's root validator is this module
  for:
  - evidence-3
  - what
- id: owner-of-account
  call: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  fn: ecdsaValidatorStorage(address)(address)
  args:
  - '0x43990e3f0032665fb7beede35a9c4b7bfdeb597b'
  is: '0x9d9ab4c2aa689892992ffdeea9dc31784933fc95'
  says: the account's stored owner here
  for:
  - evidence-3
  - whose
- id: owner-eoa
  code: '0x9d9ab4c2aa689892992ffdeea9dc31784933fc95'
  is: empty
  says: that owner has no code at the block
  for:
  - notes
- id: used
  tx: '0x2d95ac65b98cf57546d380d66e79beb2b504c1194f21a8663f371dbf874d1421'
  to: '0x88b33607d841f9f3892e2ec067a64ad43656e9c2'
  ok: true
  says: a bundle with a user operation of that account succeeded in November 2026
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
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

This validator approves user operations and ERC-1271 signatures for each Kernel account that installs it: a signature passes only when ECDSA recovers the stored owner. A quantum attacker who recovers the owner key signs for the account; the account can set another owner or remove this module.

## Evidence

- [validateUserOp](https://etherscan.io/address/0xa868b94b286e69c4c21801672e4e19ff3ce95192#code) accepts only when ECDSA recovers the stored owner from the user-op hash.
- [isValidSignatureWithSender](https://etherscan.io/address/0xa868b94b286e69c4c21801672e4e19ff3ce95192#code) accepts only when ECDSA recovers the stored owner for ERC-1271 requests.
- Kernel account [0x4399…597b](https://etherscan.io/address/0x43990e3f0032665fb7beede35a9c4b7bfdeb597b) has this module as its root validator and stores owner [0x9d9a…fc95](https://etherscan.io/address/0x9d9ab4c2aa689892992ffdeea9dc31784933fc95).

## Reviewer notes

### Mechanism

onInstall (lines 19-23) stores the owner per msg.sender; onUninstall (lines 25-28) deletes it. validateUserOp (lines 46-61) loads the owner (line 50) and accepts only when ECDSA.recover on the userOpHash (line 52) or the eth-signed hash (line 56) equals it. isValidSignatureWithSender (lines 63-78) does the same for ERC-1271 (line 69). preCheck (lines 80-90) lets the stored owner call the account directly without a signature. Kernel v0.3.3 implementation 0x654f1241 has changeRootValidator (src/Kernel.sol line 135), and uninstalling the root validator reverts RootValidatorCannotBeRemoved (src/core/ValidationManager.sol line 186), so an account whose root this is changes root first.

### Checks

- Header facts: this address alone, at block 26,600,000.
- Survey: ModuleInstalled and ModuleUninstalled logs from block 19,000,000 to 26,600,000 leave 120 accounts with this module installed net at the block; none also has a passkey validator installed.
- Ruled out: proxy: the address is not a proxy; the card covers this address alone.
- Team: the verified source names no team, so project stays empty.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-16: filed for issue #2963.
