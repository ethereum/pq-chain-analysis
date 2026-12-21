---
id: account-4ae9fdda-rotate-signer-before-migrating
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
  address: '0x4ae9fdda8f46fa0512d091997efe9300bbbf9483'
  name: Account
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code
  proxy_of: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
  copies: 15444
  family: 49a157ce3d241837ca00130f4b0b3af7
value:
  usd: 2166
  whose: users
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
  - what
- id: clone-target
  bytecode: '0x4ae9fdda8f46fa0512d091997efe9300bbbf9483'
  has: 363d3d373d3d3d363d7305de8ecffcdf28304bfe8f1bb418fbfe6da3fe675af43d82803e903d91602b57fd5bf3
  says: the clone's code fixes its implementation to the verified Account
  for:
  - notes
- id: uo-recover
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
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
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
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
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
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
  source: '0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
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
- id: exec-admin
  call: '0x4ae9fdda8f46fa0512d091997efe9300bbbf9483'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5a31ae93dcbc8eccf057b17b87702516a619825a'
  is: 0x
  says: the admin can call execute directly and move the wallet's ETH
  for:
  - whose
- id: admins
  call: '0x4ae9fdda8f46fa0512d091997efe9300bbbf9483'
  fn: getAllAdmins()(address[])
  is:
  - '0x5a31ae93dcbc8eccf057b17b87702516a619825a'
  says: the wallet has one admin
  for:
  - evidence-3
  - justification
  - what
- id: admin-code
  code: '0x5a31ae93dcbc8eccf057b17b87702516a619825a'
  is: empty
  says: the admin is a plain address
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-nonce
  nonce: '0x5a31ae93dcbc8eccf057b17b87702516a619825a'
  is: 0
  says: the admin has sent no transaction
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4ae9fdda8f46fa0512d091997efe9300bbbf9483'
  is: '1200000000000000000'
  says: the wallet holds 1.2 ETH
  for:
  - evidence-3
  - what
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: Checks pass; _validateSignature (AccountCore:214) and setPermissionsForSigner (AccountPermissions:145) use ECDSA only, _setAdmin is reached only by signed request, so PQ-17 holds."
  claims: "8198f4539756662993b50327e1d632f8c3bc8c940f3947eb163ebc6656e72a71"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends setPermissionsForSigner (AccountPermissions.sol l.57-77; no caller check: setter-open) itself, outside ERC-4337 validation, after its own wallet vouches for its signature, and names a new admin; the lead's #3781 ruling that a setter the holder signs and sends itself counts."
related: []
---

## What happens

This thirdweb Account wallet holds 1.2 ETH and trusts one admin's ECDSA signature for user operations and admin changes. If that plain-address admin's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) recovers a user operation's signer with ECDSA and accepts a stored admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The [wallet](https://etherscan.io/address/0x4ae9fdda8f46fa0512d091997efe9300bbbf9483) holds 1.2 ETH, and its one admin is a plain address that has sent no transaction.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the thirdweb Account implementation 0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67, which its factory names as accountImplementation. _validateSignature (AccountCore lines 210-225) recovers the user operation's signer with ECDSA and isValidSigner (lines 90-94) accepts a stored admin. setPermissionsForSigner (AccountPermissions lines 57-105) recovers the request signer with ECDSA (lines 145-146, 228-230), requires an admin and adds or removes admins (lines 71-77). execute and executeBatch also accept a direct call from an admin (Account line 46), so the admin can still move funds directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: _validateSignature and verifySignerPermissionRequest recover with ECDSA only (AccountCore 214-217, AccountPermissions 145-146).
- Ruled out: session signers: getAllSigners is empty at the block, so the admin is the only key.
- Ruled out: a break with nobody migrating: ECDSA recovery here is not given a fixed gas amount.
- Ruled out: use: the EntryPoint's default-key nonce for this wallet is 0 at the block, so no user operation has run through it on that key; the card does not say more about use than its balance.
- Ruled out: the parent card's copy at 0x79383f1a clones another implementation (0xf22175c8...) and has its own admin and holdings; this wallet's are read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: the admin sends its own signed setPermissionsForSigner and vouches.
