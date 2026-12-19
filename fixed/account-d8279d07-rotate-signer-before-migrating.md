---
id: account-d8279d07-rotate-signer-before-migrating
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
  address: '0xd8279d07f291e125e9f9b8d2560120350763afbc'
  name: Account
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code
  proxy_of: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  copies: 15444
  family: 49a157ce3d241837ca00130f4b0b3af7
value:
  usd: 1729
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
  - what
- id: clone
  bytecode: '0xd8279d07f291e125e9f9b8d2560120350763afbc'
  has: 363d3d373d3d3d363d7305de8ecffcdf28304bfe8f1bb418fbfe6da3fe675af43d82803e903d91602b57fd5bf3
  says: the wallet is an EIP-1167 clone of 0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67
  for:
  - what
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
  - what
- id: admins
  call: '0xd8279d07f291e125e9f9b8d2560120350763afbc'
  fn: getAllAdmins()(address[])
  is:
  - '0xe6d57e78a23d9662276c376c5c4faf44db9a8159'
  says: the wallet has one admin
  for:
  - action
  - justification
  - what
- id: admin-code
  code: '0xe6d57e78a23d9662276c376c5c4faf44db9a8159'
  is: empty
  says: the admin is a plain address
  for:
  - action
  - justification
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd8279d07f291e125e9f9b8d2560120350763afbc'
  is: '1698607771'
  says: the wallet holds 1,698.607771 USDC
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd8279d07f291e125e9f9b8d2560120350763afbc'
  is: '31000000'
  says: the wallet holds 31 USDT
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
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: AccountCore 214-217 and AccountPermissions 145-146 recover via ECDSA; _setAdmin is reached only by the signed setPermissionsForSigner; the one admin has no code."
  claims: "fa17ca6c625fb3e74f043ba104dafc3fec14cdfe0b0983947d24b2b1e984d610"
related: []
---

## What happens

This thirdweb Account wallet accepts user operations and admin changes only on an admin's ECDSA signature; its one admin is a plain address. If that admin's account takes real code, its signatures stop counting and no admin can be added; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) recovers a user operation's signer with ECDSA and accepts a stored admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The wallet holds 1,698.61 USDC and 31 USDT at the block: [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xd8279d07f291e125e9f9b8d2560120350763afbc).

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the thirdweb Account implementation 0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67. _validateSignature (AccountCore, lines 210-225) recovers the user operation's signer with ECDSA and isValidSigner (lines 90-94) accepts it when it is a stored admin. setPermissionsForSigner (AccountPermissions, lines 57-105) recovers the request's signer with ECDSA (lines 145-146, 228-230), requires an admin, and adds or removes admins (lines 71-77). execute and executeBatch also accept a direct call from an admin (Account, line 46), so an admin with real code could still move the wallet's assets itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: _validateSignature and verifySignerPermissionRequest recover with ECDSA only, and Account.isValidSignature (lines 71-80) also recovers with ECDSA.
- Ruled out: a direct path for admin changes: initialize reverts as already initialized; the direct execute path does not change the admin set.
- Ruled out: session signers: getAllSigners is empty at the block, so the admin is the only key.
- Ruled out: this wallet's activity in the last 90 days was not read; the card rests on what it holds.
- Ruled out: the parent card's wallet (another clone, implementation 0xf22175c80c6e074c171811c59c6c0087e2a6a346) has its own admin and balances; none of its facts are used here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
