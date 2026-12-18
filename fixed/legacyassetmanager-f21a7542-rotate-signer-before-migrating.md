---
id: legacyassetmanager-f21a7542-rotate-signer-before-migrating
format: 2
title: Legacy asset manager signers must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signing key's account takes real code, and the admin can replace signing
  keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35'
  name: LegacyAssetManager
  code: verified
  code_url: https://etherscan.io/address/0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signing roles to new keys and revoke the old ones before any signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35'
  file: contracts/LegacyAssetManager.sol
  line: 1313
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with ecrecover
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35'
  file: contracts/LegacyAssetManager.sol
  line: 2956
  has: return ECDSA.recover(ethSignedMessageHash, signature);
  says: each signature is recovered with ECDSA from the EIP-191 hash
  for:
  - evidence-1
  - justification
  - what
- id: authz
  source: '0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35'
  file: contracts/LegacyAssetManager.sol
  lines:
  - 2909
  - 2912
  has: hasRole(ASSET_AUTHORIZER, signer)
  says: a user joins only with a signature of an ASSET_AUTHORIZER holder
  for:
  - evidence-1
  - what
- id: admins
  source: '0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35'
  file: contracts/LegacyAssetManager.sol
  lines:
  - 2931
  - 2934
  has: hasRole(LEGACY_ADMIN, signer)
  says: each claim signature must come from a LEGACY_ADMIN holder
  for:
  - evidence-1
  - what
- id: minsig-src
  source: '0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35'
  file: contracts/LegacyAssetManager.sol
  lines:
  - 2924
  - 2926
  has: signatures.length >= minAdminSignature
  says: a claim needs at least minAdminSignature signatures
  for:
  - what
- id: minsig
  call: '0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35'
  fn: minAdminSignature()(uint16)
  is: 3
  says: three signatures are required at the block
  for:
  - evidence-3
  - what
