---
id: managedaccount-91ac2609-rotate-signer-before-migrating
format: 2
title: Wallet admin must add a new admin before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the admin's account takes real code; it can send its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91ac260980952332226c7eba90a7945f7b3570be'
  name: ManagedAccount
  code: verified
  code_url: https://etherscan.io/address/0xba32ab516e5886b83d67cea1b4ff4ad1947479bf#code
  proxy_of: '0xba32ab516e5886b83d67cea1b4ff4ad1947479bf'
  copies: 504
  family: d4855157c75a71692f54c6120ee62340
value:
  usd: 68
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new admin key with setPermissionsForSigner before moving the admin account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xba32ab516e5886b83d67cea1b4ff4ad1947479bf'
  file: contracts/prebuilts/account/utils/AccountCore.sol
  line: 215
  has: address signer = hash.recover(userOp.signature);
  says: each user operation's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: adminok
  source: '0xba32ab516e5886b83d67cea1b4ff4ad1947479bf'
  file: contracts/prebuilts/account/utils/AccountCore.sol
  line: 92
  has: if (_accountPermissionsStorage().isAdmin[_signer]) {
  says: a recovered address stored as admin is accepted
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xba32ab516e5886b83d67cea1b4ff4ad1947479bf'
  file: contracts/external-deps/openzeppelin/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile
  for:
  - what
- id: permsig
  source: '0xba32ab516e5886b83d67cea1b4ff4ad1947479bf'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  line: 146
  has: success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);
  says: a permission change counts only if an admin's ECDSA signature recovers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permset
  source: '0xba32ab516e5886b83d67cea1b4ff4ad1947479bf'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  lines:
  - 57
  - 77
  has: _setAdmin(targetSigner, _isAdmin);
  says: setPermissionsForSigner adds or removes an admin once an admin has signed the request
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-perm
  selector: '0xba32ab516e5886b83d67cea1b4ff4ad1947479bf'
  fn: setPermissionsForSigner((address,uint8,address[],uint256,uint128,uint128,uint128,uint128,bytes32),bytes)
  says: setPermissionsForSigner runs in the clone's implementation itself, not through the factory's router
  for:
  - notes
- id: admins
  call: '0x91ac260980952332226c7eba90a7945f7b3570be'
  fn: getAllAdmins()(address[])
  is:
  - '0xCE48ff8cb2dBa70f4d39632242B82B76992DAe1D'
  says: the wallet has one admin
  for:
  - justification
  - what
  - whose
- id: admincode
  code: '0xce48ff8cb2dba70f4d39632242b82b76992dae1d'
  is: empty
  says: the admin has no code at the block, so it signs today
  for:
  - notes
- id: session
  call: '0x91ac260980952332226c7eba90a7945f7b3570be'
  fn: isActiveSigner(address)(bool)
  args:
  - '0x7540902869Ae0ab075600bAe8eeBDD726440A531'
  is: 'false'
  says: the wallet's one session signer is no longer active
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x91ac260980952332226c7eba90a7945f7b3570be'
  is: '37731309349435596'
  says: the wallet holds about 0.038 ETH
  for:
  - whose
- id: route
  call: '0x91ac260980952332226c7eba90a7945f7b3570be'
  fn: getImplementationForFunction(bytes4)(address)
  args:
  - '0xb61d27f6'
  is: '0xCD68591e4F9FA55c4a9938A5574E22517047a055'
  says: execute is routed to the extension at 0xcd68...a055
  for:
  - evidence-2
  - what
- id: direct
  source: '0xcd68591e4f9fa55c4a9938a5574e22517047a055'
  file: contracts/prebuilts/account/utils/AccountExtension.sol
  lines:
  - 42
  - 47
  has: isAdmin(msg.sender)
  says: onlyAdminOrEntrypoint lets an admin call execute directly
  for:
  - evidence-2
  - what
