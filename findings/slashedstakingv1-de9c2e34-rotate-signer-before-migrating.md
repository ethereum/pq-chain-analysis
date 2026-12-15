---
id: slashedstakingv1-de9c2e34-rotate-signer-before-migrating
format: 2
title: Staking rewards stop if the engagement manager's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the engagement manager moves to real code; the access manager can grant the
  role to another key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde9c2e345d9ef3f04bdb5a397e2cac02fbdce455'
  name: SlashedStakingV1
  code: verified
  code_url: https://etherscan.io/address/0xd7e0796323d2588f46aed80fcdf57fcf7dd9708a#code
  proxy_of: '0xd7e0796323d2588f46aed80fcdf57fcf7dd9708a'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the engagement manager role to another key with updateRole before the current holder's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xd7e0796323d2588f46aed80fcdf57fcf7dd9708a'
  file: '@lazy-sol/advanced-erc20/contracts/lib/ECDSA.sol'
  line: 40
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with ecrecover, with no ERC-1271 path
  for:
  - evidence-1
  - what
- id: em
  source: '0xd7e0796323d2588f46aed80fcdf57fcf7dd9708a'
  file: contracts/protocol/staking/SlashedStakingV1.sol
  line: 243
  has: _requireAccessCondition(_isOperatorInRole(__deriveSigner(req, sig), ROLE_ENGAGEMENT_MANAGER));
  says: the recovered signer must hold the engagement manager role
  for:
  - evidence-1
  - justification
  - what
- id: slashgate
  source: '0xd7e0796323d2588f46aed80fcdf57fcf7dd9708a'
  file: contracts/protocol/staking/SlashedStakingV1.sol
  line: 240
  has: require(_isFeatureEnabled(FEATURE_SLASHING_ENABLED), "reward slashing disabled");
  says: the signed claims need the slashing feature on
  for:
  - what
- id: claimgate
  source: '0xd7e0796323d2588f46aed80fcdf57fcf7dd9708a'
  file: contracts/protocol/staking/SlashedStakingV1.sol
  line: 117
  has: require(!_isFeatureEnabled(FEATURE_SLASHING_ENABLED), "reward slashing enabled");
  says: the plain claims revert while slashing is on
  for:
  - evidence-1
  - what
- id: slashbit
  source: '0xd7e0796323d2588f46aed80fcdf57fcf7dd9708a'
  file: contracts/protocol/staking/SlashedStakingV1.sol
  line: 67
  has: uint32 public constant FEATURE_SLASHING_ENABLED = 0x0000_0100;
  says: slashing is feature bit 0x100
  for:
  - evidence-2
  - what
- id: features
  call: '0xde9c2e345d9ef3f04bdb5a397e2cac02fbdce455'
  fn: features()(uint256)
  is: 255
  says: 'the proxy''s features are 0xff: slashing (0x100) is off'
  for:
  - evidence-2
  - what
- id: setrole
  source: '0xd7e0796323d2588f46aed80fcdf57fcf7dd9708a'
  file: '@lazy-sol/access-control-upgradeable/contracts/InitializableAccessControlCore.sol'
  lines:
  - 253
  - 258
  has: _requireSenderInRole(ROLE_ACCESS_MANAGER);
  says: updateRole lets an access manager set any address's roles
  for:
  - action
  - justification
- id: setfeat
  source: '0xd7e0796323d2588f46aed80fcdf57fcf7dd9708a'
  file: '@lazy-sol/access-control-upgradeable/contracts/InitializableAccessControlCore.sol'
  lines:
  - 216
  - 218
  has: updateRole(address(this), _mask);
  says: updateFeatures sets the feature bits through updateRole
  for:
  - what
- id: ownerrole
  call: '0xde9c2e345d9ef3f04bdb5a397e2cac02fbdce455'
  fn: getRole(address)(uint256)
  args:
  - '0x6644e7d887e034681b99977d409ec0d3486f9690'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the deployer holds every role bit, including access manager, upgrade manager and engagement manager
  for:
  - action
  - justification
  - what
- id: ownereoa
  code: '0x6644e7d887e034681b99977d409ec0d3486f9690'
  is: empty
  says: the deployer is an account without code
  for:
  - what
- id: ownernonce
  nonce: '0x6644e7d887e034681b99977d409ec0d3486f9690'
  min: 96
  says: the deployer has sent at least 96 transactions
  for:
  - notes
