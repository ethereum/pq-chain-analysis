---
id: account-d474ceca-rotate-signer-before-migrating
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
  address: '0xd474ceca14463ff1fc5d13909fb4bb01485765a2'
  name: Account
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code
  proxy_of: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  copies: 15444
  family: 49a157ce3d241837ca00130f4b0b3af7
value:
  usd: 6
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
- id: impl
  call: '0x85e23b94e7f5e9cc1ff78bce78cfb15b81f0df00'
  fn: accountImplementation()(address)
  is: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  says: the factory of this wallet deploys the implementation whose source is cited
  for:
  - what
- id: clone-target
  bytecode: '0xd474ceca14463ff1fc5d13909fb4bb01485765a2'
  has: 363d3d373d3d3d363d73f22175c80c6e074c171811c59c6c0087e2a6a3465af43d82803e903d91602b57fd5bf3
  says: the code of this address is a clone of that implementation, fixed in the code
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
  call: '0xd474ceca14463ff1fc5d13909fb4bb01485765a2'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb8dca5ba1936848a0a087d01ae6bb4bdb19bac6e'
  is: 0x
  says: the admin can call execute directly
  for:
  - what
- id: exec-other
  call: '0xd474ceca14463ff1fc5d13909fb4bb01485765a2'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Account: not admin or EntryPoint.'
  says: another address cannot call execute
  for:
  - notes
- id: init
  call: '0xd474ceca14463ff1fc5d13909fb4bb01485765a2'
  data: '0xd1f57894000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot set another admin
  for:
  - notes
- id: admins
  call: '0xd474ceca14463ff1fc5d13909fb4bb01485765a2'
  fn: getAllAdmins()(address[])
  is:
  - '0xb8dca5ba1936848a0a087d01ae6bb4bdb19bac6e'
  says: the wallet has one admin
  for:
  - justification
  - what
- id: admin-code
  code: '0xb8dca5ba1936848a0a087d01ae6bb4bdb19bac6e'
  is: empty
  says: the admin is a plain address
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd474ceca14463ff1fc5d13909fb4bb01485765a2'
  is: '3443238166777613'
  says: the wallet holds 0.0034 ETH
  for:
  - evidence-3
- id: eth-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd474ceca14463ff1fc5d13909fb4bb01485765a2'
  at: 26000000
  is: '3443238166777613'
  says: the same balance at block 26,000,000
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
  note: "tools/verify_card.py, another model, from --prepare: Source lines and node checks settle it: ECDSA admin-only userOp and setPermissionsForSigner paths, one plain-address admin, direct execute kept; no duplicate at this address."
  claims: "341a024139c8b9dc3ebcdd9e6c77306c3cc69817727fdbc060e84568554f3656"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends setPermissionsForSigner (AccountPermissions.sol l.57-77; no caller check: setter-open) itself, outside ERC-4337 validation, after its own wallet vouches for its signature, and names a new admin; the lead's #3781 ruling that a setter the holder signs and sends itself counts."
related: []
---

## What happens

This thirdweb Account wallet accepts user operations and admin changes on its one admin's ECDSA signature; the admin, a plain address, can also call execute directly. If that admin's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) recovers a user operation's signer with ECDSA and accepts a stored admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The [wallet](https://etherscan.io/address/0xd474ceca14463ff1fc5d13909fb4bb01485765a2) holds 0.0034 ETH, the same as at block 26,000,000.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the thirdweb Account implementation 0xf221...a346. _validateSignature (AccountCore 214-217) recovers the user operation's signer with ECDSA and isValidSigner accepts it when it is a stored admin (lines 92-94). setPermissionsForSigner (AccountPermissions 65-77, 145-146) needs an ECDSA signature from an admin and adds or removes admins. execute accepts the EntryPoint or a direct call from an admin (Account.sol line 46), so the admin can still move ETH directly. initialize has already run. getAllAdmins returns one plain address with no code at the block; getAllSigners is empty.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: the source recovers with ECDSA only (AccountCore 214-217, AccountPermissions 145-146).
- Ruled out: a direct way to add an admin: initialize reverts as already initialized, and execute reverts for any caller but the EntryPoint or an admin.
- Ruled out: use: the dossier lists no transactions; the wallet only holds a balance that did not change between blocks 26,000,000 and 26,438,999, so no call is claimed.
- Ruled out: the parent card's wallet and its other copies hold their own admins and state; none of them is judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: the admin sends its own signed setPermissionsForSigner and vouches.
