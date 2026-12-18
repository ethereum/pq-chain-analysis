---
id: contract-40138d54-rotate-signer-before-migrating
format: 2
title: Vault's signer key must be rotated before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the role admins can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40138d542f23503429ea7ab9630545d628912446'
  code: bytecode
  code_url: https://etherscan.io/address/0x40138d542f23503429ea7ab9630545d628912446#code
  proxy_of: '0x58f818af0afec87fa57c654c24b2453f0d82f5fd'
  copies: 2
  family: 5cadd60f3c3d1a1347e869f30b71ed23
  upgradeable: 'yes'
  admin: '0x891222addfaf54ab043152e651d7908433941374'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: erc1271
  selector: '0x58f818af0afec87fa57c654c24b2453f0d82f5fd'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation's code dispatches isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x58f818af0afec87fa57c654c24b2453f0d82f5fd'
  has: 65637265636f7665722072657475726e656420302e
  says: the implementation's code holds the revert text 'ecrecover returned 0.'
  for:
  - evidence-1
  - justification
  - what
- id: rolekey
  bytecode: '0x58f818af0afec87fa57c654c24b2453f0d82f5fd'
  has: 7f3527c99f235acd0d3d460126b4be42a7767e1c736a80fd3fa402167e1569f8c7
  says: the implementation's code pushes the storage key keccak(CYAN_SIGNER_ROLE, 101), the signer role's member
    mapping
  for:
  - action
  - evidence-1
  - justification
  - what
- id: role
  call: '0x40138d542f23503429ea7ab9630545d628912446'
  fn: CYAN_SIGNER_ROLE()(bytes32)
  is: '0x287720b7459d0bdcf4784d8f2a9283bbd86ebb5a3cb0cca44165cfb8e065cde7'
  says: the vault's signer role id
  for:
  - what
- id: forbidden
  call: '0x40138d542f23503429ea7ab9630545d628912446'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x451354bca65de42a5b9670d532391f4002c3aa2525612560a51878df5c891e800fac4a573a4ce8f24be765041275632315aab074062e315778f30058baa960201b'
  reverts_with: Forbidden
  says: a valid signature by a key without the role reverts with Forbidden
  for:
  - justification
  - what
- id: signer
  call: '0x40138d542f23503429ea7ab9630545d628912446'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x287720b7459d0bdcf4784d8f2a9283bbd86ebb5a3cb0cca44165cfb8e065cde7'
  - '0x49945151409185d2df87c4af797a4f909d224b07'
  is: true
  says: 0x49945151409185d2df87c4af797a4f909d224b07 holds the signer role
  for:
  - action
  - what
- id: signer-eoa
  code: '0x49945151409185d2df87c4af797a4f909d224b07'
  is: empty
  says: the signer's account has no code
  for:
  - action
  - what
- id: old-signer
  call: '0x40138d542f23503429ea7ab9630545d628912446'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x287720b7459d0bdcf4784d8f2a9283bbd86ebb5a3cb0cca44165cfb8e065cde7'
  - '0xe78540654a1d576252f9011642b56c9ea48d5edb'
  is: false
  says: the previous signer 0xe78540654a1d576252f9011642b56c9ea48d5edb no longer holds the role
  for:
  - notes
- id: admin-role
  call: '0x40138d542f23503429ea7ab9630545d628912446'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x287720b7459d0bdcf4784d8f2a9283bbd86ebb5a3cb0cca44165cfb8e065cde7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role's admin role is DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: safe-admin
  call: '0x40138d542f23503429ea7ab9630545d628912446'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x59d0cf44afc131db06420b1cf1583286ae7631f9'
  is: true
  says: 0x59d0cf44afc131db06420b1cf1583286ae7631f9 holds DEFAULT_ADMIN_ROLE
  for:
  - action
- id: eoa-admin
  call: '0x40138d542f23503429ea7ab9630545d628912446'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xdf57686394c637e38c05e595df31c58d25d8e50c'
  is: true
  says: 0xdf57686394c637e38c05e595df31c58d25d8e50c holds DEFAULT_ADMIN_ROLE
  for:
  - action
- id: safe-threshold
  call: '0x59d0cf44afc131db06420b1cf1583286ae7631f9'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin Safe needs 2 owner signatures
  for:
  - notes
- id: grant-safe
  call: '0x40138d542f23503429ea7ab9630545d628912446'
  fn: grantRole(bytes32,address)()
  args:
  - '0x287720b7459d0bdcf4784d8f2a9283bbd86ebb5a3cb0cca44165cfb8e065cde7'
  - '0x0000000000000000000000000000000000000001'
  from: '0x59d0cf44afc131db06420b1cf1583286ae7631f9'
  is: []
  says: grantRole of the signer role called by the admin Safe does not revert at the block
  for:
  - action
  - justification
- id: grant-eoa
  call: '0x40138d542f23503429ea7ab9630545d628912446'
  fn: grantRole(bytes32,address)()
  args:
  - '0x287720b7459d0bdcf4784d8f2a9283bbd86ebb5a3cb0cca44165cfb8e065cde7'
  - '0x0000000000000000000000000000000000000001'
  from: '0xdf57686394c637e38c05e595df31c58d25d8e50c'
  is: []
  says: grantRole of the signer role called by the admin EOA does not revert at the block
  for:
  - action
  - justification
