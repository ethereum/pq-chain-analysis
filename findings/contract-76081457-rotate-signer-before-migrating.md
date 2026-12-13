---
id: contract-76081457-rotate-signer-before-migrating
format: 2
title: Batch router's route signer must be rotated before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the route signer's account takes real code; the admin, an account without code, can grant
  the role anew.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x760814571b1b0b543e0411913531981abde7a9de'
  code: bytecode
  code_url: https://etherscan.io/address/0x760814571b1b0b543e0411913531981abde7a9de#code
  proxy_of: '0x05bfb688547ba9de4305cd50526009978adb4a50'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Grant ROUTE_SIGNER_ROLE to a new key and revoke the old one before moving the route signer's account to
  real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x05bfb688547ba9de4305cd50526009978adb4a50'
  has: 60015afa1561170e57
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signer-check
  bytecode: '0x05bfb688547ba9de4305cd50526009978adb4a50'
  has: 5b9885165f9081525f80516020613553833981519152602090815260409091205490999060ff161561114957
  says: the recovered address is looked up in the role mapping at code offset 0x3553 and the call reverts with InvalidSignature
    if unset
  for:
  - evidence-1
  - justification
  - what
- id: role-slot
  bytecode: '0x05bfb688547ba9de4305cd50526009978adb4a50'
  has: 0549f793d3be18b1333a0d8d810d51e35b1871cb86998893d0041143b34db25d
  says: the code holds the AccessControl member slot of keccak256("ROUTE_SIGNER_ROLE")
  for:
  - evidence-1
  - what
- id: caller
  bytecode: '0x05bfb688547ba9de4305cd50526009978adb4a50'
  has: 5b16330361129257
  says: the batch function reverts with UnauthorizedUser unless the caller is the user named in the call
  for:
  - what
  - whose
- id: no-1271
  bytecode: '0x05bfb688547ba9de4305cd50526009978adb4a50'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
  - what
- id: grant
  selector: '0x05bfb688547ba9de4305cd50526009978adb4a50'
  fn: grantRole(bytes32,address)
  says: the code has grantRole, which gives a role to a new account
  for:
  - action
  - evidence-3
  - justification
  - what
- id: role-admin
  call: '0x760814571b1b0b543e0411913531981abde7a9de'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xc7f265dd0feed1f004409a1379164fcd6f461cdbe190e42d0c0e41f261e5d1ca'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role of ROUTE_SIGNER_ROLE on the proxy is DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x760814571b1b0b543e0411913531981abde7a9de'
  fn: paused()(bool)
  is: false
  says: the proxy is not paused at the block, so the batch function is open
  for:
  - what
- id: initialized
  storage: '0x760814571b1b0b543e0411913531981abde7a9de'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy was initialized (Initializable version 1)
  for:
  - notes
- id: f-signer-role
  call: '0x760814571b1b0b543e0411913531981abde7a9de'
  data: '0x91d14854c7f265dd0feed1f004409a1379164fcd6f461cdbe190e42d0c0e41f261e5d1ca0000000000000000000000009d7ed470d3573d1e7e9d795be447d9881b19ee64'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: hasRole shows 0x9d7ed470 holds ROUTE_SIGNER_ROLE on the proxy
  for:
  - evidence-2
  - what
- id: f-admin-role
  call: '0x760814571b1b0b543e0411913531981abde7a9de'
  data: '0x91d1485400000000000000000000000000000000000000000000000000000000000000000000000000000000000000001bbe7309c1299bcb9e03c67e2c631547d8367d85'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: hasRole shows 0x1bbe7309 holds DEFAULT_ADMIN_ROLE on the proxy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: f-signer-code
  code: '0x9d7ed470d3573d1e7e9d795be447d9881b19ee64'
  is: empty
  says: the route signer account has no code at the block
  for:
  - evidence-2
- id: f-admin-code
  code: '0x1bbe7309c1299bcb9e03c67e2c631547d8367d85'
  is: empty
  says: the admin account has no code at the block
  for:
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-76081457, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An ERC-1967 batch router proxy (unverified implementation, read from its bytes): a batch counts
    only if the recovered signer holds ROUTE_SIGNER_ROLE; the signer and the default admin, who can grant the role
    to a new key, have no code; live at the block. INFORMATIONAL (PQ-17), a migration notice; a candidate at bytecode
    level. Other role holders need logs. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: batch recovers the signer and requires ROUTE_SIGNER_ROLE (ecdsa, signer-check, role-slot); grantRole by the default admin (grant, role-admin, f-admin-role); not paused"
  claims: "6132a2918aa59a5ed5d6c649c842f5099770b8cae9a4f9f7a1c7a30f3838ba80"
related: []
---

## What happens

Users send token batches that a key holding the router's route signer role signed with ECDSA; the router is not paused. If that key's account takes real code, batches fail until the admin grants the role to a new key. An EIP-7702 delegation keeps working.

## Evidence

- [Implementation code](https://etherscan.io/address/0x05bfb688547ba9de4305cd50526009978adb4a50#code): the batch function recovers the signer and reverts unless it holds ROUTE_SIGNER_ROLE.
- [Route signer](https://etherscan.io/address/0x9d7ed470d3573d1e7e9d795be447d9881b19ee64) holds the signer role; it and the default admin 0x1bbe7309 have no code.
- [Implementation code](https://etherscan.io/address/0x05bfb688547ba9de4305cd50526009978adb4a50#code): grantRole and revokeRole replace a role holder; no ERC-1271 check exists for a signer with code.

## Reviewer notes

### Mechanism

Unverified UUPS implementation (EIP-712 name GcBatchTransferExecutionRouter), read from its bytecode. Selector 0x9addec7a (name unknown) is the only entry that reaches the recovery: nonReentrant, whenNotPaused, the caller must equal the user address at calldata 0x64 (UnauthorizedUser), chain id and the verifying-contract field must match, the deadline at calldata 0x144 must not have passed (DeadlineExpired), the batch id and the user's nonce must be unused, then fee caps and allowed-token and allowed-platform flags. The signature (65 bytes) goes to OpenZeppelin ECDSA.recover, which calls precompile 1 with all remaining gas. The recovered address is hashed with the precomputed slot of _roles[ROUTE_SIGNER_ROLE] in AccessControl's namespaced storage (keccak of the role id and 0x02dd7bc7...7b626800) and the call reverts with InvalidSignature unless the flag is set. The batch id and nonce are then marked used and the tokens move. grantRole and revokeRole are the stock OpenZeppelin functions; the signer role's admin is DEFAULT_ADMIN_ROLE. At the block the proxy is initialized (version 1) and not paused, so the path is live; 0x9d7ed470d3573d1e7e9d795be447d9881b19ee64 holds the signer role and 0x1bbe7309c1299bcb9e03c67e2c631547d8367d85 the admin role, both accounts without code. The code keeps no member list, so other holders need the logs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas to the precompile.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: a signature others already acted on: the route is checked in the same call that uses it.
- Ruled out: a second signed path: one jump reaches the recovery routine, from selector 0x9addec7a alone.

### Questions

- Do accounts other than 0x9d7ed470d3573d1e7e9d795be447d9881b19ee64 hold ROUTE_SIGNER_ROLE, or other than 0x1bbe7309c1299bcb9e03c67e2c631547d8367d85 hold DEFAULT_ADMIN_ROLE, on the proxy at block 26,438,999? The code keeps no member list; the proxy's RoleGranted and RoleRevoked logs show them.
- Is the proxy in use: how many calls to selector 0x9addec7a reached it in the 90 days to block 26,438,999, and when was the last?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