- id: setup
  tx: '0xbabd97afc1823dc222e85d1fc0bed60a1f4b8cd5febcf44dce40069778a39e93'
  to: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  ok: true
  says: a relayed operation of this wallet went through the EntryPoint in 2025
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x91ac260980952332226c7eba90a7945f7b3570be'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: "the account trusts EntryPoint v0.6"
  for: [what]
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-91ac2609, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: thirdweb managed account: admin changes need an admin''s ECDSA signature with no direct path,
    so the only admin (an EOA) must add another admin before its account takes real code; execute stays a direct
    call, nothing locked. PQ-17, INFORMATIONAL (re-rated from LOW), liveness. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setPermissionsForSigner (AccountPermissions.sol:57-77) sets admins only after verifySignerPermissionRequest recovers an admin via ECDSA (line 146); no direct-call admin setter exists"
  claims: "ef7cfaf3abbb529795dbe013308645d9dabae09ac8b5750dce4af5d4a813bb72"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "7de9e2f16cfdbcfa0dc22c544cba62f1f42b8fd0bf69729bcefc9ca801bd3b2b"
- who: "skylenet:T-01a29b68-1c7a-7552-a560-73446af9be3d, Amazon Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the admin before any admin code can vouch; a self-sent setPermissionsForSigner runs the admin's code first, so the migration notice holds."
  claims: "4bc52888d815b944e38f3abdf1893ee74cd14859bc8b241ca32f5c095d5a1732"
related: []
---

## What happens

The wallet's admin signs its relayed operations and signer changes with ECDSA. If the admin's account takes real code, it can send both itself, the operations to EntryPoint v0.6: its wallet runs first in that transaction and vouches, so its signatures still count.

## Evidence

- [The signature check](https://etherscan.io/address/0xba32ab516e5886b83d67cea1b4ff4ad1947479bf#code) recovers each operation's signer with ECDSA and accepts a stored admin; a new admin needs an admin's signature.
- [execute](https://etherscan.io/address/0xcd68591e4f9fa55c4a9938a5574e22517047a055#code) also accepts a direct call from an admin, so an admin with real code can still move the wallet's funds.

## Reviewer notes

### Mechanism

The address is a minimal clone of ManagedAccount (thirdweb account code). validateUserOp (BaseAccount) calls _validateSignature (AccountCore.sol line 215), which recovers the signer of the user operation hash with OpenZeppelin ECDSA (ecrecover, ECDSA.sol line 139) and accepts it when isAdmin is set for it (line 92) or it is an active session signer. setPermissionsForSigner (AccountPermissions.sol lines 57-105) adds or removes admins and session signers only when verifySignerPermissionRequest recovers an admin from an EIP-712 signature (lines 141-147, recover at line 229). Both functions are in the clone's implementation itself (selectors present). execute and executeBatch are routed through the factory to the extension at 0xcd68...a055, whose onlyAdminOrEntrypoint modifier accepts the EntryPoint or a direct call from an admin (AccountExtension.sol lines 42-47). At the block the wallet has one admin, an EOA without code, and one session signer whose permission ended in July 2025. Under EIP-8151 an admin whose account takes real code no longer recovers: its user operations, its permission requests and its ERC-1271 answers for the wallet fail, while direct execute calls still work. So the admin must add a new admin key before migrating, or the wallet can never change its admins again through its own functions.

### Checks

- Header facts: this address alone, at block 26,438,999; 504 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: _validateSignature and verifySignerPermissionRequest compare the ECDSA-recovered address with storage and never ask the signer (AccountCore.sol lines 210-225, AccountPermissions.sol lines 141-147).
- Ruled out: a direct path for the whole act (signed-shortcut pattern): execute stays open to an admin by direct call, but adding or removing an admin has no direct-call path; setPermissionsForSigner needs an admin's signature, so the key must be rotated before migrating.
- Ruled out: the session signer 0x7540902869ae0ab075600bae8eebdd726440a531: its permission ended in July 2025 and isActiveSigner returns false at the block.
- Ruled out: a key that already has real code: the admin 0xce48ff8cb2dba70f4d39632242b82b76992dae1d has no code at the block.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ecrecover with all gas forwarded.
- Ruled out: an unused implementation: this address is an initialized clone with its own admin, its own ETH and signed operations from 2025 (tx 0xbabd97af...).
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
