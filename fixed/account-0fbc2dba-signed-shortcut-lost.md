---
id: account-0fbc2dba-signed-shortcut-lost
format: 2
title: thirdweb Account loses signed user operations if its admin takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the admin's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0fbc2dba30859b7fce4dcf299cce31cbea228b68"
  name: "Account"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0fbc2dba30859b7fce4dcf299cce31cbea228b68#code
  proxy_of: "0xf22175c80c6e074c171811c59c6c0087e2a6a346"
  copies: 48
  family: "0xe9393ce0d2fcbe73f18ed71ba733e729f7bfe4e241f80de7e4044fcc229b918e"
  upgradeable: "no"
  admin: "0x43f4c3db814440f954575c1612a1b4cb4142460f"
value:
  usd: 6278
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Call execute or executeBatch directly, or add a new admin first, before the current admin's account takes real code.
evidence_level: source
checks:
- id: cloneaddr
  bytecode: "0x0fbc2dba30859b7fce4dcf299cce31cbea228b68"
  has: "f22175c80c6e074c171811c59c6c0087e2a6a346"
  says: the clone's embedded target is the Account implementation
  for:
  - notes
  - upgradeable
- id: clonecode
  code: "0x0fbc2dba30859b7fce4dcf299cce31cbea228b68"
  is: contract
  bytes: 45
  says: a 45-byte EIP-1167 clone, not an EIP-7702 delegation
  for:
  - notes
- id: admins
  call: "0x0fbc2dba30859b7fce4dcf299cce31cbea228b68"
  fn: getAllAdmins()(address[])
  is:
  - "0x43f4c3db814440f954575c1612a1b4cb4142460f"
  says: this clone's one admin
  for:
  - justification
  - what
  - whose
  - admin
- id: admin-code
  code: "0x43f4c3db814440f954575c1612a1b4cb4142460f"
  is: empty
  says: the admin is a plain address
  for:
  - justification
  - what
- id: admin-nonce
  nonce: "0x43f4c3db814440f954575c1612a1b4cb4142460f"
  is: 0
  says: the admin has never sent a transaction
  for:
  - notes
- id: validate
  source: "0xf22175c80c6e074c171811c59c6c0087e2a6a346"
  file: contracts/prebuilts/account/utils/AccountCore.sol
  lines: [214, 217]
  has: address signer = hash.recover(userOp.signature);
  says: a user operation passes only if ECDSA recovers an admin, or an active scoped signer
  for:
  - evidence-1
  - justification
  - what
