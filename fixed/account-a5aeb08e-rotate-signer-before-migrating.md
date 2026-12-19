---
id: account-a5aeb08e-rotate-signer-before-migrating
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
  address: '0xa5aeb08e7d09b93bb26b75eb6be0d1bc74ebb992'
  name: Account
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code
  proxy_of: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  copies: 15444
  family: 49a157ce3d241837ca00130f4b0b3af7
value:
  usd: 2285
  whose: users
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
  code: '0xa5aeb08e7d09b93bb26b75eb6be0d1bc74ebb992'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code, an EIP-1167 clone's size
  for:
  - notes
- id: clone-target
  bytecode: '0xa5aeb08e7d09b93bb26b75eb6be0d1bc74ebb992'
  has: 363d3d373d3d3d363d73f22175c80c6e074c171811c59c6c0087e2a6a3465af43d82803e903d91602b57fd5bf3
  says: the clone's code fixes its implementation, with no way to change it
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
  call: '0xa5aeb08e7d09b93bb26b75eb6be0d1bc74ebb992'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa4e63dbafb175e9f68ecae5cfbffe7662ec168d3'
  is: 0x
  says: the admin can call execute directly and move the wallet's ETH
  for:
  - what
  - whose
- id: init
  call: '0xa5aeb08e7d09b93bb26b75eb6be0d1bc74ebb992'
  data: '0xd1f57894000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot set another admin
  for:
  - what
- id: admins
  call: '0xa5aeb08e7d09b93bb26b75eb6be0d1bc74ebb992'
  fn: getAllAdmins()(address[])
  is:
  - '0xa4e63dbafb175e9f68ecae5cfbffe7662ec168d3'
  says: the wallet has one admin
  for:
  - action
  - justification
  - what
  - whose
- id: signers
  call: '0xa5aeb08e7d09b93bb26b75eb6be0d1bc74ebb992'
  fn: getAllSigners()((address,address[],uint256,uint128,uint128)[])
  is: []
  says: the wallet has no session signers
  for:
  - notes
- id: admin-code
  code: '0xa4e63dbafb175e9f68ecae5cfbffe7662ec168d3'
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
  - '0xa5aeb08e7d09b93bb26b75eb6be0d1bc74ebb992'
  is: '2611000000000000'
  says: the wallet holds 0.002611 ETH
  for:
  - evidence-3
  - whose
- id: eth-old
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa5aeb08e7d09b93bb26b75eb6be0d1bc74ebb992'
  is: '2611000000000000'
  at: 25000000
  says: its ETH balance was the same at block 25,000,000
  for:
  - evidence-3
- id: ep-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xa5aeb08e7d09b93bb26b75eb6be0d1bc74ebb992'
  - 0
  is: '0'
  says: the EntryPoint has never run a user operation of this wallet on the default key
  for:
  - evidence-3
  - what
- id: ep-nonce-old
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xa5aeb08e7d09b93bb26b75eb6be0d1bc74ebb992'
  - 0
  is: '0'
  at: 26000000
  says: the same at block 26,000,000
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
  note: "tools/verify_card.py, another model, from --prepare: _setAdmin is reached only from setPermissionsForSigner (AccountPermissions.sol:76, ECDSA admin signature) and initialize, which reverts as already initialized; claims match PQ-17."
  claims: "049d238f44013e707dd6b5d3d042bc411c9d75e116b8a9063b2147c61280b93c"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends setPermissionsForSigner (AccountPermissions.sol l.57-77; no caller check: setter-open) itself, outside ERC-4337 validation, after its own wallet vouches for its signature, and names a new admin; the lead's #3781 ruling that a setter the holder signs and sends itself counts."
related: []
---

## What happens

This thirdweb Account wallet accepts one admin's ECDSA signature for user operations and admin changes; that plain-address admin can also call execute directly. If the admin takes real code, no admin can be added; EIP-7702 keeps working. Idle: its EntryPoint nonce is 0.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) recovers a user operation's signer with ECDSA and accepts an admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) adds or removes admins on a request whose ECDSA signer is an admin.
- [The wallet](https://etherscan.io/address/0xa5aeb08e7d09b93bb26b75eb6be0d1bc74ebb992) holds 0.0026 ETH, unchanged since block 25,000,000, and the EntryPoint has run no user operation of it.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the thirdweb Account implementation 0xf22175c80c6e074c171811c59c6c0087e2a6a346 (the same one as the parent card). _validateSignature (AccountCore, lines 210-225) recovers the user operation's signer with ECDSA and isValidSigner accepts it when it is a stored admin. setPermissionsForSigner (AccountPermissions, lines 57-105) recovers the request's signer with ECDSA (lines 145-146), requires an admin, and adds or removes admins (lines 71-77). The one admin here is a plain address; the admin can call execute directly, but no function changes the admin set without an admin's signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: PQ-19: an admin change has no direct-call path (initialize reverts as already initialized), so the signature path is the only one for it.
- Ruled out: an ERC-1271 path for an admin with code: the source recovers with ECDSA only (lines 214-217, 145-146).
- Ruled out: session signers: getAllSigners is empty, so the admin is the only key.
- Ruled out: a break with nobody migrating: ECDSA recovery here gets all remaining gas.
- Ruled out: a different holder than the parent's card: this wallet's admin, balance and idleness are read here, not copied.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: the admin sends its own signed setPermissionsForSigner and vouches.
