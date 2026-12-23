---
id: account-c1835af9-rotate-signer-before-migrating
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
  address: '0xc1835af9db636f23314d1bc5ae48f1d9b673dcdd'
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
- id: clone
  code: '0xc1835af9db636f23314d1bc5ae48f1d9b673dcdd'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code, an EIP-1167 clone's size
  for:
  - notes
- id: clone-target
  bytecode: '0xc1835af9db636f23314d1bc5ae48f1d9b673dcdd'
  has: 363d3d373d3d3d363d73f22175c80c6e074c171811c59c6c0087e2a6a3465af43d82803e903d91602b57fd5bf3
  says: the clone's code fixes its implementation, the same one as the reviewed copy, with no way to change it
  for:
  - notes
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
- id: admins
  call: '0xc1835af9db636f23314d1bc5ae48f1d9b673dcdd'
  fn: getAllAdmins()(address[])
  is:
  - '0x4f6ae406eea46b4877b317b0a83fe1092400911d'
  says: the wallet has one admin
  for:
  - action
  - justification
  - what
- id: admin-code
  code: '0x4f6ae406eea46b4877b317b0a83fe1092400911d'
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
  - '0xc1835af9db636f23314d1bc5ae48f1d9b673dcdd'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: eth-early
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc1835af9db636f23314d1bc5ae48f1d9b673dcdd'
  at: 26000000
  is: '0'
  says: it held none at block 26,000,000 either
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
  note: "tools/verify_card.py, another model, from --prepare: AccountCore lines 92-94 and 214-217 and AccountPermissions lines 145-146 accept only an ECDSA-recovered stored admin; the admin is a plain address with no ERC-1271 branch on these paths."
  claims: "7e44836cb4e423b3ff0ff1c4ce37615dc2dcf13fcf9a75190c4ae2f19f028714"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends setPermissionsForSigner (AccountPermissions.sol l.57-77; no caller check: setter-open) itself, outside ERC-4337 validation, after its own wallet vouches for its signature, and names a new admin; the lead's #3781 ruling that a setter the holder signs and sends itself counts."
related: []
---

## What happens

This thirdweb Account wallet accepts user operations and admin changes only on its one admin's ECDSA signature; the admin is a plain address. If that account takes real code, its signatures stop counting and no admin can be added; an EIP-7702 delegation keeps working. The wallet holds no ETH.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) recovers a user operation's signer with ECDSA and accepts an admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) adds or removes admins on a request whose ECDSA signer is an admin.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the thirdweb Account implementation 0xf221...a346, the one its factory names as accountImplementation. _validateSignature (AccountCore, lines 214-217) recovers the user operation's signer with ECDSA and isValidSigner (lines 92-94) accepts it when it is a stored admin. setPermissionsForSigner (AccountPermissions, lines 65-77) needs a request whose ECDSA signer is an admin (lines 145-146) and adds or removes admins. The admin can also call execute directly (Account, line 46). The address differs from the reviewed copy 0x7938...9fdf: it holds no ETH, and its admin is another plain address.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: the parent card read the recovery lines and found none; this clone runs the same implementation (clone-target).
- Ruled out: session signers: getAllSigners is empty at the block.
- Ruled out: use: the wallet holds no ETH at the block or at block 26,000,000, so nothing is shown at stake; idle wallets are filed like any other.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: the admin sends its own signed setPermissionsForSigner and vouches.
