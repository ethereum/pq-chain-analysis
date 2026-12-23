---
id: account-79383f1a-rotate-signer-before-migrating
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
  address: '0x79383f1ab202c0f7ad755e298c4ab544296c9fdf'
  name: Account
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code
  proxy_of: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  copies: 15444
  family: 49a157ce3d241837ca00130f4b0b3af7
  upgradeable: 'no'
value:
  usd: 7604
  whose: users
  basis: held
activity:
  txs_90d: 1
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
  - what
- id: clone
  code: '0x79383f1ab202c0f7ad755e298c4ab544296c9fdf'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code, an EIP-1167 clone's size
  for:
  - upgradeable
- id: clone-target
  bytecode: '0x79383f1ab202c0f7ad755e298c4ab544296c9fdf'
  has: 363d3d373d3d3d363d73f22175c80c6e074c171811c59c6c0087e2a6a3465af43d82803e903d91602b57fd5bf3
  says: the clone's code fixes its implementation, with no way to change it
  for:
  - upgradeable
- id: factory-impl
  call: '0x85e23b94e7f5e9cc1ff78bce78cfb15b81f0df00'
  fn: accountImplementation()(address)
  is: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  says: the wallet's factory deploys this implementation
  for:
  - notes
- id: factory
  call: '0x79383f1ab202c0f7ad755e298c4ab544296c9fdf'
  fn: factory()(address)
  is: '0x85e23b94e7f5e9cc1ff78bce78cfb15b81f0df00'
  says: the wallet's factory
  for:
  - notes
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
  - action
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
  - justification
  - what
- id: exec-direct
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  file: contracts/prebuilts/account/non-upgradeable/Account.sol
  line: 46
  has: 'require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), "Account: not admin or EntryPoint.");'
  says: execute and executeBatch accept the EntryPoint or a direct call from an admin
  for:
  - notes
- id: exec-admin
  call: '0x79383f1ab202c0f7ad755e298c4ab544296c9fdf'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2fd9a6ef47e02641cc1ebd78956dab26f565a8f8'
  is: 0x
  says: the admin can call execute directly and move the wallet's ETH
  for:
  - what
  - whose
- id: exec-other
  call: '0x79383f1ab202c0f7ad755e298c4ab544296c9fdf'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Account: not admin or EntryPoint.'
  says: another address cannot call execute
  for:
  - notes
- id: init
  call: '0x79383f1ab202c0f7ad755e298c4ab544296c9fdf'
  data: '0xd1f57894000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot set another admin
  for:
  - notes
- id: admins
  call: '0x79383f1ab202c0f7ad755e298c4ab544296c9fdf'
  fn: getAllAdmins()(address[])
  is:
  - '0x2fd9a6ef47e02641cc1ebd78956dab26f565a8f8'
  says: the wallet has one admin
  for:
  - action
  - justification
  - what
  - whose
- id: signers
  call: '0x79383f1ab202c0f7ad755e298c4ab544296c9fdf'
  fn: getAllSigners()((address,address[],uint256,uint128,uint128)[])
  is: []
  says: the wallet has no session signers
  for:
  - notes
- id: admin-code
  code: '0x2fd9a6ef47e02641cc1ebd78956dab26f565a8f8'
  is: empty
  says: the admin is a plain address
  for:
  - action
  - justification
  - what
- id: admin-nonce
  nonce: '0x2fd9a6ef47e02641cc1ebd78956dab26f565a8f8'
  is: 0
  says: the admin has nonce 0
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x79383f1ab202c0f7ad755e298c4ab544296c9fdf'
  is: '4213688457721289893'
  says: the wallet holds 4.21 ETH
  for:
  - evidence-3
  - whose
- id: op-tx
  tx: '0xe6742240e055b1882bbad982b8b1330bad7f6437be36cd45100826640d62fe61'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a bundle sent to the EntryPoint succeeded
  for:
  - evidence-3
