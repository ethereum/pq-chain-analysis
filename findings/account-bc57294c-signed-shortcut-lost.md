---
id: account-bc57294c-signed-shortcut-lost
format: 2
title: thirdweb Account loses signed user operations if its admin takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only the signed/gasless path; the admin can still call execute directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xbc57294c3287b73413713766bc5b29425c15f200"
  name: "Account"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbc57294c3287b73413713766bc5b29425c15f200#code
  proxy_of: "0xd3d756c9a98ac8e4b642af1cc07ac51d33b80031"
  copies: 20
  family: "0xfcc6ec0f439ab8bb0f3ef7a9a1b5a18430de1fad75e50851bb7f2be90961d465"
  upgradeable: "no"
  admin: "0x407196fbd0f15439a0713b18d759a7da8d704cf7"
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: Call execute or executeBatch directly, or add a new admin first, before the current admin's account takes real code.
evidence_level: source
checks:
- id: cloneaddr
  bytecode: "0xbc57294c3287b73413713766bc5b29425c15f200"
  has: "d3d756c9a98ac8e4b642af1cc07ac51d33b80031"
  says: the clone's embedded target is the Account implementation
  for:
  - notes
  - upgradeable
- id: clonecode
  code: "0xbc57294c3287b73413713766bc5b29425c15f200"
  is: contract
  bytes: 45
  says: a 45-byte EIP-1167 clone, not an EIP-7702 delegation
  for:
  - notes
- id: admins
  call: "0xbc57294c3287b73413713766bc5b29425c15f200"
  fn: getAllAdmins()(address[])
  is:
  - "0x407196fbd0f15439a0713b18d759a7da8d704cf7"
  says: this clone's one admin
  for:
  - justification
  - what
  - whose
  - admin
- id: admin-code
  code: "0x407196fbd0f15439a0713b18d759a7da8d704cf7"
  is: empty
  says: the admin is a plain address
  for:
  - justification
  - what
- id: admin-nonce
  nonce: "0x407196fbd0f15439a0713b18d759a7da8d704cf7"
  is: 0
  says: the admin has never sent a transaction
  for:
  - notes
- id: validate
  source: "0xd3d756c9a98ac8e4b642af1cc07ac51d33b80031"
  file: contracts/prebuilts/account/utils/AccountCore.sol
  lines: [214, 217]
  has: address signer = hash.recover(userOp.signature);
  says: a user operation passes only if ECDSA recovers an admin, or an active scoped signer
  for:
  - evidence-1
  - justification
  - what
- id: onlyadminorep
  source: "0xd3d756c9a98ac8e4b642af1cc07ac51d33b80031"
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
  source: "0xd3d756c9a98ac8e4b642af1cc07ac51d33b80031"
  file: contracts/prebuilts/account/non-upgradeable/Account.sol
  lines: [111, 114]
  has: function execute(address _target, uint256 _value, bytes calldata _calldata) external virtual onlyAdminOrEntrypoint {
  says: execute is gated only by onlyAdminOrEntrypoint
  for:
  - evidence-2
  - what
- id: exec-direct-admin
  call: "0xbc57294c3287b73413713766bc5b29425c15f200"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x407196fbd0f15439a0713b18d759a7da8d704cf7"
  is: 0x
  says: the admin can call execute directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-direct-other
  call: "0xbc57294c3287b73413713766bc5b29425c15f200"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: another address cannot call execute
  for:
  - evidence-2
- id: addadmin-src
  source: "0xd3d756c9a98ac8e4b642af1cc07ac51d33b80031"
  file: contracts/extension/upgradeable/AccountPermissions.sol
  lines: [57, 66]
  has: (bool success, address signer) = verifySignerPermissionRequest(_req, _signature);
  says: adding a new admin needs an existing admin's ECDSA signature over an EIP-712 request, with no direct-call route
  for:
  - action
  - what
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0xbc57294c3287b73413713766bc5b29425c15f200"
  is: "1945081"
  says: the account holds 1.95 USDC
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: validate-sel
  bytecode: '0xd3d756c9a98ac8e4b642af1cc07ac51d33b80031'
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
  claims: "2febc6037af840f08d9934f6111737a89dfd1e9ff83ea2ca3f9662623c199df1"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the admin by plain ECDSA in the bundler's transaction; the admin's code cannot run first, so no vouch can be set; unfixed no-vouch holds."
  claims: "36ea444c88fad20c3731e47f0408bb25b57d8e7f87c3f5aa408b48d4625c4ea0"
related: []
---

## What happens

This thirdweb smart account runs user operations and ERC-1271 checks by plain ECDSA against its admin. If the admin migrates to real code, signed and gasless transactions fail; the admin can still call execute or executeBatch directly, and no vouch can be set in the bundler's validation.

## Evidence

- [_validateSignature](https://sourcify.dev/server/repo-ui/1/0xd3d756c9a98ac8e4b642af1cc07ac51d33b80031) accepts a user operation only if ECDSA recovers an admin or active signer.
- [execute and executeBatch](https://sourcify.dev/server/repo-ui/1/0xd3d756c9a98ac8e4b642af1cc07ac51d33b80031) accept a direct call from any admin, with no signature.
- The [account](https://etherscan.io/address/0xbc57294c3287b73413713766bc5b29425c15f200) holds 1.95 USDC and is controlled by one plain-address admin.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of Account 0xd3d756c9a98ac8e4b642af1cc07ac51d33b80031 (thirdweb's ERC-4337 smart account, same source as the sibling family on implementation 0xf22175c80c6e074c171811c59c6c0087e2a6a346, EntryPoint v0.6), initialized with one admin. validateUserOp -> _validateSignature (AccountCore.sol, lines 210-225) recovers the signer by plain ECDSA (line 214-215) and accepts it only if isAdmin(signer) or an active, scoped signer, with no ERC-1271 branch anywhere on this path. execute and executeBatch (Account.sol, lines 111-128) are gated only by onlyAdminOrEntrypoint (lines 45-48), which accepts the EntryPoint or a direct call from any admin address, with no signature at all. isValidSignature (the account's own ERC-1271) is a separate, outward-facing check that also only does ECDSA, with no fallback to the signer's own code. Adding a new admin (setPermissionsForSigner, AccountPermissions.sol, lines 57-105) itself needs an existing admin's ECDSA signature over an EIP-712 request, with no direct-call route, so the lone admin cannot appoint a successor once its account takes real code; it can, however, keep acting through execute directly, forever. The admin 0x407196fbd0f15439a0713b18d759a7da8d704cf7 has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,590,000; the family counts 20 addresses running this clone code, each its own wallet; this is the family's richest.
- Ruled out: a wallet fully locked by its stored key (PQ-17): the admin keeps the full value-moving act (execute, executeBatch) by direct call, confirmed on chain (admin succeeds, a non-admin reverts), so this is a lost signed shortcut for the act of executing, not a key the wallet refuses until it is replaced.
- Ruled out: an ERC-1271 route for a migrated admin: neither _validateSignature nor the account's own isValidSignature ever asks the recovered address through ERC-1271; both are pure ECDSA.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas.
- Ruled out: an unset admin: getAllAdmins returns one non-empty address.
- Noted, not a fix: setPermissionsForSigner (adding a new admin) is itself signature-gated with no direct-call escape, so a migrated lone admin cannot appoint a successor; it can still act directly through execute indefinitely.

### History

- 2026-12-09: filed as the parent of a post-snapshot family, from the verified source and reads at block 26,590,000.
- 2026-12-18: rewritten for the amended EIP-8151.
