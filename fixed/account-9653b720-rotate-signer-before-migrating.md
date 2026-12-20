---
id: account-9653b720-rotate-signer-before-migrating
format: 2
title: thirdweb Account admin key to rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the admin moves its account to real code; it can sign in another admin first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9653b7206d4a1ffd5d0463c787855a1c32e07f8f"
  name: "Account"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9653b7206d4a1ffd5d0463c787855a1c32e07f8f#code
  proxy_of: "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67"
  copies: 110
  family: "0x21786c37a8b7c2dea627670ca4111eb516d2ef95478212485c1f36320e65b5a0"
  upgradeable:
  admin:
value:
  usd: 148
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the admin sign a setPermissionsForSigner request adding another plain-address admin before its account takes real code.
evidence_level: source
checks:
- id: thirdweb
  source: "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67"
  file: contracts/extension/upgradeable/AccountPermissions.sol
  line: 4
  has: "/// @author thirdweb"
  says: the verified source names thirdweb as its author
  for: [what]
- id: factory-impl
  call: "0xfc233ef93f997000208158db1cfbdd30d15233c4"
  fn: accountImplementation()(address)
  is: "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67"
  says: the wallet's factory deploys this implementation
  for: [notes]
- id: factory
  call: "0x9653b7206d4a1ffd5d0463c787855a1c32e07f8f"
  fn: factory()(address)
  is: "0xfc233ef93f997000208158db1cfbdd30d15233c4"
  says: the wallet's factory
  for: [notes]
- id: uo-recover
  source: "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67"
  file: contracts/prebuilts/account/utils/AccountCore.sol
  lines: [214, 217]
  has: "address signer = hash.recover(userOp.signature);"
  says: a user operation's signer is recovered with ECDSA and must pass isValidSigner
  for: [what, evidence-1]
- id: uo-admin
  source: "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67"
  file: contracts/prebuilts/account/utils/AccountCore.sol
  lines: [92, 94]
  has: "if (_accountPermissionsStorage().isAdmin[_signer]) {"
  says: a recovered signer that is a stored admin is accepted
  for: [what, evidence-1]
- id: perm-recover
  source: "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67"
  file: contracts/extension/upgradeable/AccountPermissions.sol
  lines: [145, 146]
  has: "success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);"
  says: a permission request counts only if its recovered signer is an admin
  for: [what, evidence-2, action]
- id: perm-set
  source: "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67"
  file: contracts/extension/upgradeable/AccountPermissions.sol
  lines: [65, 77]
  has: "_setAdmin(targetSigner, _isAdmin);"
  says: setPermissionsForSigner adds or removes an admin once the signature check passes
  for: [evidence-2, action, justification]
- id: exec-direct
  source: "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67"
  file: contracts/prebuilts/account/non-upgradeable/Account.sol
  line: 46
  has: 'require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), "Account: not admin or EntryPoint.");'
  says: execute and executeBatch accept the EntryPoint or a direct call from an admin
  for: [what, evidence-3]
- id: exec-admin-usdt
  call: "0x9653b7206d4a1ffd5d0463c787855a1c32e07f8f"
  data: "0xb61d27f6000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000008d0c66000000000000000000000000000000000000000000000000000000000"
  from: "0x07199201c2a5d5f402fe2afff5d22c712ee65f4c"
  is: "0x"
  says: the admin can call execute directly and transfer the wallet's whole USDT balance
  for: [evidence-3, whose]
- id: exec-other
  call: "0x9653b7206d4a1ffd5d0463c787855a1c32e07f8f"
  data: "0xb61d27f6000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000008d0c66000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Account: not admin or EntryPoint."
  says: another address cannot call execute
  for: [notes]
- id: init
  call: "0x9653b7206d4a1ffd5d0463c787855a1c32e07f8f"
  data: "0xd1f57894000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Initializable: contract is already initialized"
  says: initialize cannot set another admin
  for: [notes]
- id: admins
  call: "0x9653b7206d4a1ffd5d0463c787855a1c32e07f8f"
  fn: getAllAdmins()(address[])
  is: ["0x07199201c2a5d5f402fe2afff5d22c712ee65f4c"]
  says: the wallet has one admin
  for: [what, evidence-3]
- id: signers
  call: "0x9653b7206d4a1ffd5d0463c787855a1c32e07f8f"
  fn: getAllSigners()((address,address[],uint256,uint128,uint128)[])
  is: []
  says: the wallet has no session signers
  for: [notes]
- id: admin-code
  code: "0x07199201c2a5d5f402fe2afff5d22c712ee65f4c"
  is: empty
  says: the admin is a plain address
  for: [what, justification]
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x9653b7206d4a1ffd5d0463c787855a1c32e07f8f"]
  is: "147900000"
  says: the wallet holds 147.9 USDT
  for: [evidence-3]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: setter-open
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  line: 57
  has: function setPermissionsForSigner(SignerPermissionRequest calldata _req, bytes calldata _signature) external {
  says: setPermissionsForSigner has no caller check, so the admin may send it itself
  for:
  - notes
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: user operations and admin changes recover with ECDSA only; setPermissionsForSigner can add another admin; the admin has no code."
  claims: "7d12e15cf9298a1bf9639954e5fbb5a2ef5428fd74b1bc037b35bd95bb8b80aa"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends setPermissionsForSigner (AccountPermissions.sol l.57-77; no caller check: setter-open) itself, outside ERC-4337 validation, after its own wallet vouches for its signature, and names a new admin; the lead's #3781 ruling that a setter the holder signs and sends itself counts."
related: [account-a2a4bcc3-rotate-signer-before-migrating]
---

## What happens

This thirdweb Account wallet runs user operations and admin changes on its one admin's ECDSA signature; the admin, a
plain address, can also call execute directly. If the admin's account takes real code, its signatures stop counting
and no admin can be added; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) recovers a user operation's signer with ECDSA and accepts
  an admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) adds or removes admins on a request whose ECDSA
  signer is an admin.
- The [wallet](https://etherscan.io/address/0x9653b7206d4a1ffd5d0463c787855a1c32e07f8f) holds 147.9 USDT, which its admin can move by calling execute directly.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the thirdweb Account implementation `0x05de8ecf`, which its factory `0xfc233ef9`
names as accountImplementation. _validateSignature (AccountCore, lines 214-217) recovers the user operation's signer
with ECDSA and isValidSigner (lines 92-94) accepts it when it is a stored admin; session signers need stored
permissions, and the wallet has none. setPermissionsForSigner (AccountPermissions, lines 65-77) recovers the request's
signer with ECDSA (lines 145-146), requires an admin and adds or removes admins; apart from initialize, which already
ran, it is the only writer of the admin set. execute also accepts a direct call from an admin (Account, line 46), so a
sole admin whose account takes real code keeps moving the wallet's tokens, but can no longer sign user operations or
admin changes.

### Checks

- Header facts at block 26,590,000; 110 addresses created in blocks 26,438,000 to 26,588,999 run this code (the
  post-snapshot rows of #465); this one holds the most (147.9 USDT).
- The admin `0x07199201` has no code and nonce 0; the wallet's EntryPoint nonce for key 0 is 0.
- Ruled out: an ERC-1271 path for an admin with code: the user operation and permission checks recover with ECDSA only.
- Ruled out: a locked balance: the admin's direct execute call moves the whole USDT balance.
- Same lines and reasoning as the filed card for this implementation's earlier clone.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #529, family 8 of the post-snapshot rows).
- 2026-12-19: #3781: kept in fixed/: the admin sends its own signed setPermissionsForSigner and vouches.