- id: op-log
  logs: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0x44b58e3e9e1f7eed56aa954d488a1a7aee7ec529790bab15a4dc2135c2b8caea'
  - '0x00000000000000000000000079383f1ab202c0f7ad755e298c4ab544296c9fdf'
  from: 26119751
  to: 26119751
  count: 1
  says: in that bundle the EntryPoint ran a user operation of this wallet
  for:
  - evidence-3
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
- who: r-79383f1a, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: thirdweb Account EIP-1167 clone (implementation 0xf221...a346; 4.21 ETH, its admin''s). User
    operations and setPermissionsForSigner check an ECDSA signature against stored admins, no ERC-1271; setPermissionsForSigner
    needs an admin signature even when sent by the admin or via a self-call through execute. Re-rated LOW -> INFORMATIONAL
    PQ-17 rotate notice, impact liveness: if the sole admin 0x2fd9...a8f8 (EOA, nonce 0) takes real code, no admin
    can be added, though it can still call execute directly. Fix: sign in another plain-address admin first. The
    family''s richest address 0xa2a4...8b3c clones a different implementation and is added as its own row. Refuter
    agreed with no objection.'
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends setPermissionsForSigner (AccountPermissions.sol l.57-77; no caller check: setter-open) itself, outside ERC-4337 validation, after its own wallet vouches for its signature, and names a new admin; the lead's #3781 ruling that a setter the holder signs and sends itself counts."
related: []
---

## What happens

This thirdweb Account wallet runs user operations and admin changes on its one admin's ECDSA signature; the admin, a plain address, can also call execute directly. If the admin's account takes real code, its signatures stop counting and no admin can be added; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) recovers a user operation's signer with ECDSA and accepts an admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The wallet holds 4.21 ETH; the EntryPoint accepted its latest user operation in a [bundle](https://etherscan.io/tx/0xe6742240e055b1882bbad982b8b1330bad7f6437be36cd45100826640d62fe61) at block 26,119,751.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the thirdweb Account implementation 0xf22175c80c6e074c171811c59c6c0087e2a6a346, which its factory 0x85e23b94e7f5e9cc1ff78bce78cfb15b81f0df00 names as accountImplementation. _validateSignature (AccountCore, lines 210-225) recovers the user operation's signer with ECDSA and isValidSigner (lines 90-94) accepts it when it is a stored admin; non-admin session signers need stored permissions, and the wallet has none. setPermissionsForSigner (AccountPermissions, lines 57-105) recovers the request's signer with ECDSA (lines 145-146, 228-230), requires an admin, and adds or removes admins (lines 71-77); apart from initialize, which already ran, it is the only writer of the admin set. execute and executeBatch also accept a direct call from an admin (Account, line 46). The wallet's one admin, 0x2fd9a6ef47e02641cc1ebd78956dab26f565a8f8, is a plain address with nonce 0 that signs user operations. If that account takes real code, ecrecover returns nothing for it, so its user operations and admin-change requests fail, and the account's own isValidSignature stops answering for it; it can still call execute directly from its new code.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: _validateSignature and verifySignerPermissionRequest recover with ECDSA only, and the wallet's isValidSignature (Account, lines 75-79) also recovers its signer with ECDSA; none asks the admin's account.
- Ruled out: a direct path for admin changes: no function sets an admin without an admin's signature (initialize reverts as already initialized); the direct execute path does not change the admin set.
- Ruled out: session signers: getAllSigners is empty at the block, so the admin is the only key.
- Ruled out: a break with nobody migrating: ECDSA recovery here gets all remaining gas and the dossier lists no replay for this code.
- Ruled out: an unused copy: the wallet holds 4.21 ETH and ran a user operation at block 26,119,751.
- Ruled out: the family's other clones (15,444 addresses) are separate wallets with their own admins and are not judged here; the dossier's richest, 0xa2a4bcc34616381e91f304bb18673652d01f8b3c, clones another implementation, 0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67.
- Ruled out: the paymaster 0x6442f4729ee8c890d310ef92845d43184a12ee6a that sponsored the latest user operation has its own cards in findings; its signer is not this wallet's key.
- Ruled out: the old card for this address (LOW) is this row; the rating becomes INFORMATIONAL under the migration-notice rule.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: the admin sends its own signed setPermissionsForSigner and vouches.
