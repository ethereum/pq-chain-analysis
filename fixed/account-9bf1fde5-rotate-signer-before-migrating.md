---
id: account-9bf1fde5-rotate-signer-before-migrating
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
  address: '0x9bf1fde54be790a5e33815b72987673223468328'
  name: Account
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code
  proxy_of: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  copies: 15444
  family: 49a157ce3d241837ca00130f4b0b3af7
value:
  usd: 183175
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
- id: uo-recover
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  file: contracts/prebuilts/account/utils/AccountCore.sol
  line: 215
  has: address signer = hash.recover(userOp.signature);
  says: a user operation's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: uo-admin
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  file: contracts/prebuilts/account/utils/AccountCore.sol
  line: 92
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
  has: isAdmin(msg.sender)
  says: execute accepts the EntryPoint or a direct call from an admin
  for:
  - what
- id: exec-admin
  call: '0x9bf1fde54be790a5e33815b72987673223468328'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2e66bc7660d562934072c48d500c743b44cac5e6'
  is: 0x
  says: the admin can call execute directly
  for:
  - what
- id: admins
  call: '0x9bf1fde54be790a5e33815b72987673223468328'
  fn: getAllAdmins()(address[])
  is:
  - '0x2E66bc7660D562934072c48D500c743b44CaC5e6'
  says: the wallet has one admin
  for:
  - what
- id: admin-code
  code: '0x2e66bc7660d562934072c48d500c743b44cac5e6'
  is: empty
  says: the admin is a plain address
  for:
  - action
  - justification
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9bf1fde54be790a5e33815b72987673223468328'
  is: '183357000000'
  says: the wallet holds 183,357 USDT
  for:
  - evidence-3
- id: usdt-24m
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9bf1fde54be790a5e33815b72987673223468328'
  is: '183357000000'
  at: 24000000
  says: the same USDT balance at block 24,000,000
  for:
  - evidence-3
- id: usdt-26m
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9bf1fde54be790a5e33815b72987673223468328'
  is: '183357000000'
  at: 26000000
  says: the same USDT balance at block 26,000,000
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
  note: "tools/verify_card.py, another model, from --prepare: Source checks pass: ECDSA recover in AccountCore:215 and AccountPermissions:145-146 against stored admin; sole admin is a plain address; no direct admin-setter twin found."
  claims: "201ce21f60c1e37abfd0277808a0ea1895bd2607cb94914440fdc5f1cc39b9bf"
related: []
---

## What happens

This thirdweb Account wallet runs user operations and admin changes on its one admin's ECDSA signature; the admin, a plain address, can also call execute directly. If the admin's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) recovers a user operation's signer with ECDSA and accepts a stored admin.
- [setPermissionsForSigner](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The wallet [holds 183,357 USDT](https://etherscan.io/token/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x9bf1fde54be790a5e33815b72987673223468328), the same at blocks 24,000,000 and 26,000,000: it is idle.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the thirdweb Account implementation 0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67. _validateSignature (AccountCore line 215) recovers the user operation's signer with ECDSA and isValidSigner (line 92) accepts a stored admin. setPermissionsForSigner (AccountPermissions lines 57-77) requires verifySignerPermissionRequest, which recovers the request's signer with ECDSA and requires an admin (lines 145-146), then calls _setAdmin. execute accepts the EntryPoint or a direct admin call (Account line 46). The sole admin is a plain address with nonce 0; no session signers. No ERC-1271 call to the admin appears in these paths.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: the signature paths recover with ECDSA only (AccountCore 215, AccountPermissions 145-146).
- Ruled out: a break with nobody migrating: no fixed gas amount is involved and no replay is listed in the dossier.
- Ruled out: a different state from the parent card 0x79383f1a...9fdf: that clone points at implementation 0xf22175c8...a346 and holds ETH; this one clones 0x05de8ecf...fe67, has a different admin, and holds USDT.
- Ruled out: use: the dossier lists no recent calls and the USDT balance has not moved, so the wallet is idle but funded and its admin can still act.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
