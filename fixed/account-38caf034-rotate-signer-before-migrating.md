---
id: account-38caf034-rotate-signer-before-migrating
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
  address: '0x38caf0349864babad8cc8a672418b9b15806b6d9'
  name: Account
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0x94ec38a5d2eda5a543ab4c08d998338d4082beb2#code
  proxy_of: '0x94ec38a5d2eda5a543ab4c08d998338d4082beb2'
  copies: 134
  family: ae23ffa62d4dcb4a63b82fa45a4313ec
  upgradeable: 'no'
value:
  usd: 18
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have the admin sign a setPermissionsForSigner request adding another plain-address admin before its account
  takes real code.
evidence_level: source
checks:
- id: thirdweb
  source: '0x94ec38a5d2eda5a543ab4c08d998338d4082beb2'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  line: 4
  has: /// @author thirdweb
  says: the verified source names thirdweb as its author
  for:
  - project
  - what
- id: clone
  code: '0x38caf0349864babad8cc8a672418b9b15806b6d9'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code, an EIP-1167 clone's size
  for:
  - upgradeable
- id: clone-target
  bytecode: '0x38caf0349864babad8cc8a672418b9b15806b6d9'
  has: 363d3d373d3d3d363d7394ec38a5d2eda5a543ab4c08d998338d4082beb25af43d82803e903d91602b57fd5bf3
  says: the clone's code fixes its implementation, with no way to change it
  for:
  - upgradeable
- id: uo-recover
  source: '0x94ec38a5d2eda5a543ab4c08d998338d4082beb2'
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
  source: '0x94ec38a5d2eda5a543ab4c08d998338d4082beb2'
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
  source: '0x94ec38a5d2eda5a543ab4c08d998338d4082beb2'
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
  source: '0x94ec38a5d2eda5a543ab4c08d998338d4082beb2'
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
  source: '0x94ec38a5d2eda5a543ab4c08d998338d4082beb2'
  file: contracts/prebuilts/account/non-upgradeable/Account.sol
  line: 43
  has: 'require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), "Account: not admin or EntryPoint.");'
  says: execute and executeBatch accept the EntryPoint or a direct call from an admin
  for:
  - notes
- id: exec-admin
  call: '0x38caf0349864babad8cc8a672418b9b15806b6d9'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0c4032160f0980b272c45dde0a7221db3c451eb5'
  is: 0x
  says: the admin can call execute directly and move the wallet's ETH
  for:
  - what
  - whose
- id: exec-other
  call: '0x38caf0349864babad8cc8a672418b9b15806b6d9'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Account: not admin or EntryPoint.'
  says: another address cannot call execute
  for:
  - notes
- id: init
  call: '0x38caf0349864babad8cc8a672418b9b15806b6d9'
  data: '0xd1f57894000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot set another admin
  for:
  - notes
- id: admins
  call: '0x38caf0349864babad8cc8a672418b9b15806b6d9'
  fn: getAllAdmins()(address[])
  is:
  - '0x0c4032160f0980b272c45dde0a7221db3c451eb5'
  says: the wallet has one admin
  for:
  - action
  - justification
  - what
  - whose
- id: signers
  call: '0x38caf0349864babad8cc8a672418b9b15806b6d9'
  fn: getAllSigners()((address,address[],uint256,uint128,uint128)[])
  is: []
  says: the wallet has no session signers
  for:
  - notes
- id: admin-code
  code: '0x0c4032160f0980b272c45dde0a7221db3c451eb5'
  is: empty
  says: the admin is a plain address
  for:
  - action
  - justification
  - what
- id: admin-nonce
  nonce: '0x0c4032160f0980b272c45dde0a7221db3c451eb5'
  is: 0
  says: the admin has nonce 0
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x38caf0349864babad8cc8a672418b9b15806b6d9'
  is: '10000000000000000'
  says: the wallet holds 0.01 ETH
  for:
  - evidence-3
  - whose
- id: op-tx
  tx: '0x83cfcb1fe2d3063aab6d1ef27219140ff18baaceef434106623bbfc94552bf8c'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a bundle sent to the EntryPoint succeeded
  for:
  - evidence-3
