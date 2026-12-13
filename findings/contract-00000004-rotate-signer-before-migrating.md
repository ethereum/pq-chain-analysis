---
id: contract-00000004-rotate-signer-before-migrating
format: 2
title: Signed requests stop if a signer account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer moves to real code; its signed requests then fail until a new key gets the role.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000000462b338b0e77df8165cad57128abaed14'
  code: bytecode
  code_url: https://etherscan.io/address/0x0000000462b338b0e77df8165cad57128abaed14#code
  copies: 2
  family: c72696ffa45ced12a5a44ff1c79f1ab5
  upgradeable: 'no'
value:
  usd: 9
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key and revoke the old one, from admin 0xcb25adc0, before a signer account
  moves to real code.
evidence_level: bytecode
checks:
- id: role-check
  bytecode: '0x0000000462b338b0e77df8165cad57128abaed14'
  has: 7f511473bfc0317b2ecebc3e7070288e5dde2957151ef598d1c2d01ac136128f32602052604090205490915060ff166107f15760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e6174757265
  says: the recovered address must be a member of the stored role, else the call reverts with "Invalid signature"
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0x0000000462b338b0e77df8165cad57128abaed14'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a staticcall to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: eth-msg
  bytecode: '0x0000000462b338b0e77df8165cad57128abaed14'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the request hash is signed with the Ethereum signed-message prefix
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x0000000462b338b0e77df8165cad57128abaed14'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - justification
  - what
- id: grant
  selector: '0x0000000462b338b0e77df8165cad57128abaed14'
  fn: grantRole(bytes32,address)
  says: the code has grantRole, which gives a role to a new key
  for:
  - action
  - justification
- id: role-admin
  call: '0x0000000462b338b0e77df8165cad57128abaed14'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xaf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by the default admin role
  for:
  - action
  - justification
- id: deployer-not-admin
  call: '0x0000000462b338b0e77df8165cad57128abaed14'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xedd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  is: false
  says: the account granted the default admin role at deployment no longer holds it
  for:
  - justification
- id: signer-a
  call: '0x0000000462b338b0e77df8165cad57128abaed14'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xaf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c'
  - '0x5475bb39cdc08b1cdf1b5ec150a8708b9c10ee2e'
  is: true
  says: the account recovered in the known signed requests holds the signer role
  for:
  - what
- id: signer-a-code
  code: '0x5475bb39cdc08b1cdf1b5ec150a8708b9c10ee2e'
  is: empty
  says: that signer has no code
  for:
  - what
- id: signer-a-nonce
  nonce: '0x5475bb39cdc08b1cdf1b5ec150a8708b9c10ee2e'
  is: 765
  says: that signer is an EOA that has sent 765 transactions
  for:
  - what
- id: signer-b
  call: '0x0000000462b338b0e77df8165cad57128abaed14'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xaf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c'
  - '0xedd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  is: true
  says: the deployer account also holds the signer role
  for:
  - what
- id: signer-b-code
  code: '0xedd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  is: empty
  says: the deployer account has no code
  for:
  - what
- id: user-tx
  tx: '0x81118f95c41ca3161a1a51c9e59f338ba7acaf8b8f7607996f969a89fc6a3088'
  to: '0x0000000462b338b0e77df8165cad57128abaed14'
  ok: true
  says: a user's call to the signed entry point 0x29b6c563 succeeded
  for:
  - evidence-2
- id: admin
  call: '0x0000000462b338b0e77df8165cad57128abaed14'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xcb25adc0a0e9c604816b4a402ddc75ad6d2fed23'
  is: true
  says: 0xcb25adc0 holds the default admin role, which administers the signer role
  for:
  - action
- id: admin-code
  code: '0xcb25adc0a0e9c604816b4a402ddc75ad6d2fed23'
  is: empty
  says: the admin account 0xcb25adc0 has no code
  for:
  - action
- id: revoke
  selector: '0x0000000462b338b0e77df8165cad57128abaed14'
  fn: revokeRole(bytes32,address)
  says: the code has revokeRole, which takes a role from a key
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000004, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the signer role can run the same request actions directly through 0xf8810cc5 (onlyRole
    on msg.sender, same executor), so this is PQ-19, a signed shortcut, not PQ-17; justification: signed requests
    fail for a migrated signer, but that signer can still carry them out itself through its direct function; the
    card should say so; action: it is empty but can be established; it should say: Have the admin grant the signer
    role to a new key and revoke the old one before a signer account takes cod (the card was edited after this answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract: users'' signed requests run only if the ECDSA-recovered signer holds a stored
    AccessControl role, with no ERC-1271 path; the admin 0xcb25adc0 (DEFAULT_ADMIN_ROLE, no code) can grant the
    role to a new key and revoke the old. INFORMATIONAL PQ-17 notice, not LOW. Refuter asked for PQ-19 because role
    holders can run requests directly: overruled, a path only the operator can use does not replace a signed path
    users take with its signature (tools/verify_card.md). The admin found by the refuter is now the action, with
    checks; the dormancy point was overruled.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The one ecrecover (0x25e7) feeds a lookup in the role-0xaf29 members mapping, else Invalid signature; role admin is DEFAULT_ADMIN_ROLE held by 0xcb25adc0 (no code); both known signers have no code"
  claims: "7dd154d4cf883188f2aceb50b98553ecb8be173661b2fa60a5a1993358ee229b"
related: []
---

## What happens

This contract carries out a user's signed request only when the signer holds a role it stores. The two accounts known to hold that role have no real code. If a signer moves its account to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x0000000462b338b0e77df8165cad57128abaed14#code) recovers the signer with ECDSA and reverts with "Invalid signature" unless that address holds the role.
- A user's signed request was carried out in [this transaction](https://etherscan.io/tx/0x81118f95c41ca3161a1a51c9e59f338ba7acaf8b8f7607996f969a89fc6a3088).

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. The four signed entry points (selectors 0x29b6c563, 0x3f1a3ac1, 0xd6d9d927, 0xe0aa5699) check a deadline and an unused request id, hash the request with the Ethereum signed-message prefix, and call ECDSA recover (65-byte signature, s and v checks, staticcall to address 1 with all gas, revert on the zero address). The recovered address is looked up in the AccessControl members mapping of role 0xaf290d86...a02c (slot base 0x511473bf...8f32 = keccak(role, 0)); if it is not a member the call reverts with "Invalid signature". The role's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0), so grantRole and revokeRole by a holder of role 0 replace a signer key; a holder can also renounce its own role. The deployment transaction granted role 0 and the signer role to 0xedd5b79d...c61b; at the block it holds the signer role but no longer role 0, which 0xcb25adc0a0e9c604816b4a402ddc75ad6d2fed23 (no code) holds. The account recovered in all 74 known recoveries, 0x5475bb39...ee2e, holds the signer role and is an EOA with 765 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with real code: the bytes of the ERC-1271 selector 0x1626ba7e are absent from the code, and the only staticcall is the one to the recovery precompile.
- Ruled out: a fixed gas amount for the recovery: the staticcall to address 1 forwards all remaining gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: the other copy of this code is not this card's subject; it was not read.
- Ruled out: a direct path: selector 0xf8810cc5 lets a holder of the signer role run requests itself without a signature, but only that party can use it; it does not replace the signed path users take with the role holder's signature, so the users' service still stops.

### Questions

- Are there signer-role holders other than 0x5475bb39cdc08b1cdf1b5ec150a8708b9c10ee2e and 0xedd5b79d4d27b12f1a0520f30d7cf196e82dc61b? The role is not enumerable; the same logs answer it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