- id: onlyadminorep
  source: "0xf22175c80c6e074c171811c59c6c0087e2a6a346"
  file: contracts/prebuilts/account/non-upgradeable/Account.sol
  lines: [45, 48]
  has: 'require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), "Account: not admin or EntryPoint.");'
  says: execute and executeBatch accept a direct call from any admin, with no signature at all
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execute-src
  source: "0xf22175c80c6e074c171811c59c6c0087e2a6a346"
  file: contracts/prebuilts/account/non-upgradeable/Account.sol
  lines: [111, 114]
  has: function execute(address _target, uint256 _value, bytes calldata _calldata) external virtual onlyAdminOrEntrypoint {
  says: execute is gated only by onlyAdminOrEntrypoint
  for:
  - evidence-2
  - what
- id: exec-direct-admin
  call: "0x0fbc2dba30859b7fce4dcf299cce31cbea228b68"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x43f4c3db814440f954575c1612a1b4cb4142460f"
  is: 0x
  says: the admin can call execute directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-direct-other
  call: "0x0fbc2dba30859b7fce4dcf299cce31cbea228b68"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: another address cannot call execute
  for:
  - evidence-2
- id: addadmin-src
  source: "0xf22175c80c6e074c171811c59c6c0087e2a6a346"
  file: contracts/extension/upgradeable/AccountPermissions.sol
  lines: [57, 66]
  has: (bool success, address signer) = verifySignerPermissionRequest(_req, _signature);
  says: adding a new admin needs an existing admin's ECDSA signature over an EIP-712 request, with no direct-call route
  for:
  - action
  - what
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0x0fbc2dba30859b7fce4dcf299cce31cbea228b68"
  is: "6282293698"
  says: the account holds 6,282.29 USDT
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: validate-sel
  bytecode: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x0fbc2dba30859b7fce4dcf299cce31cbea228b68'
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
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
  pattern: PQ-19
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature recovers an admin by plain ECDSA (AccountCore 214-215); execute/executeBatch accept a direct admin call (Account.sol 45-48, 111-128)."
  claims: "2c98f4267235a3a5d3bce6341f5acfa774d3fff51443ad31c9813e80174b4dad"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the admin by plain ECDSA in the bundler's transaction; the admin's code cannot run first, so no vouch can be set; unfixed no-vouch holds."
  claims: "11dcb7be5d47c5800aae07ff1a5d9ac62ff5baf07d04b4bc5906f3fddf62a3df"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "61d6c4d12cc416659392e70cc8b283aa708d5d3797f7dd81dc0364af252a0e44"
related: []
---

## What happens

This thirdweb smart account runs user operations by plain ECDSA against its admin; the admin can also call execute or executeBatch directly. If the admin's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- [_validateSignature](https://sourcify.dev/server/repo-ui/1/0xf22175c80c6e074c171811c59c6c0087e2a6a346) accepts a user operation only if ECDSA recovers an admin or active signer.
- [execute and executeBatch](https://sourcify.dev/server/repo-ui/1/0xf22175c80c6e074c171811c59c6c0087e2a6a346) accept a direct call from any admin, with no signature.
- The [account](https://etherscan.io/address/0x0fbc2dba30859b7fce4dcf299cce31cbea228b68) holds 6,282.29 USDT and is controlled by one plain-address admin.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of Account 0xf22175c80c6e074c171811c59c6c0087e2a6a346 (thirdweb's ERC-4337 smart account, EntryPoint v0.6 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789), initialized with one admin. validateUserOp -> _validateSignature (AccountCore.sol, lines 210-225) recovers the signer by plain ECDSA (line 214-215) and accepts it only if isAdmin(signer) or an active, scoped signer (isValidSigner, no ERC-1271 branch anywhere on this path). execute and executeBatch (Account.sol, lines 111-128) are gated only by onlyAdminOrEntrypoint (lines 45-48), which accepts the EntryPoint or a direct call from any admin address, with no signature at all. isValidSignature (the account's own ERC-1271, lines 71-93) is a separate, outward-facing check (for other contracts verifying this wallet's signature); it also only does ECDSA, with no fallback to the signer's own code. Adding a new admin (setPermissionsForSigner, AccountPermissions.sol, lines 57-105) itself needs an existing admin's ECDSA signature over an EIP-712 request, with no direct-call route, so the lone admin cannot appoint a successor once its account takes real code; it can, however, keep acting through execute directly, forever. The admin 0x43f4c3db814440f954575c1612a1b4cb4142460f has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,590,000; the family counts 48 addresses running this clone code, each its own wallet; this is the family's richest by stablecoin holdings.
- Ruled out: a wallet fully locked by its stored key (PQ-17): the admin keeps the full value-moving act (execute, executeBatch) by direct call, confirmed on chain (admin succeeds, a non-admin reverts), so this is a lost signed shortcut for the act of executing, not a key the wallet refuses until it is replaced.
- Ruled out: an ERC-1271 route for a migrated admin: neither _validateSignature nor the account's own isValidSignature ever asks the recovered address through ERC-1271; both are pure ECDSA.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas.
- Ruled out: an unset admin: getAllAdmins returns one non-empty address.
- Noted, not a fix: setPermissionsForSigner (adding a new admin) is itself signature-gated with no direct-call escape, so a migrated lone admin cannot appoint a successor; it can still act directly through execute indefinitely.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-12-09: filed as the parent of a post-snapshot family, from the verified source and reads at block 26,590,000.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
