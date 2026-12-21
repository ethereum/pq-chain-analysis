---
id: account-c4c23587-rotate-signer-before-migrating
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
  address: '0xc4c23587daf8b519b4fa1d36b9db9e3852112c9c'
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
  has: /// @author thirdweb
  says: the verified source names thirdweb as its author
  line: 4
  for:
  - project
  - what
- id: clone
  code: '0xc4c23587daf8b519b4fa1d36b9db9e3852112c9c'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code, an EIP-1167 clone's size
  for:
  - notes
- id: clone-target
  bytecode: '0xc4c23587daf8b519b4fa1d36b9db9e3852112c9c'
  has: 363d3d373d3d3d363d73f22175c80c6e074c171811c59c6c0087e2a6a3465af43d82803e903d91602b57fd5bf3
  says: the clone's code fixes its implementation, with no way to change it
  for:
  - notes
- id: factory
  call: '0xc4c23587daf8b519b4fa1d36b9db9e3852112c9c'
  fn: factory()(address)
  is: '0x85e23b94e7f5e9cc1ff78bce78cfb15b81f0df00'
  says: the wallet's factory
  for:
  - notes
- id: factory-impl
  call: '0x85e23b94e7f5e9cc1ff78bce78cfb15b81f0df00'
  fn: accountImplementation()(address)
  is: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  says: the factory deploys the implementation this clone runs
  for:
  - what
- id: uo-recover
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  file: contracts/prebuilts/account/utils/AccountCore.sol
  has: address signer = hash.recover(userOp.signature);
  says: a user operation's signer is recovered with ECDSA and must pass isValidSigner
  lines:
  - 214
  - 217
  for:
  - evidence-1
  - justification
  - what
- id: uo-admin
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  file: contracts/prebuilts/account/utils/AccountCore.sol
  has: if (_accountPermissionsStorage().isAdmin[_signer]) {
  says: a recovered signer that is a stored admin is accepted
  lines:
  - 92
  - 94
  for:
  - evidence-1
  - what
- id: perm-recover
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  has: success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);
  says: a permission request counts only if its recovered signer is an admin
  lines:
  - 145
  - 146
  for:
  - evidence-2
  - justification
  - what
- id: perm-set
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  has: _setAdmin(targetSigner, _isAdmin);
  says: setPermissionsForSigner adds or removes an admin once the signature check passes
  lines:
  - 65
  - 77
  for:
  - action
  - evidence-2
  - what
- id: exec-direct
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  file: contracts/prebuilts/account/non-upgradeable/Account.sol
  has: 'require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), "Account: not admin or EntryPoint.");'
  says: execute and executeBatch accept the EntryPoint or a direct call from an admin
  line: 46
  for:
  - what
- id: exec-admin
  call: '0xc4c23587daf8b519b4fa1d36b9db9e3852112c9c'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x95337085ddd694bae405aeba8987cdd40ab091fc'
  is: 0x
  says: the admin can call execute directly
  for:
  - what
- id: exec-other
  call: '0xc4c23587daf8b519b4fa1d36b9db9e3852112c9c'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Account: not admin or EntryPoint.'
  says: another address cannot call execute
  for:
  - what
- id: admins
  call: '0xc4c23587daf8b519b4fa1d36b9db9e3852112c9c'
  fn: getAllAdmins()(address[])
  is:
  - '0x95337085ddd694bae405aeba8987cdd40ab091fc'
  says: the wallet has one admin
  for:
  - action
  - what
- id: signers
  call: '0xc4c23587daf8b519b4fa1d36b9db9e3852112c9c'
  fn: getAllSigners()((address,address[],uint256,uint128,uint128)[])
  is: []
  says: the wallet has no session signers
  for:
  - notes
- id: admin-code
  code: '0x95337085ddd694bae405aeba8987cdd40ab091fc'
  is: empty
  says: the admin is a plain address
  for:
  - action
  - justification
  - what
- id: admin-nonce
  nonce: '0x95337085ddd694bae405aeba8987cdd40ab091fc'
  is: 0
  says: the admin address has sent no transaction
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc4c23587daf8b519b4fa1d36b9db9e3852112c9c'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
  - what
- id: eth-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc4c23587daf8b519b4fa1d36b9db9e3852112c9c'
  is: '0'
  at: 26100000
  says: it held no ETH at an earlier block either
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: AccountCore 214-217 recovers the userOp signer by ECDSA and 92-94 accepts a stored admin; setPermissionsForSigner (AccountPermissions 145-146) needs an ECDSA admin; checks ok."
  claims: "c423832a4c9feabe93b2837c92cd2cca7f7a95e965f36d0a6729cae5e22efdaa"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends setPermissionsForSigner (AccountPermissions.sol l.57-77; no caller check: setter-open) itself, outside ERC-4337 validation, after its own wallet vouches for its signature, and names a new admin; the lead's #3781 ruling that a setter the holder signs and sends itself counts."
related: []
---

## What happens

This thirdweb Account wallet trusts its one admin's ECDSA signature for user operations and admin changes; it holds no ETH at the block. If that plain-address admin's account takes real code, its signatures stop counting; a direct call still works. An EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) recovers a user operation's signer with ECDSA and accepts an admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The [wallet](https://etherscan.io/address/0xc4c23587daf8b519b4fa1d36b9db9e3852112c9c) holds no ETH at block 26,438,999, and its admin address has sent no transaction.

## Reviewer notes

### Mechanism

Clone of the thirdweb Account implementation 0xf22175c80c6e074c171811c59c6c0087e2a6a346, which its factory names. _validateSignature (AccountCore 210-225) recovers the user operation signer with ECDSA; isValidSigner (90-94) accepts a stored admin. setPermissionsForSigner (AccountPermissions 57-105) recovers the request signer with ECDSA (145-146), requires an admin and adds or removes admins. execute accepts the EntryPoint or an admin caller (Account 46). Same code as the parent card; this address has its own admin, no session signers and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: the same implementation recovers with ECDSA only (see the parent card's reading).
- Ruled out: use: whether this wallet ran a user operation recently is not shown; only its ETH balance (zero at the block and at 26,100,000) and its admin (nonce 0) were read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: the admin sends its own signed setPermissionsForSigner and vouches.
