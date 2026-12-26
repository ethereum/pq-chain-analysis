---
id: managedaccount-6fccbe61-rotate-signer-before-migrating
format: 2
title: ManagedAccount admin must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The signed path recovers an admin with ECDSA; an admin moving to real code rotates first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fccbe61ac1d1c94bb3417ba6d0cfdacff85a5f6'
  name: ManagedAccount
  code: verified
  code_url: https://etherscan.io/address/0x52627d4d3821cf9c8ca496d17cb89ceb02074f54#code
  proxy_of: '0x52627d4d3821cf9c8ca496d17cb89ceb02074f54'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new admin with setPermissionsForSigner, then remove the old one, before moving the admin account to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x52627d4d3821cf9c8ca496d17cb89ceb02074f54'
  file: contracts/prebuilts/account/utils/AccountCore.sol
  lines:
  - 210
  - 225
  has: address signer = hash.recover(userOp.signature);
  says: _validateSignature recovers the signer with ECDSA and passes it to isValidSigner
  for:
  - evidence-1
  - justification
  - what
- id: admin
  source: '0x52627d4d3821cf9c8ca496d17cb89ceb02074f54'
  file: contracts/prebuilts/account/utils/AccountCore.sol
  lines:
  - 90
  - 94
  has: if (_accountPermissionsStorage().isAdmin[_signer]) {
  says: isValidSigner accepts an admin
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0x52627d4d3821cf9c8ca496d17cb89ceb02074f54'
  file: contracts/prebuilts/account/utils/BaseAccount.sol
  lines:
  - 35
  - 44
  has: _requireFromEntryPoint();
  says: validateUserOp requires the entry point before validating the signature
  for:
  - notes
- id: setter
  source: '0x52627d4d3821cf9c8ca496d17cb89ceb02074f54'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  lines:
  - 57
  - 77
  has: _setAdmin(targetSigner, _isAdmin);
  says: setPermissionsForSigner sets or removes an admin
  for:
  - action
- id: setsig
  source: '0x52627d4d3821cf9c8ca496d17cb89ceb02074f54'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  lines:
  - 143
  - 147
  has: success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);
  says: the request passes only if signed by an admin
  for:
  - action
- id: vsig
  source: '0x52627d4d3821cf9c8ca496d17cb89ceb02074f54'
  file: contracts/prebuilts/account/utils/BaseAccount.sol
  lines:
  - 35
  - 44
  has: function validateUserOp(
  says: validateUserOp declaration
  for:
  - what
- id: cname
  source: '0x52627d4d3821cf9c8ca496d17cb89ceb02074f54'
  file: contracts/prebuilts/account/managed/ManagedAccount.sol
  lines:
  - 21
  - 21
  has: contract ManagedAccount is
  says: the contract is ManagedAccount
  for:
  - notes
- id: admins
  call: '0x6fccbe61ac1d1c94bb3417ba6d0cfdacff85a5f6'
  fn: getAllAdmins()(address[])
  is:
  - '0x4A4c282E8d9cd19Ad36bE1144c6e71fdd95d49A7'
  says: getAllAdmins reads this address
  for:
  - what
- id: isadm
  call: '0x6fccbe61ac1d1c94bb3417ba6d0cfdacff85a5f6'
  fn: isAdmin(address)(bool)
  args:
  - '0x4A4c282E8d9cd19Ad36bE1144c6e71fdd95d49A7'
  is: true
  says: that address is an admin
  for:
  - notes
- id: code
  code: '0x4a4c282e8d9cd19ad36be1144c6e71fdd95d49a7'
  is: empty
  says: the admin address holds no code
  for:
  - what
- id: nonce
  nonce: '0x4a4c282e8d9cd19ad36be1144c6e71fdd95d49a7'
  is: 538
  says: the admin address has sent 538 transactions
  for:
  - what
- id: ep
  call: '0x6fccbe61ac1d1c94bb3417ba6d0cfdacff85a5f6'
  fn: entryPoint()(address)
  is: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  says: the entry point the account reads
  for:
  - notes
- id: modif
  source: '0x52627d4d3821cf9c8ca496d17cb89ceb02074f54'
  file: contracts/prebuilts/account/utils/AccountExtension.sol
  lines:
  - 42
  - 47
  has: msg.sender == address(AccountCore(payable(address(this))).entryPoint()) || isAdmin(msg.sender)
  says: the guard accepts the entry point or an admin as caller
  for:
  - evidence-2
  - what
- id: exec
  source: '0x52627d4d3821cf9c8ca496d17cb89ceb02074f54'
  file: contracts/prebuilts/account/utils/AccountExtension.sol
  lines:
  - 113
  - 116
  has: function execute(address _target, uint256 _value, bytes calldata _calldata) external virtual onlyAdminOrEntrypoint
    {
  says: execute carries that guard
  for:
  - evidence-2
  - what
- id: execb
  source: '0x52627d4d3821cf9c8ca496d17cb89ceb02074f54'
  file: contracts/prebuilts/account/utils/AccountExtension.sol
  lines:
  - 119
  - 123
  has: function executeBatch(
  says: executeBatch is declared with that guard on line 123
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL card for the managed-account clone: validateUserOp recovers the signer with
    ECDSA and an admin read through the clone has no code; the refuter objected only that execute and executeBatch
    also accept a direct admin call, which the author now cites as a second way in.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: recover/admin back validateUserOp+isValidSigner, modif/exec back execute's admin-or-entrypoint guard, execb's cited lines (119-123) read in full confirm executeBatch carries the same guard, setsig's whole-function read backs the admin-only replacement."
  claims: "5f470d3658dc864e930cf6c37e2684716ee14ffa0cbcc7c892156c071ce1cbfb"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "f6a79fd7d952c8d82b924e6725ef41481cd37fe37d6094c5186166f0567a306f"
related: []
---

## What happens

validateUserOp recovers the signer with ECDSA, and isValidSigner accepts an admin; an admin can also call execute and executeBatch directly. If that admin's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x52627d4d3821cf9c8ca496d17cb89ceb02074f54#code) recovers the signer with ECDSA and isValidSigner accepts an admin.
- [execute](https://etherscan.io/address/0x52627d4d3821cf9c8ca496d17cb89ceb02074f54#code) takes a direct call from an admin or the entry point.

## Reviewer notes

### Mechanism

recover, admin: the signer recovered from the user operation is accepted when it is an admin. entry, ep: validateUserOp requires the entry point. modif, exec, execb: execute and executeBatch also take a direct call from an admin. admins, isadm, code, nonce: the admin read. setter, setsig: how an admin is replaced.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
