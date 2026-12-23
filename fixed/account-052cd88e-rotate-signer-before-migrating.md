---
id: account-052cd88e-rotate-signer-before-migrating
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
  address: '0x052cd88e32d85800dae3bafb666726cfbad231f3'
  name: Account
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code
  proxy_of: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  copies: 15444
  family: 49a157ce3d241837ca00130f4b0b3af7
value:
  usd: 3829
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
- id: clone
  code: '0x052cd88e32d85800dae3bafb666726cfbad231f3'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code, an EIP-1167 clone's size
  for:
  - notes
- id: clone-target
  bytecode: '0x052cd88e32d85800dae3bafb666726cfbad231f3'
  has: 363d3d373d3d3d363d73f22175c80c6e074c171811c59c6c0087e2a6a3465af43d82803e903d91602b57fd5bf3
  says: the clone's code fixes the same implementation as the parent card's wallet, with no way to change it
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
  - what
- id: admins
  call: '0x052cd88e32d85800dae3bafb666726cfbad231f3'
  fn: getAllAdmins()(address[])
  is:
  - '0x37dfa3513749b5782b0eb4e3d3b0f751e8e2378a'
  says: the wallet has one admin
  for:
  - action
  - justification
  - what
- id: admin-code
  code: '0x37dfa3513749b5782b0eb4e3d3b0f751e8e2378a'
  is: empty
  says: the admin is a plain address
  for:
  - action
  - justification
  - what
- id: exec-admin
  call: '0x052cd88e32d85800dae3bafb666726cfbad231f3'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x37dfa3513749b5782b0eb4e3d3b0f751e8e2378a'
  is: 0x
  says: the admin can call execute directly and move the wallet's ETH
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x052cd88e32d85800dae3bafb666726cfbad231f3'
  is: '522683833338639712'
  says: the wallet holds 0.52 ETH
  for:
  - evidence-3
- id: eth-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x052cd88e32d85800dae3bafb666726cfbad231f3'
  is: '0'
  at: 26000000
  says: the wallet held no ETH at block 26,000,000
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
  note: "tools/verify_card.py, another model, from --prepare: AccountCore.sol:214-217 recovers the UserOp signer by ECDSA, AccountPermissions.sol:65-77,145-146 needs an admin's ECDSA signature to add admins; checks ok."
  claims: "09ccebc82217bfd34b5041e0024e999ba8a88fd9ca4d0cc25197d70eb621a006"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends setPermissionsForSigner (AccountPermissions.sol l.57-77; no caller check: setter-open) itself, outside ERC-4337 validation, after its own wallet vouches for its signature, and names a new admin; the lead's #3781 ruling that a setter the holder signs and sends itself counts."
related: []
---

## What happens

This thirdweb Account wallet takes user operations and admin changes signed by its one admin's ECDSA key; that plain address can also call execute directly. If the admin's account takes real code, its signatures stop counting and no admin can be added. An EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) recovers a user operation's signer with ECDSA and accepts an admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The [wallet](https://etherscan.io/address/0x052cd88e32d85800dae3bafb666726cfbad231f3) holds 0.52 ETH at block 26,438,999 and held none at block 26,000,000.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the thirdweb Account implementation. _validateSignature (AccountCore, lines 214-217) recovers the user operation's signer with ECDSA and isValidSigner (lines 92-94) accepts a stored admin. setPermissionsForSigner (AccountPermissions, lines 65-77, 145-146) needs a request whose ECDSA signer is an admin and then adds or removes admins. The admin can call execute directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: the recoveries in lines 214-217 and 145-146 use ECDSA only.
- Ruled out: a direct admin-change path: initialize reverts as already initialized.
- Ruled out: session signers: getAllSigners is empty.
- Ruled out: the parent card's wallet (0x79383f1a...) is a separate wallet with its own admin; nothing here is taken from it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: the admin sends its own signed setPermissionsForSigner and vouches.
