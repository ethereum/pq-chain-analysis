---
id: vip3sbtv2-abe292b2-rotate-signer-before-migrating
format: 2
title: VIP3 card admin key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an admin key's account takes real code; the super admin can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabe292b291a18699b09608de86888d77ad6baf23'
  name: Vip3SBTV2
  code: verified
  code_url: https://etherscan.io/address/0xa1263e9c51590e933e49d1d268a5f7213421affa#code
  proxy_of: '0xa1263e9c51590e933e49d1d268a5f7213421affa'
  copies: 1
  upgradeable: 'yes'
  admin: '0x51f4a133a3a3d27701e20c30299cf1e5f390e73e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the admin role to a new key and revoke the old one before an admin key's account takes real code.
evidence_level: source
checks:
- id: ecdsa-mint
  source: '0xa1263e9c51590e933e49d1d268a5f7213421affa'
  file: contracts/Vip3SBTV2.sol
  line: 305
  has: return hasRole(ROLE_ADMIN, messageHash.recover(signature));
  says: a mint voucher counts only if its ECDSA signer holds the admin role
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-burn
  source: '0xa1263e9c51590e933e49d1d268a5f7213421affa'
  file: contracts/Vip3SBTV2.sol
  line: 320
  has: return hasRole(ROLE_ADMIN, messageHash.recover(signature));
  says: a burn voucher counts only if its ECDSA signer holds the admin role
  for:
  - evidence-1
  - what
- id: ecdsa-level
  source: '0xa1263e9c51590e933e49d1d268a5f7213421affa'
  file: contracts/Vip3SBTV2.sol
  line: 337
  has: return hasRole(ROLE_ADMIN, messageHash.recover(signature));
  says: a level-update voucher counts only if its ECDSA signer holds the admin role
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xa1263e9c51590e933e49d1d268a5f7213421affa'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: role-admin-code
  source: '0xa1263e9c51590e933e49d1d268a5f7213421affa'
  file: contracts/InitBaseConfig.sol
  line: 26
  has: _setRoleAdmin(ROLE_ADMIN, ROLE_SUPER_ADMIN);
  says: the super admin role manages the admin role
  for:
  - justification
- id: grant-code
  source: '0xa1263e9c51590e933e49d1d268a5f7213421affa'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 150
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a role's admin can grant it
  for:
  - action
  - evidence-2
  - justification
- id: revoke-code
  source: '0xa1263e9c51590e933e49d1d268a5f7213421affa'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 165
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a role's admin can revoke it
  for:
  - action
  - evidence-2
- id: role-admin
  call: '0xabe292b291a18699b09608de86888d77ad6baf23'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  is: '0x7613a25ecc738585a232ad50a301178f12b3ba8887d13e138b523c4269c47689'
  says: the admin role is managed by the super admin role at the block
  for:
  - action
  - evidence-2
- id: has-admin
  call: '0xabe292b291a18699b09608de86888d77ad6baf23'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xff19a52d31fc2055415080cbf82099dffb48b21c'
  is: true
  says: 0xff19... holds the admin role
  for:
  - evidence-2
- id: has-super
  call: '0xabe292b291a18699b09608de86888d77ad6baf23'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7613a25ecc738585a232ad50a301178f12b3ba8887d13e138b523c4269c47689'
  - '0xff19a52d31fc2055415080cbf82099dffb48b21c'
  is: true
  says: 0xff19... holds the super admin role
  for:
  - action
  - evidence-2
- id: super-code
  code: '0xff19a52d31fc2055415080cbf82099dffb48b21c'
  is: empty
  says: the super admin is an account without code
  for:
  - action
- id: grant-live
  call: '0xabe292b291a18699b09608de86888d77ad6baf23'
  data: '0x2f2ff15da49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xff19a52d31fc2055415080cbf82099dffb48b21c'
  is: 0x
  says: the super admin can grant the admin role to a new key at the block
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0xabe292b291a18699b09608de86888d77ad6baf23'
  fn: totalSupply()(uint256)
  is: '13446'
  says: 13,446 cards exist at the block
  for:
  - what
- id: not-paused
  call: '0xabe292b291a18699b09608de86888d77ad6baf23'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: proxy-admin-owner
  call: '0x51f4a133a3a3d27701e20c30299cf1e5f390e73e'
  fn: owner()(address)
  is: '0xff19a52d31fc2055415080cbf82099dffb48b21c'
  says: the same account owns the proxy admin
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r76-abe292b2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; VIP3 Membership Card proxy mints, burns and updates levels only
    on ECDSA vouchers from an admin-role holder (0xff19); the super admin can grant the role to a new key. Live,
    not paused, 13,446 cards. Added by reader-76 step 5. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint/burn/updateLevel need admin-role ECDSA vouchers; super admin grants role; state stated: not paused, 13,446 cards"
  claims: "51ee7dc56422e245a99e3200066193127eda304755469488fdd95a5f73335ed2"
related: []
---

## What happens

This VIP3 Membership Card contract mints, burns and re-levels its 13,446 cards on vouchers signed with ECDSA by a holder of its admin role. If that key's account takes real code, its vouchers stop counting; an EIP-7702 delegation keeps working. The contract is not paused.

## Evidence

- [verifyMint](https://etherscan.io/address/0xa1263e9c51590e933e49d1d268a5f7213421affa#code) accepts a voucher only if its ECDSA signer holds the admin role; burn and level updates check the same.
- The [super admin](https://etherscan.io/address/0xff19a52d31fc2055415080cbf82099dffb48b21c) holds the admin role and can grant it to a new key and revoke the old one.

## Reviewer notes

### Mechanism

The proxy runs Vip3SBTV2. mint (lines 173-185) calls verifyMint, burn (218-239) calls verifyBurn, and updateLevel (351-360) calls verifyUpdateLevel; each hashes the request with a deadline and returns hasRole(ROLE_ADMIN, messageHash.recover(signature)) (lines 305, 320, 337). OpenZeppelin ECDSA.recover calls ecrecover (ECDSA.sol line 152) and has no ERC-1271 branch. ROLE_ADMIN's admin role is ROLE_SUPER_ADMIN (InitBaseConfig line 26, and getRoleAdmin at the block), so a super admin can grantRole and revokeRole (AccessControlUpgradeable lines 150, 165) by a direct call, which EIP-8151 does not touch. At the block 0xff19a52d31fc2055415080cbf82099dffb48b21c, an account without code that also owns the proxy admin, holds both roles, and an eth_call of grantRole from it succeeds. The admin can still mint (attest) and revoke cards by direct call; user burns and level updates have no path without a voucher.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the verify functions call ECDSA.recover and hasRole only (lines 305, 320, 337).
- Ruled out: A fixed gas amount: Solidity's ecrecover builtin forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: Other holders of the admin role cannot be listed without RoleGranted logs; the action covers any admin key.
- Ruled out: Unused implementation: this address is the proxy users call (13,446 cards, not paused); the implementation 0xa1263e9c... is not a separate row here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
