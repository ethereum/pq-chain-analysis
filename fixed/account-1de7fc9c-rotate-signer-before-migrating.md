---
id: account-1de7fc9c-rotate-signer-before-migrating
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
  address: '0x1de7fc9c3e34f1b3ad1261b898bd5212e147628a'
  name: Account
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code
  proxy_of: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  copies: 15444
  family: 49a157ce3d241837ca00130f4b0b3af7
value:
  usd: 1695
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
  says: the verified source names thirdweb as its author
  has: /// @author thirdweb
  line: 4
  for:
  - project
  - what
- id: clone
  code: '0x1de7fc9c3e34f1b3ad1261b898bd5212e147628a'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code, an EIP-1167 clone's size
  for:
  - notes
- id: clone-target
  bytecode: '0x1de7fc9c3e34f1b3ad1261b898bd5212e147628a'
  has: 363d3d373d3d3d363d73f22175c80c6e074c171811c59c6c0087e2a6a3465af43d82803e903d91602b57fd5bf3
  says: the clone's code fixes its implementation to the Account implementation
  for:
  - notes
- id: uo-recover
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  file: contracts/prebuilts/account/utils/AccountCore.sol
  says: a user operation's signer is recovered with ECDSA and must pass isValidSigner
  has: address signer = hash.recover(userOp.signature);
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
  says: a recovered signer that is a stored admin is accepted
  has: if (_accountPermissionsStorage().isAdmin[_signer]) {
  lines:
  - 92
  - 94
  for:
  - evidence-1
  - what
- id: perm-recover
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  says: a permission request counts only if its recovered signer is an admin
  has: success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);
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
  says: setPermissionsForSigner adds or removes an admin once the signature check passes
  has: _setAdmin(targetSigner, _isAdmin);
  lines:
  - 65
  - 77
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-admin
  call: '0x1de7fc9c3e34f1b3ad1261b898bd5212e147628a'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0eb3cca76c2f5565a81896b089588d63b2ac6700'
  is: 0x
  says: the admin can call execute directly
  for:
  - what
- id: admins
  call: '0x1de7fc9c3e34f1b3ad1261b898bd5212e147628a'
  fn: getAllAdmins()(address[])
  is:
  - '0x0eb3cca76c2f5565a81896b089588d63b2ac6700'
  says: the wallet has one admin
  for:
  - action
  - justification
  - what
- id: admin-code
  code: '0x0eb3cca76c2f5565a81896b089588d63b2ac6700'
  is: empty
  says: the admin is a plain address
  for:
  - action
  - justification
  - what
- id: usdc-now
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1de7fc9c3e34f1b3ad1261b898bd5212e147628a'
  is: '1695820887'
  says: the wallet holds 1,695.82 USDC
  for:
  - evidence-3
- id: usdc-25
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1de7fc9c3e34f1b3ad1261b898bd5212e147628a'
  is: '3141379431'
  says: at block 25,500,000 it held 3,141.38 USDC
  at: 25500000
  for:
  - evidence-3
- id: usdc-26
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1de7fc9c3e34f1b3ad1261b898bd5212e147628a'
  is: '1419341828'
  says: at block 26,000,000 it held 1,419.34 USDC
  at: 26000000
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
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; _setAdmin is reachable only via initialize and ECDSA-checked setPermissionsForSigner (AccountPermissions.sol:76), and the sibling cards are other addresses."
  claims: "e9d0a62659c9de0fd37c322b42c281852550c057c2fe0f8bb1f2b54ffb56731b"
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
- The wallet holds 1,695.82 USDC, and its [balance](https://etherscan.io/token/0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48?a=0x1de7fc9c3e34f1b3ad1261b898bd5212e147628a) differs at blocks 25,500,000, 26,000,000 and 26,438,999.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the thirdweb Account implementation 0xf221...a346, which its factory 0x85e2...df00 names as accountImplementation. _validateSignature (AccountCore, lines 214-217) recovers the user operation's signer with ECDSA and isValidSigner (lines 92-94) accepts it when it is a stored admin. setPermissionsForSigner (AccountPermissions, lines 65-77, 145-146) requires an ECDSA signature by an admin to add or remove admins; initialize already ran. execute accepts a direct call from an admin (Account.sol line 46), so the admin can still move assets, but not change the admin set. The stored admin 0x0EB3...6700 has no code and nonce 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: the signature checks recover with ECDSA only (AccountCore 214-217, AccountPermissions 145-146).
- Ruled out: a direct path for admin changes: initialize reverts as already initialized, and only setPermissionsForSigner sets admins.
- Ruled out: session signers: getAllSigners is empty at the block, so the admin is the only key.
- Ruled out: a break with nobody migrating: no fixed-gas recovery; no replay listed.
- Ruled out: an unused copy: USDC held moved between blocks 25,500,000 and 26,438,999; the other 15,443 clones are separate wallets, not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: the admin sends its own signed setPermissionsForSigner and vouches.