- id: revoke-safe
  call: '0x40138d542f23503429ea7ab9630545d628912446'
  fn: revokeRole(bytes32,address)()
  args:
  - '0x287720b7459d0bdcf4784d8f2a9283bbd86ebb5a3cb0cca44165cfb8e065cde7'
  - '0x49945151409185d2df87c4af797a4f909d224b07'
  from: '0x59d0cf44afc131db06420b1cf1583286ae7631f9'
  is: []
  says: revokeRole of the current signer called by the admin Safe does not revert at the block
  for:
  - action
- id: paused
  call: '0x40138d542f23503429ea7ab9630545d628912446'
  fn: paused()(bool)
  is: true
  says: the vault is paused
  for:
  - what
- id: granted
  logs: '0x40138d542f23503429ea7ab9630545d628912446'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x287720b7459d0bdcf4784d8f2a9283bbd86ebb5a3cb0cca44165cfb8e065cde7'
  - '0x00000000000000000000000049945151409185d2df87c4af797a4f909d224b07'
  - '0x00000000000000000000000059d0cf44afc131db06420b1cf1583286ae7631f9'
  from: 19162285
  to: 19162285
  count: 1
  says: 'RoleGranted in block 19,162,285: signer role to 0x49945151409185d2df87c4af797a4f909d224b07, sent by the
    admin Safe'
  for:
  - evidence-2
- id: revoked
  logs: '0x40138d542f23503429ea7ab9630545d628912446'
  topic: '0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b'
  topics:
  - '0x287720b7459d0bdcf4784d8f2a9283bbd86ebb5a3cb0cca44165cfb8e065cde7'
  - '0x000000000000000000000000e78540654a1d576252f9011642b56c9ea48d5edb'
  from: 19162285
  to: 19162285
  count: 1
  says: a RoleRevoked event in block 19,162,285 for the signer role, account 0xe78540654a1d576252f9011642b56c9ea48d5edb
  for:
  - evidence-2
- id: grant-tx
  tx: '0x46b305f2ef30dd068f5d0b3a7fde46313ca182db3d1806e2b4e65843f750cf51'
  ok: true
  says: the transaction that emitted the grant succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-40138d54, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: vault isValidSignature accepts one signer-role ECDSA
    key, which the admins can rotate. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "535caaa0349167b5b6f1b7faf009f7af6b7a14d348f4589b687ebaa7078e98a9"
related: []
---

## What happens

The vault answers ERC-1271 checks for itself: it accepts a signature whose ECDSA signer holds its signer role. One key holds that role. If its account takes real code, recovery fails; an EIP-7702 delegation keeps working. The vault is paused, but this check ignores the pause, so the path is open.

## Evidence

- [The vault's code](https://etherscan.io/address/0x58f818af0afec87fa57c654c24b2453f0d82f5fd#code) recovers the signer with ECDSA and requires the signer role.
- [The last rotation](https://etherscan.io/tx/0x46b305f2ef30dd068f5d0b3a7fde46313ca182db3d1806e2b4e65843f750cf51) granted the role to the current key and revoked the previous one.

## Reviewer notes

### Mechanism

isValidSignature(bytes32,bytes) at 0x06be in the implementation 0x58f818af0afec87fa57c654c24b2453f0d82f5fd requires a 65-byte signature, recovers it at 0x2765 through the ecrecover precompile with all remaining gas (reverting 'ecrecover returned 0.' on a zero result), then reads the AccessControl member mapping at keccak(role, 101) for CYAN_SIGNER_ROLE (0x287720b7...cde7) and reverts 'Forbidden' unless the recovered address holds it; otherwise it returns 0x1626ba7e. The signer role's admin is DEFAULT_ADMIN_ROLE, held by the EOA 0xdf57686394c637e38c05e595df31c58d25d8e50c and the Safe 1.3.0 0x59d0cf44afc131db06420b1cf1583286ae7631f9 (2 of 3 owners). grantRole and revokeRole carry no pause check: eth_call of grantRole from either admin succeeds at the block. The Safe rotated the role from 0xe78540654a1d576252f9011642b56c9ea48d5edb to 0x49945151409185d2df87c4af797a4f909d224b07 at block 19,162,285. Fewest keys on the signed path: one, any single holder of the role.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 call to a signer with code: the isValidSignature path makes no call other than the precompile (disassembly from 0x06be through 0x2765 to the role check).
- Ruled out: a fixed gas amount: the precompile call forwards GAS, all remaining gas.
- Ruled out: a closed path: the call with a random key's signature reverts with Forbidden, the role check, while the vault is paused, and 0x49945151409185d2df87c4af797a4f909d224b07 holds the role.
- Ruled out: the previous signer 0xe78540654a1d576252f9011642b56c9ea48d5edb no longer holds the role.
- Ruled out: other role holders: the RoleGranted logs read (blocks 18,074,354-18,076,353, 18,161,060-18,163,059, 19,161,286-19,163,285 and the windows of the later upgrades) show no other grant of the signer role; a full log scan was not run.

### Questions

- Which contracts ask this vault for an ERC-1271 signature, and do any of them hold a vault signature they check again later (which would make this a rated finding)?
- Does any other account hold the signer role? Only RoleGranted logs in the windows named under ruled out were read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
