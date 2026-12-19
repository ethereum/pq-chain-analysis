---
id: account-a2a4bcc3-rotate-signer-before-migrating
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
  address: '0xa2a4bcc34616381e91f304bb18673652d01f8b3c'
  name: Account
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code
  proxy_of: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  copies: 1
  upgradeable: 'no'
value:
  usd: 199802
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have the admin sign a setPermissionsForSigner request adding another plain-address admin before its account
  takes real code.
evidence_level: source
checks:
- id: thirdweb
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  line: 4
  has: /// @author thirdweb
  says: the verified source names thirdweb as its author
  for:
  - what
- id: clone
  code: '0xa2a4bcc34616381e91f304bb18673652d01f8b3c'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code, an EIP-1167 clone's size
  for:
  - upgradeable
- id: clone-target
  bytecode: '0xa2a4bcc34616381e91f304bb18673652d01f8b3c'
  has: 363d3d373d3d3d363d7305de8ecffcdf28304bfe8f1bb418fbfe6da3fe675af43d82803e903d91602b57fd5bf3
  says: the clone's code fixes its implementation, with no way to change it
  for:
  - upgradeable
- id: factory-impl
  call: '0xfc233ef93f997000208158db1cfbdd30d15233c4'
  fn: accountImplementation()(address)
  is: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  says: the wallet's factory deploys this implementation
  for:
  - notes
- id: factory
  call: '0xa2a4bcc34616381e91f304bb18673652d01f8b3c'
  fn: factory()(address)
  is: '0xfc233ef93f997000208158db1cfbdd30d15233c4'
  says: the wallet's factory
  for:
  - notes
- id: uo-recover
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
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
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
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
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  lines:
  - 145
  - 146
  has: success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);
  says: a permission request counts only if its recovered signer is an admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: perm-set
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  lines:
  - 65
  - 77
  has: _setAdmin(targetSigner, _isAdmin);
  says: setPermissionsForSigner adds or removes an admin once the signature check passes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-direct
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  file: contracts/prebuilts/account/non-upgradeable/Account.sol
  line: 46
  has: 'require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), "Account: not admin or EntryPoint.");'
  says: execute and executeBatch accept the EntryPoint or a direct call from an admin
  for:
  - notes
- id: exec-admin
  call: '0xa2a4bcc34616381e91f304bb18673652d01f8b3c'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xdbf3c8664d01db4852b4ba47c741ee3599548b76'
  is: 0x
  says: the admin can call execute directly and move the wallet's ETH
  for:
  - what
- id: exec-admin-usdt
  call: '0xa2a4bcc34616381e91f304bb18673652d01f8b3c'
  data: '0xb61d27f6000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000002e90ee1e2000000000000000000000000000000000000000000000000000000000'
  from: '0xdbf3c8664d01db4852b4ba47c741ee3599548b76'
  is: 0x
  says: the admin can call execute directly and transfer the wallet's whole USDT balance
  for:
  - evidence-3
  - whose
- id: exec-other
  call: '0xa2a4bcc34616381e91f304bb18673652d01f8b3c'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Account: not admin or EntryPoint.'
  says: another address cannot call execute
  for:
  - notes
- id: init
  call: '0xa2a4bcc34616381e91f304bb18673652d01f8b3c'
  data: '0xd1f57894000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot set another admin
  for:
  - notes
- id: admins
  call: '0xa2a4bcc34616381e91f304bb18673652d01f8b3c'
  fn: getAllAdmins()(address[])
  is:
  - '0xdbf3c8664d01db4852b4ba47c741ee3599548b76'
  says: the wallet has one admin
  for:
  - action
  - justification
  - what
  - whose
- id: signers
  call: '0xa2a4bcc34616381e91f304bb18673652d01f8b3c'
  fn: getAllSigners()((address,address[],uint256,uint128,uint128)[])
  is: []
  says: the wallet has no session signers
  for:
  - notes
