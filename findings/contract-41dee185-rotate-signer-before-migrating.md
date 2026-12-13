---
id: contract-41dee185-rotate-signer-before-migrating
format: 2
title: Flowdesk resolver executors must rotate keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the executor key moves to real code; the role's admin can grant the role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41dee1855293e4450cd67459047f372d4d818143'
  project: flowdesk
  code: bytecode
  code_url: https://etherscan.io/address/0x41dee1855293e4450cd67459047f372d4d818143#code
  proxy_of: '0x3954a5bf350cb660a681152d7a30eb2124041f99'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 51
  basis: held
activity: {}
impact: liveness
action: Grant the executor role to a new key and revoke the old one before an executor account moves to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x3954a5bf350cb660a681152d7a30eb2124041f99'
  has: 60015afa
  says: the implementation calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL)
  for:
  - evidence-1
  - justification
  - what
- id: rolecheck
  bytecode: '0x3954a5bf350cb660a681152d7a30eb2124041f99'
  has: 5b6001600160a01b0381165f9081525f5160206151ec5f395f51905f52602052604090205460ff16156106a5
  says: after recovery the code reads the role mapping for the recovered address and reverts if it is not set
  for:
  - evidence-1
  - justification
  - what
- id: roleslot
  bytecode: '0x3954a5bf350cb660a681152d7a30eb2124041f99'
  has: 52fce5e8a5d0d9e8d1ea29f4525e512e9c27bf92cae50374d497f918ab48f382
  says: the role mapping slot used is that of EXECUTOR_ROLE in AccessControl's namespaced storage
  for:
  - evidence-1
  - what
- id: rolename
  call: '0x41dee1855293e4450cd67459047f372d4d818143'
  data: '0x07bd0265'
  is: '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  says: the role constant is keccak256('EXECUTOR_ROLE')
  for:
  - what
- id: signer
  call: '0x41dee1855293e4450cd67459047f372d4d818143'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0x960f1e3181e928210c02a34ee29bf3d354dd2ff5'
  is: true
  says: 0x960f1e31 holds the executor role at the block
  for:
  - action
  - evidence-2
  - what
- id: signercode
  code: '0x960f1e3181e928210c02a34ee29bf3d354dd2ff5'
  is: empty
  says: the executor account has no code at the block
  for:
  - what
- id: roleadmin
  call: '0x41dee1855293e4450cd67459047f372d4d818143'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the executor role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: grant
  selector: '0x3954a5bf350cb660a681152d7a30eb2124041f99'
  fn: grantRole(bytes32,address)
  says: the implementation has grantRole to add an executor
  for:
  - action
  - justification
- id: revoke
  selector: '0x3954a5bf350cb660a681152d7a30eb2124041f99'
  fn: revokeRole(bytes32,address)
  says: the implementation has revokeRole to remove an executor
  for:
  - action
  - justification
- id: no1271
  bytecode: '0x3954a5bf350cb660a681152d7a30eb2124041f99'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: domain
  call: '0x41dee1855293e4450cd67459047f372d4d818143'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000041dee1855293e4450cd67459047f372d4d818143000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000010466c6f776465736b5265736f6c76657200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the contract's EIP-712 domain names it FlowdeskResolver
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-41dee185, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x41dee185 is the FlowdeskResolver proxy (unverified implementation 0x3954a5bf, judged from bytecode):
    both signed paths accept only an ECDSA signer holding EXECUTOR_ROLE, with no ERC-1271 path; executor 0x960f1e31
    has no code, and a live 2-of-6 Safe holding the admin role can grant the role to a new key. PQ-17, INFORMATIONAL
    (re-rated from LOW), candidate: other role holders and whose 1 it holds need the role logs. Refuter agrees;
    no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: checks settle it: ecrecover+rolecheck gate on EXECUTOR_ROLE; code-less 0x960f1e31 holds it; grantRole/revokeRole rotate it; no ERC-1271 path \u2014 PQ-17 migration-notice fits"
  claims: "8e0a2bf85e24339ef55efe8c05c27ec3bb63d45e8b30afd17923ab219addb503"
related: []
---

## What happens

This resolver accepts a signed order or call only when the ECDSA signer holds its executor role. An executor key, an account without code, holds the role at this block. If that account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation code](https://etherscan.io/address/0x3954a5bf350cb660a681152d7a30eb2124041f99#code) recovers the signer with ECDSA and reverts unless it holds the executor role.
- On [the proxy](https://etherscan.io/address/0x41dee1855293e4450cd67459047f372d4d818143#readProxyContract), hasRole(EXECUTOR_ROLE, 0x960f1e31…) is true and getRoleAdmin(EXECUTOR_ROLE) is the default admin role.

## Reviewer notes

### Mechanism

Implementation 0x3954a5bf (unverified; read from bytecode, decompiler as lead). Function 0xe6aef139 (entry 0x0410) requires the caller to be the address in slot 3, checks a deadline, builds an EIP-712 digest (domain FlowdeskResolver, version 1), refuses a digest already marked in mapping slot 5, recovers the signer with OpenZeppelin ECDSA (precompile call with all gas at 0x4fed), then at 0x0582 reads mapping[recovered] at slot 0x52fce5e8..., which is keccak(EXECUTOR_ROLE . AccessControl namespaced slot 0x02dd7bc7...), and reverts at 0x06a5 when it is false; then it marks the digest used and pulls tokens with transferFrom. Function 0x44105967 (entry 0x287e) builds a digest that includes the caller, recovers at 0x29dd and checks the same role mapping at 0x29ea. EXECUTOR_ROLE() (0x07bd0265) returns keccak('EXECUTOR_ROLE'). grantRole and revokeRole (OpenZeppelin AccessControl) let the holder of the role's admin, DEFAULT_ADMIN_ROLE, replace executors; upgradeToAndCall needs UPGRADER_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an executor with code: the implementation contains neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: the address in use: this proxy is initialized and holds its own roles (hasRole true for 0x960f1e31); its implementation 0x3954a5bf is a separate, removed row.
- Ruled out: a pause: paused() is false at the block.
- Ruled out: a fixed gas amount: the recovery passes all remaining gas (GAS before STATICCALL at 0x4fef).

### Questions

- Who holds DEFAULT_ADMIN_ROLE (and UPGRADER_ROLE) on the proxy at block 26438999, and is that holder live? This needs the RoleGranted/RoleRevoked logs of 0x41dee185; hasRole(0x00, 0x960f1e31…) is false.
- Are other accounts besides 0x960f1e31… holding EXECUTOR_ROLE? Only the role-grant logs can list them.
- Whose money is at stake: the resolver holds about $51 in tokens; is it Flowdesk's own inventory?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
