---
id: account-7918612d-rotate-signer-before-migrating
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
  address: '0x7918612db19cf779c2a70285aaf79a724f37f8dc'
  name: Account
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code
  proxy_of: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  copies: 15444
  family: 49a157ce3d241837ca00130f4b0b3af7
value:
  usd: 1850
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
- id: clone-target
  bytecode: '0x7918612db19cf779c2a70285aaf79a724f37f8dc'
  has: 363d3d373d3d3d363d73f22175c80c6e074c171811c59c6c0087e2a6a3465af43d82803e903d91602b57fd5bf3
  says: the clone's code fixes its implementation, with no way to change it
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
- id: exec-admin
  call: '0x7918612db19cf779c2a70285aaf79a724f37f8dc'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xc48b43525ea48ea856447fc19b6ea990f8a73b06'
  is: 0x
  says: the admin can call execute directly
  for:
  - what
- id: admins
  call: '0x7918612db19cf779c2a70285aaf79a724f37f8dc'
  fn: getAllAdmins()(address[])
  is:
  - '0xc48b43525ea48ea856447fc19b6ea990f8a73b06'
  says: the wallet has one admin
  for:
  - action
  - justification
  - what
- id: signers
  call: '0x7918612db19cf779c2a70285aaf79a724f37f8dc'
  fn: getAllSigners()((address,address[],uint256,uint128,uint128)[])
  is: []
  says: the wallet has no session signers
  for:
  - notes
- id: admin-code
  code: '0xc48b43525ea48ea856447fc19b6ea990f8a73b06'
  is: empty
  says: the admin is a plain address
  for:
  - action
  - justification
  - what
- id: admin-nonce
  nonce: '0xc48b43525ea48ea856447fc19b6ea990f8a73b06'
  is: 0
  says: the admin has nonce 0
  for:
  - notes
- id: paxg
  call: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7918612db19cf779c2a70285aaf79a724f37f8dc'
  is: '487825513746745774'
  says: the wallet holds 0.4878 PAXG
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
  note: "tools/verify_card.py, another model, from --prepare: brief checks pass; _setAdmin is reached only via setPermissionsForSigner (ECDSA-signed admin, AccountPermissions.sol:76) and the one-time initialize, so rotation needs the admin's signature"
  claims: "1eee6b5cba526bc3299a5227d324597d6b7c01d70c3caa1ae79a732cb4444c50"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends setPermissionsForSigner (AccountPermissions.sol l.57-77; no caller check: setter-open) itself, outside ERC-4337 validation, after its own wallet vouches for its signature, and names a new admin; the lead's #3781 ruling that a setter the holder signs and sends itself counts."
related: []
---

## What happens

This thirdweb Account wallet accepts user operations and admin changes signed by its one admin with ECDSA; the admin can also call execute directly. If that admin's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) recovers a user operation's signer with ECDSA and accepts an admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The [wallet](https://etherscan.io/address/0x7918612db19cf779c2a70285aaf79a724f37f8dc) holds 0.49 PAXG at the block.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the thirdweb Account implementation. _validateSignature (AccountCore, lines 210-225) recovers the user operation's signer with ECDSA and isValidSigner (lines 90-94) accepts a stored admin. setPermissionsForSigner (AccountPermissions, lines 57-105) recovers the request's signer with ECDSA (lines 145-146) and requires an admin; it is the only writer of the admin set after initialize, which already ran. execute accepts the EntryPoint or a direct admin call. The admin is a plain address with nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: the parent card's reading of the same code found none and this address runs the same implementation (the clone's code fixes it).
- Ruled out: a direct path for admin changes: initialize reverts as already initialized.
- Ruled out: session signers: getAllSigners is empty, so the admin is the only key.
- Ruled out: this wallet's own use: no check here shows a call; only the PAXG balance, which already stood at the block, is read. Its holder's ownership is not shown, so whose money is left empty.
- Ruled out: the family's other clones are separate wallets with their own admins and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: the admin sends its own signed setPermissionsForSigner and vouches.
