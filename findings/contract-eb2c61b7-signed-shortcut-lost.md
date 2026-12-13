---
id: contract-eb2c61b7-signed-shortcut-lost
format: 2
title: NAC token permits stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'A notice: only holders who move their accounts to real code lose permit, and a direct approve still
  works.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb2c61b7199214b868e776a6ff062e57ef095be5'
  code: bytecode
  code_url: https://etherscan.io/address/0xeb2c61b7199214b868e776a6ff062e57ef095be5#code
  proxy_of: '0x94fa997a5af710b7d896eb2a0582051ac9a513f7'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to approve directly; their permit signatures stop counting.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x94fa997a5af710b7d896eb2a0582051ac9a513f7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has an EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x94fa997a5af710b7d896eb2a0582051ac9a513f7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-role
  call: '0xeb2c61b7199214b868e776a6ff062e57ef095be5'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c75e578ab773016233ef5372ae21d9b6313f67c44b6ddfa2fb5dd56e938354cfc7cc9c43f2e4d1bfff4d660ba03453a80f533d4042a8279c7fb103e63e8852640'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: is missing role 0x1f7567658bb675808e4b73e36cd60c35dd94a02463a08babd1a30cd1c9a676bf
  says: permit from a caller without PERMITTER_ROLE reverts on the role check, even with a valid signature
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xeb2c61b7199214b868e776a6ff062e57ef095be5'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c75e578ab773016233ef5372ae21d9b6313f67c44b6ddfa2fb5dd56e938354cfc7cc9c43f2e4d1bfff4d660ba03453a80f533d4042a8279c7fb103e63e8852640'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0xeb2c61b7199214b868e776a6ff062e57ef095be5':
      stateDiff:
        '0x780b0de21bf365d7394062e33beba2656e35149c9ab1f26db9006f49f6e8eced': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with PERMITTER_ROLE given to the caller, a permit signed with ECDSA by a test key succeeds
  for:
  - action
  - justification
  - what
- id: permit-bad
  call: '0xeb2c61b7199214b868e776a6ff062e57ef095be5'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c75e578ab773016233ef5372ae21d9b6313f67c44b6ddfa2fb5dd56e938354cfc7cc9c43f2e4d1bfff4d660ba03453a80f533d4042a8279c7fb103e63e8852640'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0xeb2c61b7199214b868e776a6ff062e57ef095be5':
      stateDiff:
        '0x780b0de21bf365d7394062e33beba2656e35149c9ab1f26db9006f49f6e8eced': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature for another value is refused: the recovered signer must be the owner'
  for:
  - what
- id: approve
  call: '0xeb2c61b7199214b868e776a6ff062e57ef095be5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - 1
  from: '0x00000000000000000000000000000000000000aa'
  is: true
  says: any holder can approve directly without a signature
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xeb2c61b7199214b868e776a6ff062e57ef095be5'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: role-admin
  call: '0xeb2c61b7199214b868e776a6ff062e57ef095be5'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x1f7567658bb675808e4b73e36cd60c35dd94a02463a08babd1a30cd1c9a676bf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers PERMITTER_ROLE
  for:
  - what
- id: admin-role
  call: '0xeb2c61b7199214b868e776a6ff062e57ef095be5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc8080bec9e86a4c3c648a337e25922134fd4e053'
  is: true
  says: the Safe holds the default admin role
  for:
  - evidence-2
  - what
- id: upgrader-role
  call: '0xeb2c61b7199214b868e776a6ff062e57ef095be5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0xc8080bec9e86a4c3c648a337e25922134fd4e053'
  is: true
  says: the Safe holds UPGRADER_ROLE
  for:
  - evidence-2
- id: upgrade-sel
  selector: '0x94fa997a5af710b7d896eb2a0582051ac9a513f7'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation has a UUPS upgrade function
  for:
  - notes
- id: threshold
  call: '0xc8080bec9e86a4c3c648a337e25922134fd4e053'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 signatures
  for:
  - evidence-2
