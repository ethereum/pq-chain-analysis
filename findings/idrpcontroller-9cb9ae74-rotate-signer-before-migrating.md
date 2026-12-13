---
id: idrpcontroller-9cb9ae74-rotate-signer-before-migrating
format: 2
title: IDRP controller signers need replacing before they move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves to real code; the admin multisig can give its role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9cb9ae7480ee98a41373100d4304194043f02c9d'
  name: IDRPController
  code: verified
  code_url: https://etherscan.io/address/0x6e5ede4af985eed0d69375f75a931068ba91a377#code
  proxy_of: '0x6e5ede4af985eed0d69375f75a931068ba91a377'
  copies: 2
  family: 0ac33ab00cc555c0f6f0650869e08271
  upgradeable: 'yes'
  admin: '0xcd82e8d4f9cf5c5cb5b7e63a54f2ea10dc77f7f0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Grant each signer's role to a new key and revoke the old one before that signer's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6e5ede4af985eed0d69375f75a931068ba91a377'
  file: contracts/IDRPController.sol
  line: 645
  has: return ecrecover(hash, v, r, s);
  says: each signature is recovered with plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6e5ede4af985eed0d69375f75a931068ba91a377'
  file: contracts/IDRPController.sol
  line: 607
  has: if (!alreadyUsed && hasRole(role, recoveredSigner)) {
  says: a recovered address counts only if it holds the required role
  for:
  - evidence-1
  - justification
  - what
- id: missing
  source: '0x6e5ede4af985eed0d69375f75a931068ba91a377'
  file: contracts/IDRPController.sol
  lines:
  - 615
  - 618
  has: 'Missing signature for role: '
  says: the operation reverts when a required role has no matching signature
  for:
  - evidence-1
- id: verify
  source: '0x6e5ede4af985eed0d69375f75a931068ba91a377'
  file: contracts/IDRPController.sol
  lines:
  - 447
  - 451
  has: verifySignatures(operationHash, rule.requiredRoles, signatures);
  says: every operation goes through a signature check
  for:
  - what
- id: exec
  source: '0x6e5ede4af985eed0d69375f75a931068ba91a377'
  file: contracts/IDRPController.sol
  lines:
  - 457
  - 469
  has: IIDRP(idrpToken).mint(amount);
  says: after the check it mints, burns, freezes, unfreezes, pauses or unpauses the token
  for:
  - what
- id: token
  call: '0x9cb9ae7480ee98a41373100d4304194043f02c9d'
  fn: idrpToken()(address)
  is: '0x07429a7f8F80Db4Bf05D0753Aa6b0FD156fffA56'
  says: the token it controls
  for:
  - what
- id: grant
  source: '0x6e5ede4af985eed0d69375f75a931068ba91a377'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role's admin can grant it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x6e5ede4af985eed0d69375f75a931068ba91a377'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 158
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role's admin can revoke it
  for:
  - action
  - evidence-2
- id: roleadmin
  call: '0x9cb9ae7480ee98a41373100d4304194043f02c9d'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xbbecb2568601cb27e6ced525237c463da94c4fb7a9b98ac79fd30fd56d8e1b53'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the officer role is managed by the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x9cb9ae7480ee98a41373100d4304194043f02c9d'
  fn: defaultAdmin()(address)
  is: '0xCd82e8d4F9cf5c5cB5B7E63A54F2Ea10dc77f7f0'
  says: the default admin is this Safe
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xcd82e8d4f9cf5c5cb5b7e63a54f2ea10dc77f7f0'
  fn: getThreshold()(uint256)
  is: '3'
  says: the Safe needs 3 owners to act
  for:
  - evidence-2
- id: owners
  call: '0xcd82e8d4f9cf5c5cb5b7e63a54f2ea10dc77f7f0'
  fn: getOwners()(address[])
  is:
  - '0x7ff449720cbc6823f6ca89d2d160fbc4fb251302'
  - '0x448048bfb16865e0628551dbf031fd979a3a60eb'
  - '0x90db281771d7672a0cf10f5e4469338c31915546'
  - '0x94ef00d731146702e8da8d1e24ac7a7f07d73fbc'
  - '0x630d07ac90638a3dc326a4d89294414f59e52df3'
  says: the Safe has 5 owners
  for:
  - evidence-2
- id: tx
  tx: '0x41a06d6df668d043f96bcd45de0db1ee446fda565dd95e06fc01a29211802507'
  to: '0x9cb9ae7480ee98a41373100d4304194043f02c9d'
  ok: true
  says: a signed burn through this controller succeeded
  for:
  - evidence-3
- id: officer
  call: '0x9cb9ae7480ee98a41373100d4304194043f02c9d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xbbecb2568601cb27e6ced525237c463da94c4fb7a9b98ac79fd30fd56d8e1b53'
  - '0x18a769c8d2cbc5cc34cd7d2110e209fdb9434560'
  is: 'true'
  says: a signer recovered in that transaction holds the officer role
  for:
  - evidence-3
- id: manager
  call: '0x9cb9ae7480ee98a41373100d4304194043f02c9d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x9128d58404a0cd5e959f1f83e02f081d43874811'
  is: 'true'
  says: a signer recovered in that transaction holds the manager role
  for:
  - evidence-3
- id: director
  call: '0x9cb9ae7480ee98a41373100d4304194043f02c9d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x15e007796fc034bf8274acdcfbd2f48124815698ba6f70c109f3423981a7052f'
  - '0xc4195fb2ff8e4211a93fe5b06e52819295cc3281'
  is: 'true'
  says: a signer recovered in that transaction holds the director role
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9cb9ae74, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: kept
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: each signature is recovered with plain ecrecover (645) and counts only for a role holder, every operation goes through the check before the token action, the default admin is a 3-of-5 Safe that administers the signer roles and can grant and revoke them, and a signed burn succeeded with signers holding the roles."
  claims: "f78f1c540870d676003c5f4a01568e82cb4f08b8071a115d9b36132c41218f7c"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures recovers each 65-byte signature with plain ecrecover (IDRPController.sol:645) and requires hasRole of the recovered address for every required role (607, 615-618) before mint/burn/freeze/pause (457-469); the signer roles' admin is the default admin role, held by a 3-of-5 Safe (getRoleAdmin = 0, defaultAdmin = Safe, threshold 3 of 5 owners) that can grant and revoke a new key; the cited signed burn succeeded and the recovered signers hold the officer, manager and director roles; the manager's EIP-7702 delegation still recovers, as the EIP exempts delegation indicators"
  claims: "f78f1c540870d676003c5f4a01568e82cb4f08b8071a115d9b36132c41218f7c"
related: []
---

## What happens

This controller mints, burns, freezes and pauses the IDRP token when holders of the required roles sign with ECDSA. A signer whose account takes real code no longer counts; an EIP-7702 delegation keeps working, and the admin multisig can grant the role to a new key.

## Evidence

- The [verified source](https://etherscan.io/address/0x6e5ede4af985eed0d69375f75a931068ba91a377#code) recovers each signature with ecrecover and needs one signer holding each required role.
- Signer roles are granted and revoked by the [default admin](https://etherscan.io/address/0xcd82e8d4f9cf5c5cb5b7e63a54f2ea10dc77f7f0), a Safe that needs 3 of its 5 owners.
- A [burn](https://etherscan.io/tx/0x41a06d6df668d043f96bcd45de0db1ee446fda565dd95e06fc01a29211802507) at block 26,432,842 went through on these signatures.

## Reviewer notes

### Mechanism

executeOperation (lines 393-472) checks the caller holds the admin role or a signer role, the deadline, picks the quorum rule for the operation and amount, then verifySignatures (lines 577-620) or, for unpause, verifyUnpauseSignatures (lines 476-521). Both recover each 65-byte signature with recoverSigner (lines 623-646), a plain ecrecover over the EIP-712 hash, and require hasRole of the recovered address for each required role. Only then does it call mint, burn, freeze, unfreeze, pause or unpause on the IDRP token at 0x0742...fA56. The four signer roles have DEFAULT_ADMIN_ROLE (zero) as role admin, so the default admin (Safe 1.4.1 at 0xcd82...f7f0, threshold 3 of 5 owners) can grantRole and revokeRole them directly (AccessControlUpgradeable lines 143 and 158; the default-admin override only blocks DEFAULT_ADMIN_ROLE itself). At the block, 0x18a7...4560 holds OFFICER_ROLE, 0x9128...4811 MANAGER_ROLE (it has an EIP-7702 delegation, which still recovers) and 0xc419...3281 DIRECTOR_ROLE; the mint rule for amounts below 5e14 needs an officer and a manager.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: recoverSigner is a plain ecrecover and the role checks use the recovered address only (lines 607, 645).
- Ruled out: a direct path without signatures: executeOperation always runs a signature check before acting (lines 447-451); the admin role can call it but cannot skip the quorum.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all available gas, no fixed gas amount; the family has no replays listed.
- Ruled out: holdings: the controller holds 0 ETH and 0 IDRP at the block; withdrawToken (lines 524-532) lets the admin sweep any token sent to it.
- Ruled out: the admin Safe's own owners are ECDSA keys; that is a separate Safe notice, not this card.
- Ruled out: the dossier says the family has 2 addresses but lists no copies; the other address is not named here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