- id: admin-code
  code: '0xdbf3c8664d01db4852b4ba47c741ee3599548b76'
  is: empty
  says: the admin is a plain address
  for:
  - action
  - justification
  - what
- id: admin-nonce
  nonce: '0xdbf3c8664d01db4852b4ba47c741ee3599548b76'
  is: 0
  says: the admin has nonce 0
  for:
  - notes
- id: ep-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xa2a4bcc34616381e91f304bb18673652d01f8b3c'
  - 0
  is: '0'
  says: the wallet's EntryPoint nonce for key 0 is 0
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa2a4bcc34616381e91f304bb18673652d01f8b3c'
  is: '200000020000'
  says: the wallet holds 200,000.02 USDT
  for:
  - evidence-3
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa2a4bcc34616381e91f304bb18673652d01f8b3c'
  is: '1000000000300'
  says: the wallet holds 0.000001 ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a2a4bcc3, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: thirdweb Account EIP-1167 clone of 0x05de...fe67 (200,000.02 USDT, its
    holder''s). User operations and setPermissionsForSigner accept only its one admin''s ECDSA signature (no ERC-1271);
    a self-call through execute still needs that signature, so if the admin 0xdbf3...8b76 (EOA, nonce 0) takes real
    code no admin can be added; it can still call execute directly. INFORMATIONAL PQ-17 rotate notice, impact liveness,
    consistent with account-79383f1a. Refuter agreed with no objection (it simulated the factory''s onSignerAdded
    for the fix).'
related: []
---

## What happens

This thirdweb Account wallet runs user operations and admin changes on its one admin's ECDSA signature; the admin, a plain address, can also call execute directly. If the admin's account takes real code, its signatures stop counting and no admin can be added; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) recovers a user operation's signer with ECDSA and accepts an admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The [wallet](https://etherscan.io/address/0xa2a4bcc34616381e91f304bb18673652d01f8b3c) holds 200,000.02 USDT, which its admin can move by calling execute directly.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the thirdweb Account implementation 0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67, which its factory 0xfc233ef93f997000208158db1cfbdd30d15233c4 names as accountImplementation. _validateSignature (AccountCore, lines 210-225) recovers the user operation's signer with ECDSA and isValidSigner (lines 90-94) accepts it when it is a stored admin; non-admin session signers need stored permissions, and the wallet has none. setPermissionsForSigner (AccountPermissions, lines 57-105) recovers the request's signer with ECDSA (lines 145-146, 228-230), requires an admin, and adds or removes admins (lines 71-77); apart from initialize, which already ran, it is the only writer of the admin set. execute and executeBatch also accept a direct call from an admin (Account, line 46), so a sole admin whose account takes real code keeps moving the wallet's tokens and ETH by calling execute, but can no longer sign user operations or admin changes. The wallet has one admin, 0xdbf3c8664d01db4852b4ba47c741ee3599548b76, a plain address with nonce 0, and holds 200,000.02 USDT; its EntryPoint nonce for key 0 is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an admin with code: _validateSignature and verifySignerPermissionRequest recover with ECDSA only, and the wallet's isValidSignature (Account, lines 75-79) also recovers its signer with ECDSA; none asks the admin's account.
- Ruled out: a direct path for admin changes: no function sets an admin without an admin's signature (initialize reverts as already initialized); the direct execute path does not change the admin set.
- Ruled out: session signers: getAllSigners is empty at the block, so the admin is the only key.
- Ruled out: a break with nobody migrating: ECDSA recovery here gets all remaining gas and the dossier lists no replay for this code.
- Ruled out: a locked balance: the admin's direct execute call moves the whole USDT balance and the ETH, with all gas forwarded, so impact is liveness.
- Ruled out: an unused copy: the wallet holds 200,000.02 USDT; its admin has nonce 0 and its EntryPoint nonce for key 0 is 0.
- Ruled out: a different analysis from the filed card for 0x79383f1ab202c0f7ad755e298c4ab544296c9fdf: this implementation has the same admin check, permission request and execute lines, and the card agrees with it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