- id: no-grant
  logs: '0xeb2c61b7199214b868e776a6ff062e57ef095be5'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x1f7567658bb675808e4b73e36cd60c35dd94a02463a08babd1a30cd1c9a676bf'
  from: 20469058
  to: 26438999
  count: 0
  says: 'no RoleGranted event for PERMITTER_ROLE from the proxy''s deployment to the block: nobody was ever given
    the role'
  for:
  - what
- id: predeploy
  code: '0xeb2c61b7199214b868e776a6ff062e57ef095be5'
  is: empty
  at: 20469057
  says: the proxy has no code the block before 20,469,058, so the scan starts at its deployment
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-68, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NOT A HOTEL COIN (NAC) proxy: permit checks only an ECDSA signature from the holder, with no ERC-1271
    path, and approve still works directly. Candidate INFORMATIONAL PQ-19 from bytecode. The refuter''s objection
    (live vs dormant not said) and the verifier''s rejection are resolved: a topic-filtered RoleGranted scan from
    deployment (block 20,469,058) to the block, in 10,000-block windows, finds no PERMITTER_ROLE grant, so permit
    is dormant until the admin Safe grants the role. The card now carries that logs check and a pre-deployment code
    check, and the open question is removed.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit has no 1271 selector, recovers by ECDSA even with code at the owner (override call), approve works directly; dormant state stated: no PERMITTER_ROLE grant, Safe administers it"
  claims: "00c3e794f71e7e902f9ca8aca3a955b8e2d9f3fe1c74cff2949f7328aa6927c2"
related: []
---

## What happens

NAC's permit approves spending on a holder's ECDSA signature; only a caller with the permitter role may submit it. A holder whose account takes real code loses permit; a direct approve still works. Not paused, but nobody holds the permitter role: permit is dormant until the admin Safe grants it.

## Evidence

- [The implementation](https://etherscan.io/address/0x94fa997a5af710b7d896eb2a0582051ac9a513f7#code) has permit and no ERC-1271 check; permit from a caller without the permitter role reverts.
- [A 2-of-3 Safe](https://etherscan.io/address/0xc8080bec9e86a4c3c648a337e25922134fd4e053) holds the admin and upgrader roles of [NAC](https://etherscan.io/address/0xeb2c61b7199214b868e776a6ff062e57ef095be5).

## Reviewer notes

### Mechanism

NAC is an ERC1967 proxy whose implementation (unverified) is an OpenZeppelin-style upgradeable ERC20 with AccessControl, Pausable, a blocklist, ERC20Permit and UUPS. permit first requires msg.sender to hold PERMITTER_ROLE (a call from an account without it reverts with the AccessControl message), then checks the deadline and nonce, builds the EIP-712 digest and recovers the signer with OpenZeppelin ECDSA; a mismatch reverts with ERC20Permit: invalid signature. With the role set by a storage override (_roles at slot 201), a permit signed by a test key succeeds, also with code placed at the owner, and the same signature on another value fails. The code has no isValidSignature selector, so an owner with real code has no other signed path. approve, increaseAllowance and transfer take no signature. PERMITTER_ROLE's admin role is DEFAULT_ADMIN_ROLE, held by the 2-of-3 Safe 1.4.1 that also holds UPGRADER_ROLE and can upgrade through upgradeToAndCall. No RoleGranted event for PERMITTER_ROLE exists from deployment (block 20,469,058) to the block, read in 10,000-block windows, so nobody holds it and permit is dormant until the Safe grants the role.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: no isValidSignature selector in the implementation, and a permit with code at the owner still recovers by ECDSA (override call)
- Ruled out: unused implementation: this is the proxy in use; plain approve from any account succeeds and paused() is false
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA (its revert strings are in the code), which forwards all gas; not replayed
- Ruled out: path closed for good: the admin Safe can grant PERMITTER_ROLE (getRoleAdmin returns the default admin role, which the Safe holds)

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
