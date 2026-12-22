---
id: account-9bc7fe0f-rotate-signer-before-migrating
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
  address: '0x9bc7fe0fbbe47e4bdd6d354fa6cf64c4b0107803'
  name: Account
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code
  proxy_of: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  copies: 15444
  family: 49a157ce3d241837ca00130f4b0b3af7
value:
  usd: 4285
  basis: held
activity: {}
impact: liveness
action: Have the admin sign a setPermissionsForSigner request adding another plain-address admin before its account
  takes real code.
evidence_level: source
checks:
- id: thirdweb
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  line: 4
  has: /// @author thirdweb
  says: the verified source names thirdweb as its author
  for:
  - project
- id: clone
  code: '0x9bc7fe0fbbe47e4bdd6d354fa6cf64c4b0107803'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code, an EIP-1167 clone's size
  for:
  - notes
- id: clone-target
  bytecode: '0x9bc7fe0fbbe47e4bdd6d354fa6cf64c4b0107803'
  has: 363d3d373d3d3d363d7305de8ecffcdf28304bfe8f1bb418fbfe6da3fe675af43d82803e903d91602b57fd5bf3
  says: the clone's code fixes its implementation, with no way to change it
  for:
  - notes
- id: uo-recover
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  file: contracts/prebuilts/account/utils/AccountCore.sol
  line: 215
  has: address signer = hash.recover(userOp.signature);
  says: a user operation's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: uo-admin
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  file: contracts/prebuilts/account/utils/AccountCore.sol
  line: 92
  has: if (_accountPermissionsStorage().isAdmin[_signer]) {
  says: a recovered signer that is a stored admin is accepted
  for:
  - evidence-1
  - what
- id: perm-recover
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  line: 146
  has: success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);
  says: a permission request counts only if its recovered signer is an admin
  for:
  - evidence-2
  - justification
  - what
- id: perm-set
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  line: 76
  has: _setAdmin(targetSigner, _isAdmin);
  says: setPermissionsForSigner adds or removes an admin once the signature check passes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admins
  call: '0x9bc7fe0fbbe47e4bdd6d354fa6cf64c4b0107803'
  fn: getAllAdmins()(address[])
  is:
  - '0x68e92046E65efc8D42A197d7d473F0c458DFE8D3'
  says: the wallet has one admin
  for:
  - action
  - justification
  - what
- id: admin-code
  code: '0x68e92046e65efc8d42a197d7d473f0c458dfe8d3'
  is: empty
  says: the admin is a plain address
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signers
  call: '0x9bc7fe0fbbe47e4bdd6d354fa6cf64c4b0107803'
  fn: getAllSigners()((address,address[],uint256,uint128,uint128)[])
  is: []
  says: the wallet has no session signers
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9bc7fe0fbbe47e4bdd6d354fa6cf64c4b0107803'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9bc7fe0fbbe47e4bdd6d354fa6cf64c4b0107803'
  is: '4289750000'
  says: the wallet holds 4,289.75 USDT
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: setter-open
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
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
  note: "tools/verify_card.py, another model, from --prepare: Source lines AccountCore:92/215 and AccountPermissions:76/146 check one stored ECDSA admin (plain address, per getAllAdmins and empty code); no ERC-1271 branch on those paths."
  claims: "f9fcca11fb60b51da0284045ccb16ea6872434c3ca73560eebfa83e5ca38f0f7"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends setPermissionsForSigner (AccountPermissions.sol l.57-77; no caller check: setter-open) itself, outside ERC-4337 validation, after its own wallet vouches for its signature, and names a new admin; the lead's #3781 ruling that a setter the holder signs and sends itself counts."
related: []
---

## What happens

This thirdweb Account wallet accepts user operations and admin changes only on its one admin's ECDSA signature. If that plain-address admin's account takes real code, its signatures stop counting and no admin can be added. An EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) recovers a user operation's signer with ECDSA and accepts a stored admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The wallet holds [4,289.75 USDT](https://etherscan.io/address/0x9bc7fe0fbbe47e4bdd6d354fa6cf64c4b0107803#tokentxns) and 0 ETH at the block; its admin is a plain address.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of the thirdweb Account implementation 0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67 (a different implementation from the parent card's 0xf221...a346, with the same AccountCore and AccountPermissions logic). _validateSignature (AccountCore, line 215) recovers the user operation's signer with ECDSA and isValidSigner accepts it when it is a stored admin (line 92). setPermissionsForSigner recovers the request's signer with ECDSA (AccountPermissions line 146), requires an admin, and sets or removes admins (line 76). execute and executeBatch also accept a direct call from an admin (Account line 46), so the admin can still move assets by direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: signatures are recovered with ECDSA only (AccountCore line 215, AccountPermissions line 146, Account isValidSignature line 76).
- Ruled out: a direct path for admin changes: initialize reverts as already initialized and no other function sets an admin without an admin's signature.
- Ruled out: session signers: getAllSigners is empty at the block.
- Ruled out: use of the wallet by user operations was not checked; it is shown only to hold USDT, so the card does not say it is active.
- Ruled out: the parent card's address (0x79383f1a...) is a separate wallet; its facts are not reused here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: the admin sends its own signed setPermissionsForSigner and vouches.