- id: op-log
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0xfed6ad51ed3df2c2aa9e72669a7b4d26dc8303227b81a62e369ba3846b111998'
  - '0x00000000000000000000000038caf0349864babad8cc8a672418b9b15806b6d9'
  from: 25993861
  to: 25993861
  count: 1
  says: in that bundle the EntryPoint ran a user operation of this wallet
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: setter-open
  source: '0x94ec38a5d2eda5a543ab4c08d998338d4082beb2'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  line: 57
  has: function setPermissionsForSigner(SignerPermissionRequest calldata _req, bytes calldata _signature) external {
  says: setPermissionsForSigner has no caller check, so the admin may send it itself
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38caf034, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: thirdweb Account clone (verified implementation) with one admin, a plain address, and no session
    signers: user operations and setPermissionsForSigner accept only that admin''s ECDSA signature, with no ERC-1271
    path. A direct execute from the admin still works, but adding or replacing an admin needs a signed request,
    so an admin whose account takes real code can no longer rotate. That is a stored key to rotate before migrating:
    PQ-17, INFORMATIONAL (was LOW), liveness; fix: sign in another admin first. I kept PQ-17 over PQ-19 because
    the rotation act has no direct twin, consistent with the filed account-79383f1a. Refuter agreed, no objection;
    no correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: userOps (AccountCore.sol:214-217) and admin changes (AccountPermissions.sol:145-146, 65-77) need the sole admin's ECDSA signature; no direct path changes admins"
  claims: "9da0794abf5c096352097d1dd95d7e4a00eff7a8c8da468f0b05085a9b2806cd"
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

- [_validateSignature](https://etherscan.io/address/0x94ec38a5d2eda5a543ab4c08d998338d4082beb2#code) recovers a user operation's signer with ECDSA and accepts an admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0x94ec38a5d2eda5a543ab4c08d998338d4082beb2#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The wallet holds 0.01 ETH; the EntryPoint ran its latest user operation in a [bundle](https://etherscan.io/tx/0x83cfcb1fe2d3063aab6d1ef27219140ff18baaceef434106623bbfc94552bf8c) at block 25,993,861.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of the thirdweb Account implementation 0x94ec38a5d2eda5a543ab4c08d998338d4082beb2 (EntryPoint v0.7, PackedUserOperation). _validateSignature (AccountCore, lines 210-225) recovers the user operation's signer with ECDSA and isValidSigner (lines 90-94) accepts it when it is a stored admin; session signers need stored permissions, and the wallet has none. setPermissionsForSigner (AccountPermissions, lines 57-105) recovers the request's signer with ECDSA (lines 145-146, 228-230), requires an admin, and adds or removes admins (lines 71-77); apart from initialize, which already ran, it is the only writer of the admin set. execute and executeBatch also accept a direct call from an admin (Account, line 43). The one admin, 0x0c4032160f0980b272c45dde0a7221db3c451eb5, is a plain address with nonce 0; the dossier's traces show it as the address recovered in this wallet's latest user operations. If that account takes real code, ecrecover returns nothing for it, so its user operations, admin-change requests and the wallet's own isValidSignature answers fail; it can still call execute directly from its new code.

### Checks

- Header facts: this address alone, at block 26,438,999; 134 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: _validateSignature and verifySignerPermissionRequest recover with ECDSA only, and the wallet's isValidSignature (Account, lines 72-77) also recovers with ECDSA; none asks the admin's account.
- Ruled out: a direct path for admin changes: no function sets an admin without an admin's signature (initialize reverts as already initialized); the direct execute path does not change the admin set.
- Ruled out: session signers: getAllSigners is empty at the block, so the admin is the only key.
- Ruled out: a break with nobody migrating: recovery gets all remaining gas; the family's one replay (tx 0x9823...3b2d, another clone with another signer) passes under EIP-8151 alone and fails only with code at the signer, so it is not cited for this address.
- Ruled out: an unused copy: this clone is initialized, holds 0.01 ETH and ran a user operation at block 25,993,861; the family's other 133 clones are separate wallets with their own admins and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: the admin sends its own signed setPermissionsForSigner and vouches.
