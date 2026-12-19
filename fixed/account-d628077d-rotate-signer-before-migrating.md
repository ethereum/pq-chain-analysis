---
id: account-d628077d-rotate-signer-before-migrating
format: 2
title: thirdweb Account admin key to rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the admin moves its account to real code; it can sign in another admin first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd628077d5114f45e27c63228e6cbdb1e188b2fc4'
  name: Account
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code
  proxy_of: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  copies: 15444
  family: 49a157ce3d241837ca00130f4b0b3af7
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the admin sign a setPermissionsForSigner request adding another plain-address admin before its account
  takes real code.
evidence_level: source
checks:
- id: thirdweb
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  line: 4
  has: /// @author thirdweb
  says: the verified source names thirdweb as its author
  for:
  - project
- id: uo-recover
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  file: contracts/prebuilts/account/utils/AccountCore.sol
  lines:
  - 214
  - 217
  has: address signer = hash.recover(userOp.signature);
  says: a user operation's signer is recovered with ECDSA and must pass isValidSigner
  for:
  - evidence-1
  - justification
  - what
- id: uo-admin
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  file: contracts/prebuilts/account/utils/AccountCore.sol
  lines:
  - 92
  - 94
  has: if (_accountPermissionsStorage().isAdmin[_signer]) {
  says: a recovered signer that is a stored admin is accepted
  for:
  - evidence-1
  - what
- id: perm-recover
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  lines:
  - 145
  - 146
  has: success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);
  says: a permission request counts only if its recovered signer is an admin
  for:
  - evidence-2
  - justification
  - what
- id: perm-set
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  lines:
  - 65
  - 77
  has: _setAdmin(targetSigner, _isAdmin);
  says: setPermissionsForSigner adds or removes an admin once the signature check passes
  for:
  - action
  - evidence-2
  - what
- id: exec-direct
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  file: contracts/prebuilts/account/non-upgradeable/Account.sol
  line: 46
  has: 'require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), "Account: not admin or EntryPoint.");'
  says: execute and executeBatch accept the EntryPoint or a direct call from an admin
  for:
  - notes
- id: clone
  bytecode: '0xd628077d5114f45e27c63228e6cbdb1e188b2fc4'
  has: 363d3d373d3d3d363d73f22175c80c6e074c171811c59c6c0087e2a6a3465af43d82803e903d91602b57fd5bf3
  says: the address is an EIP-1167 clone whose code fixes its implementation, the verified thirdweb Account
  for:
  - notes
- id: admins
  call: '0xd628077d5114f45e27c63228e6cbdb1e188b2fc4'
  fn: getAllAdmins()(address[])
  is:
  - '0xdc91b2c69a6dc84e9a04a9eec719385d609d116f'
  says: the wallet has one admin
  for:
  - action
  - what
- id: admin-code
  code: '0xdc91b2c69a6dc84e9a04a9eec719385d609d116f'
  is: empty
  says: the admin is a plain address
  for:
  - action
  - justification
  - what
- id: exec-admin
  call: '0xd628077d5114f45e27c63228e6cbdb1e188b2fc4'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xdc91b2c69a6dc84e9a04a9eec719385d609d116f'
  is: 0x
  says: the admin can call execute directly
  for:
  - what
- id: signers
  call: '0xd628077d5114f45e27c63228e6cbdb1e188b2fc4'
  fn: getAllSigners()((address,address[],uint256,uint128,uint128)[])
  is: []
  says: the wallet has no session signers
  for:
  - notes
- id: nonce-now
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xd628077d5114f45e27c63228e6cbdb1e188b2fc4'
  - 0
  is: 0
  says: 'the EntryPoint nonce of this wallet is 0: no user operation has run on key 0'
  for:
  - what
- id: nonce-before
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xd628077d5114f45e27c63228e6cbdb1e188b2fc4'
  - 0
  at: 23000000
  is: 0
  says: the same nonce was 0 at block 23,000,000
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd628077d5114f45e27c63228e6cbdb1e188b2fc4'
  is: '1000000000'
  says: the wallet holds 1 gwei of ETH
  for:
  - what
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd628077d5114f45e27c63228e6cbdb1e188b2fc4'
  is: '46373595580466'
  says: its EntryPoint deposit is about 0.00005 ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: setter-open
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  line: 57
  has: function setPermissionsForSigner(SignerPermissionRequest calldata _req, bytes calldata _signature) external {
  says: setPermissionsForSigner has no caller check, so the admin may send it itself
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setPermissionsForSigner (AccountPermissions.sol:57) is the only admin-change path and needs an admin ECDSA signature; user ops are ECDSA-only, so a migrated admin cannot add one."
  claims: "0d93002f3a85fcd620ab320b733a90cef1bc6b6f7e970d174e7b8b333b91efe9"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends setPermissionsForSigner (AccountPermissions.sol l.57-77; no caller check: setter-open) itself, outside ERC-4337 validation, after its own wallet vouches for its signature, and names a new admin; the lead's #3781 ruling that a setter the holder signs and sends itself counts."
related: []
---

## What happens

This thirdweb Account wallet takes user operations and admin changes on its one admin's ECDSA signature; that plain-address admin can also call execute. It is idle: its EntryPoint nonce is 0 and it holds dust. If the admin takes real code, no admin can be added; EIP-7702 keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) recovers a user operation's signer with ECDSA and accepts a stored admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) changes admins only on a request whose ECDSA signer is an admin.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of the thirdweb Account implementation 0xf22175c80c6e074c171811c59c6c0087e2a6a346 (same implementation as the filed card for 0x79383f1a...). _validateSignature recovers a user operation's signer with ECDSA and isValidSigner accepts a stored admin. setPermissionsForSigner recovers its request's signer with ECDSA and requires an admin. execute accepts the EntryPoint or an admin calling directly. Here the single admin is a plain address; no session signers; the wallet is idle.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: the recovery lines cited have none.
- Ruled out: session signers: getAllSigners is empty at the block.
- Ruled out: other clones of this code are separate wallets with their own admins and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: the admin sends its own signed setPermissionsForSigner and vouches.
