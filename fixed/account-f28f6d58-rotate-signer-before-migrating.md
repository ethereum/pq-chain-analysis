---
id: account-f28f6d58-rotate-signer-before-migrating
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
  address: '0xf28f6d582b29d26f3e99c67110324e35c1e273de'
  name: Account
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code
  proxy_of: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  copies: 15444
  family: 49a157ce3d241837ca00130f4b0b3af7
  upgradeable: 'no'
value:
  usd: 8375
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
  - project
- id: clone
  code: '0xf28f6d582b29d26f3e99c67110324e35c1e273de'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code, an EIP-1167 clone's size
  for:
  - upgradeable
- id: clone-target
  bytecode: '0xf28f6d582b29d26f3e99c67110324e35c1e273de'
  has: 363d3d373d3d3d363d7305de8ecffcdf28304bfe8f1bb418fbfe6da3fe675af43d82803e903d91602b57fd5bf3
  says: the clone's code fixes its implementation, with no way to change it
  for:
  - upgradeable
- id: uo-recover
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  file: contracts/prebuilts/account/utils/AccountCore.sol
  lines:
  - 215
  - 217
  has: address signer = hash.recover(userOp.signature);
  says: a user operation's signer is recovered with ECDSA and must pass isValidSigner
  for:
  - evidence-1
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
  - what
- id: exec-admin
  call: '0xf28f6d582b29d26f3e99c67110324e35c1e273de'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5abce9f4a6474c0f2709722252baedb3519551d7'
  is: 0x
  says: the admin can call execute directly
  for:
  - what
- id: admins
  call: '0xf28f6d582b29d26f3e99c67110324e35c1e273de'
  fn: getAllAdmins()(address[])
  is:
  - '0x5abce9f4a6474c0f2709722252baedb3519551d7'
  says: the wallet has one admin
  for:
  - action
  - justification
  - what
- id: admin-code
  code: '0x5abce9f4a6474c0f2709722252baedb3519551d7'
  is: empty
  says: the admin is a plain address
  for:
  - action
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf28f6d582b29d26f3e99c67110324e35c1e273de'
  is: '30951060142805351'
  says: the wallet holds 0.031 ETH
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: AccountCore.sol:215-217 and AccountPermissions.sol:145-146 accept only ECDSA-recovered admins; _setAdmin is reached only via signed setPermissionsForSigner or initialize."
  claims: "bd693d5c5e86608cf6fa6e51a5cf972d99726d4fc1edab79efb241e50b0ca564"
related: []
---

## What happens

This thirdweb Account wallet takes user operations and admin changes on an admin's ECDSA signature; its one admin can also call execute directly. If that admin's account takes real code, its signatures stop counting and no admin can be added; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) recovers a user operation's signer with ECDSA and accepts a stored admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) adds or removes admins only on a request whose ECDSA signer is an admin.
- The wallet holds 0.031 ETH [at the block](https://etherscan.io/address/0xf28f6d582b29d26f3e99c67110324e35c1e273de).

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of the thirdweb Account implementation 0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67, which its factory names as accountImplementation. _validateSignature (AccountCore, lines 210-217) recovers the user operation's signer with ECDSA and isValidSigner (lines 90-94) accepts a stored admin; getAllSigners is empty, so no session signers exist. setPermissionsForSigner (AccountPermissions, lines 57-77) requires the request's ECDSA signer (lines 141-147) to be an admin, then sets or removes an admin. execute accepts the EntryPoint or a direct admin call (Account, line 46). If the sole admin, a plain address with nonce 0, took real code, its signatures would stop recovering and no admin could be added, while direct calls from it would still work.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: _validateSignature and verifySignerPermissionRequest recover with ECDSA only (AccountCore 215, AccountPermissions 145).
- Ruled out: a direct path for admin changes: setPermissionsForSigner needs an admin's signature even when an admin sends it; another address cannot call execute.
- Ruled out: a break with nobody migrating: no fixed-gas recovery is read here and the dossier lists no replay for this code.
- Ruled out: the parent card's wallet, 0x79383f1ab202c0f7ad755e298c4ab544296c9fdf, runs another implementation (0xf22175c8...a346), has another admin and holds 4.21 ETH; this wallet's admin and balance are read here separately.
- Ruled out: the family's other clones are separate wallets with their own admins and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