- id: dup-loop
  source: '0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35'
  file: contracts/LegacyAssetManager.sol
  lines:
  - 2937
  - 2942
  has: for (uint j = signers.length - 1; j != 0; j--) {
  says: the duplicate check runs over the whole array, including unfilled slots
  for:
  - evidence-3
  - what
- id: dup-call
  call: '0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xcfcfaa3800000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000e5f4c8f74300000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000410a76fa9d4617b64181aebae9709b5bd1fb0a74220cbe5c735f8ebd2f68f359443b18436a2f33b882a3d04566533d2ae44ca51dac2fdaa95f54590e49950fa9831b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010200000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35':
      stateDiff:
        '0xb05a7a8e5b24b761b198c1b8c22f35555b93d1676dbb333591cb309f038d3c08': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'LegacyAssetManager: Duplicate signature not allowed'
  says: with a test key given LEGACY_ADMIN, a claimERC20Asset whose first of three signatures is valid reverts at
    the duplicate check
  for:
  - evidence-3
  - what
- id: setmin
  source: '0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35'
  file: contracts/LegacyAssetManager.sol
  lines:
  - 2891
  - 2896
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: only a DEFAULT_ADMIN_ROLE holder changes the minimum
  for:
  - evidence-3
  - what
- id: grant
  source: '0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35'
  file: contracts/LegacyAssetManager.sol
  lines:
  - 465
  - 472
  has: onlyRole(getRoleAdmin(role))
  says: grantRole lets a role's admin give the role to a new key
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35'
  file: contracts/LegacyAssetManager.sol
  lines:
  - 483
  - 490
  has: onlyRole(getRoleAdmin(role))
  says: revokeRole lets a role's admin take the role from an old key
  for:
  - action
  - evidence-2
  - justification
- id: role-admin-la
  call: '0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x08e2c5fd9a00568555301fd5294031086c24c78e8fac0d6ff8da40340fb888b9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers LEGACY_ADMIN
  for:
  - action
  - evidence-2
- id: role-admin-au
  call: '0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x38f1c908cc2b449146cee35568143a76f230a4eeea7ecc0e023477869be542eb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers ASSET_AUTHORIZER
  for:
  - action
  - evidence-2
- id: admin-holds
  call: '0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x6b8a19bc0a13e867c58dc50c7a8ef3e8512ff7e4'
  is: true
  says: the deployer holds DEFAULT_ADMIN_ROLE at the block
  for:
  - evidence-2
  - justification
- id: deployer-code
  code: '0x6b8a19bc0a13e867c58dc50c7a8ef3e8512ff7e4'
  is: empty
  says: the deployer's account has no code
  for:
  - evidence-2
- id: deploy-log
  logs: '0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 15974085
  to: 15974085
  has: 6b8a19bc0a13e867c58dc50c7a8ef3e8512ff7e4
  says: the creation transaction granted the roles to this deployer
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f21a7542, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LegacyAssetManager: users join with one authorizer''s ECDSA signature and beneficiaries claim
    with admin signatures, with no ERC-1271 path; the default admin, the deployer, an account without code, can
    swap both signing roles with grantRole and revokeRole. PQ-17 migration notice, re-rated from LOW to INFORMATIONAL.
    The card also states that claims already fail today: the duplicate-signature check compares unfilled slots,
    so any claim with 3 or more signatures reverts while the minimum is 3, until the admin lowers it. The refuter
    agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are ECDSA-recovered and role-checked (lines 2909-2934); the deployer EOA holds DEFAULT_ADMIN_ROLE over both roles; the duplicate loop (2937-2942) and dup-call show claims revert at min 3"
  claims: "1ef9ab497941cdba36cba54e4073819b4d37303397b75e88fa0d56434887adb3"
related: []
---

## What happens

Users join with one authorizer's ECDSA signature; beneficiaries claim with three admin signatures. Claims revert at this block: the duplicate check rejects three signatures until the admin lowers the minimum. A key whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [The verified source](https://etherscan.io/address/0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35#code) recovers each signature with ECDSA and requires the signer to hold the authorizer or the admin signing role.
- The [deployer](https://etherscan.io/address/0x6b8a19bc0a13e867c58dc50c7a8ef3e8512ff7e4), an account without code, holds the admin role that grants and revokes both signing roles.
- A [claim](https://etherscan.io/address/0xf21a7542c9a88407ca1dcc6915c9f0b1cc8bdf35#code) with three signatures reverts with "Duplicate signature not allowed"; the minimum is 3, and only the admin can change it.

## Reviewer notes

### Mechanism

createUserVault calls _authorizeUser: a user not yet listed needs one signature over (user, nonce), recovered by _verifySignature (ECDSA.recover of the EIP-191 hash, lines 2948-2957), whose signer must hold ASSET_AUTHORIZER (line 2911). claimERC1155Asset, claimERC721Asset and claimERC20Asset call _verifySigners (lines 2919-2946): at least minAdminSignature signatures, each recovered the same way and required to hold LEGACY_ADMIN (line 2933). The duplicate loop (lines 2937-2942) compares every adjacent pair of the whole array after each signature, including slots not yet filled, so with three or more signatures the first iteration sees two zero entries and reverts. minAdminSignature is 3 at the block, so every claim reverts until a DEFAULT_ADMIN_ROLE holder calls setMinAdminSignature with 1 or 2. Both signing roles have DEFAULT_ADMIN_ROLE as their admin, so its holder replaces keys with grantRole and revokeRole by direct calls, which EIP-8151 does not affect. The claimed tokens move from the owner's wallet through its vault's allowance; this contract does not hold them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: _verifySignature and _authorizeUser have none (lines 2898-2957).
- Ruled out: a fixed gas amount: recovery uses Solidity's ecrecover (line 1313), which forwards the gas it needs.
- Ruled out: a direct path without signatures: claims need _verifySigners and joining needs _authorizeUser; switchBackupWallet is a direct call by the owner's backup wallet and checks no signature.
- Ruled out: a closed path: the contract is not paused, and the deployer still holds DEFAULT_ADMIN_ROLE, so it can lower the minimum and reopen claims.
- Ruled out: the duplicate-check revert is a liveness fault of the code today, not an EIP-8151 effect and not one that lets anyone take funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
