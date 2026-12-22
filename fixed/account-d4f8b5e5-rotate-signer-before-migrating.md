---
id: account-d4f8b5e5-rotate-signer-before-migrating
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
  address: '0xd4f8b5e5273a3b01ebcb136a5884caa40f59180a'
  name: Account
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code
  proxy_of: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  copies: 15444
  family: 49a157ce3d241837ca00130f4b0b3af7
value:
  usd: 1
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
  - action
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
  - justification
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
  call: '0xd4f8b5e5273a3b01ebcb136a5884caa40f59180a'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1f87c3907dfdbf3f1947c7f7acffa5f69ae7a912'
  is: 0x
  says: the admin can call execute directly and move the wallet's ETH
  for:
  - what
- id: admins
  call: '0xd4f8b5e5273a3b01ebcb136a5884caa40f59180a'
  fn: getAllAdmins()(address[])
  is:
  - '0x1f87c3907dfdbf3f1947c7f7acffa5f69ae7a912'
  says: the wallet has one admin
  for:
  - action
  - justification
  - what
- id: admin-code
  code: '0x1f87c3907dfdbf3f1947c7f7acffa5f69ae7a912'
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
  - '0xd4f8b5e5273a3b01ebcb136a5884caa40f59180a'
  is: '706984152890888'
  says: the wallet holds 0.0007 ETH
  for:
  - evidence-3
- id: eth-24m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd4f8b5e5273a3b01ebcb136a5884caa40f59180a'
  at: 24000000
  is: '731673776688831'
  says: its balance at block 24,000,000
  for:
  - evidence-3
- id: eth-25m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd4f8b5e5273a3b01ebcb136a5884caa40f59180a'
  at: 25000000
  is: '189173385128189'
  says: its balance at block 25,000,000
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
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Admin set changes only via ECDSA-signed setPermissionsForSigner (AccountPermissions.sol:65-77,145-146); the one admin is a plain address, so rotating first fits PQ-17."
  claims: "7a76622c3acdb8b9adb92510613e160356f484759803227a1236e31a18158a6b"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends setPermissionsForSigner (AccountPermissions.sol l.57-77; no caller check: setter-open) itself, outside ERC-4337 validation, after its own wallet vouches for its signature, and names a new admin; the lead's #3781 ruling that a setter the holder signs and sends itself counts."
related: []
---

## What happens

This thirdweb Account wallet runs user operations and admin changes on its one admin's ECDSA signature. The admin, a plain address, can also call execute directly. If the admin's account takes real code, its signatures stop counting and no admin can be added; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) recovers a user operation's signer with ECDSA and accepts a stored admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The [wallet](https://etherscan.io/address/0xd4f8b5e5273a3b01ebcb136a5884caa40f59180a) holds 0.0007 ETH; its balance was 0.00073 ETH at block 24,000,000 and 0.00019 ETH at block 25,000,000, so it has moved.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the thirdweb Account implementation. _validateSignature (AccountCore, lines 214-217) recovers a user operation's signer with ECDSA and isValidSigner (lines 92-94) accepts a stored admin. setPermissionsForSigner (AccountPermissions, lines 65-77, 145-146) recovers the request's signer with ECDSA, requires an admin, and adds or removes admins. execute and executeBatch also accept a direct call from an admin. The only admin is a plain address with nonce 0, and there are no session signers.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: the parent card for this code (account-79383f1a) read none; the recovery here is ECDSA only.
- Ruled out: a direct path for admin changes: initialize reverts as already initialized.
- Ruled out: session signers: getAllSigners is empty at the block.
- Ruled out: an unused copy: the ETH balance moved between blocks 24,000,000 and 26,438,999.
- Ruled out: other clones of this code are separate wallets and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: the admin sends its own signed setPermissionsForSigner and vouches.