- id: upgrade
  source: '0xd7e0796323d2588f46aed80fcdf57fcf7dd9708a'
  file: '@lazy-sol/access-control-upgradeable/contracts/UpgradeableAccessControlCore.sol'
  line: 86
  has: _requireSenderInRole(ROLE_UPGRADE_MANAGER);
  says: upgrades need the upgrade manager role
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
- who: r-de9c2e34, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SlashedStakingV1 proxy (row added by this lane; the implementation was removed as never used
    alone): a reward claim while slashing is on needs an ECDSA signature from the engagement manager, no ERC-1271
    path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if that key''s account takes real
    code, and the access manager (the deployer, a live account holding every role) can grant the role to a new key
    with updateRole. Dormant: slashing is off at the block. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: __claimSlashed requires slashing (line 240) and an ecrecover signer holding ROLE_ENGAGEMENT_MANAGER (243); features()=255 (slashing off); deployer EOA holds all roles; updateRole rotates"
  claims: "cf5928b50f8c1bc46a206e15da87c2b3bf60938c3f565d10eb7584c43512b3f7"
related: []
---

## What happens

With slashing on, every reward claim needs a request the engagement manager signed with ECDSA. Slashing is off at this block; the deployer's account holds every role and can turn it on. A manager whose account takes real code stops counting; an EIP-7702 delegation still works.

## Evidence

- [__claimSlashed](https://etherscan.io/address/0xd7e0796323d2588f46aed80fcdf57fcf7dd9708a#code) recovers the signer and requires the engagement manager role; plain claims revert while slashing is on.
- [features](https://etherscan.io/address/0xde9c2e345d9ef3f04bdb5a397e2cac02fbdce455#readProxyContract) returns 255 here, so the slashing flag 0x100 is off.

## Reviewer notes

### Mechanism

claimSlashedReward and claimSlashedRewardWithAuth (SlashedStakingV1 lines 160-222) call __claimSlashed (234-249), which requires the slashing feature (line 240), recovers the signer of the RewardSlashRequest with ecrecover (EIP712Support line 66, ECDSA line 40) and requires that address to hold ROLE_ENGAGEMENT_MANAGER (line 243). While slashing is on, claimReward, claimRewardTo and claimRewardWithAuth revert (lines 117, 130, 143), so every claim needs that signature. Roles live in userRoles; updateRole (InitializableAccessControlCore 253-259) lets a ROLE_ACCESS_MANAGER holder grant or remove any role, and updateFeatures (216-219) sets the feature bits the same way. At the block, features() through the proxy is 255 (slashing 0x100 off) and getRole of the deployer 0x6644e7d8 (an EOA with nonce 96) is all ones, so it holds the access manager, upgrade manager and engagement manager roles. UUPS upgrades need ROLE_UPGRADE_MANAGER (UpgradeableAccessControlCore line 86).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a manager with code: ECDSA.recover calls ecrecover only (ECDSA.sol line 40), with no code check.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: the staker's own signed claim claimRewardWithAuth (TimeWeightedStakingV1 lines 1307-1318) is live at the block (features bit 0x08 on) beside the direct claimReward (bit 0x04 on, lines 1270-1289): a separate signed-shortcut notice for stakers, not part of this card.
- Ruled out: use: getState for the pair set at deployment (Test Lizcoin 1, 0xacde9197, as deposit and reward token) is all zero, and any deposit sets lastUpdateTime (TimeWeightedStakingV1 line 718), so no deposit was made in that pair; the proxy holds 0 ETH and 0 tLIZ1 and its emission schedule 0x3b3f99a5 holds 0 tLIZ1. Filed as the address is in use as a deployed, initialized proxy (getInitializedVersion 1) whose owner is live.
- Ruled out: other holders of the engagement manager role: only RoleUpdated logs list them; the deployment transaction 0x8f4c63f3 grants every role to 0x6644e7d8 and sets features to 0. The card names only the deployer, which getRole confirms.
- Ruled out: the implementation 0xd7e07963 is not used alone; this proxy runs it (EIP-1967 slot and getImplementation).
- Ruled out: the admin field stays empty: no getter returns a single admin; the deployer 0x6644e7d8 holds the upgrade manager role (getRole all ones), and other holders could only be read from logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
