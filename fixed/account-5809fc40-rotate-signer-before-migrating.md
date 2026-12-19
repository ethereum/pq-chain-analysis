---
id: account-5809fc40-rotate-signer-before-migrating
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
  address: '0x5809fc4083f3e5f08bbe41a5b21892ac26fb42d2'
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
  - what
- id: exec-admin
  call: '0x5809fc4083f3e5f08bbe41a5b21892ac26fb42d2'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7bbb83ba8655d49b761fdcc6d825b44aff2294c3'
  is: 0x
  says: the admin can call execute directly
  for:
  - what
- id: admins
  call: '0x5809fc4083f3e5f08bbe41a5b21892ac26fb42d2'
  fn: getAllAdmins()(address[])
  is:
  - '0x7bbb83ba8655d49b761fdcc6d825b44aff2294c3'
  says: the wallet has one admin
  for:
  - action
  - justification
  - what
- id: admin-code
  code: '0x7bbb83ba8655d49b761fdcc6d825b44aff2294c3'
  is: empty
  says: the admin is a plain address
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-nonce
  nonce: '0x7bbb83ba8655d49b761fdcc6d825b44aff2294c3'
  is: 0
  says: the admin has sent no transaction
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5809fc4083f3e5f08bbe41a5b21892ac26fb42d2'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: AccountPermissions.sol:57-77,145-146 and AccountCore.sol:92-94,214-217 settle the claims; the only external admin-change path is the signed request, and the admin has nonce 0."
  claims: "6532e8d83077e82d6a10ee23d1cdb93000a3b2af73f2d0f0fd0c3d2cb44b3a3f"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends setPermissionsForSigner (AccountPermissions.sol l.57-77; no caller check: setter-open) itself, outside ERC-4337 validation, after its own wallet vouches for its signature, and names a new admin; the lead's #3781 ruling that a setter the holder signs and sends itself counts."
related: []
---

## What happens

This thirdweb Account wallet checks user operations and admin changes against its one admin's ECDSA signature; the admin can call execute directly. If that admin's account takes real code, no admin can be added; an EIP-7702 delegation keeps working. It holds no ETH; its admin has sent nothing.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) recovers a user operation's signer with ECDSA and accepts a stored admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The wallet's [admin](https://etherscan.io/address/0x7bbb83ba8655d49b761fdcc6d825b44aff2294c3) is a plain address with nonce 0, and the wallet holds no ETH.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the thirdweb Account implementation 0xf22175c80c6e074c171811c59c6c0087e2a6a346. _validateSignature (AccountCore, lines 214-217) recovers a user operation's signer with ECDSA and isValidSigner (lines 92-94) accepts it when it is a stored admin. setPermissionsForSigner (AccountPermissions, lines 65-77, 145-146) requires an admin's ECDSA signature before it adds or removes an admin. execute accepts a direct call from an admin (Account.sol line 46), so the admin can still move assets without a signature. The family's parent card is account-79383f1a-rotate-signer-before-migrating; this wallet has its own admin, and no balance.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: the same implementation recovers with ECDSA only (parent card, lines 214-217, 145-146).
- Ruled out: session signers: getAllSigners is empty at the block, so the admin is the only key.
- Ruled out: use: the clone exists since a block between 25,000,000 and 26,000,000, holds no ETH at 26,000,000, 26,200,000 and the pinned block, and no call to it was found; whether it holds tokens is not read (the scaffold read none that it prices).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: the admin sends its own signed setPermissionsForSigner and vouches.
