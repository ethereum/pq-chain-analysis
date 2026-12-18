---
id: slashedstakingv3-ef2e841a-rotate-signer-before-migrating
format: 2
title: Dormant slashed reward claims trust a manager key that real code would void
status: confirmed
severity: INFORMATIONAL
justification: Dormant since shutdown; matters only if an upgrade reopens it and a manager moves to real code unrotated.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef2e841aa9f49cc0e54697a4afa6361ea24d682f'
  name: SlashedStakingV3
  code: verified
  code_url: https://etherscan.io/address/0x6ad8b0c50761e54838314aa8f50f894feb07bbd3#code
  proxy_of: '0x6ad8b0c50761e54838314aa8f50f894feb07bbd3'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the engagement manager with updateRole before its account takes real code, if an upgrade ever reopens
  slashed claims.
evidence_level: source
checks:
- id: closed
  source: '0x6ad8b0c50761e54838314aa8f50f894feb07bbd3'
  file: contracts/protocol/staking/SlashedStakingV3.sol
  line: 294
  has: require(_isFeatureEnabled(FEATURE_SLASHING_ENABLED) && now32() < PROTOCOL_SHUTDOWN_DATE, "reward slashing
    disabled");
  says: slashed claims are refused once the shutdown date has passed
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x6ad8b0c50761e54838314aa8f50f894feb07bbd3'
  file: contracts/protocol/staking/SlashedStakingV3.sol
  line: 297
  has: _requireAccessCondition(_isOperatorInRole(__deriveSigner(req, sig), ROLE_ENGAGEMENT_MANAGER));
  says: the recovered signer of a slash request must hold the engagement manager role
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0x6ad8b0c50761e54838314aa8f50f894feb07bbd3'
  file: '@lazy-sol/advanced-erc20/contracts/lib/ECDSA.sol'
  line: 40
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - what
- id: shutdown
  call: '0xef2e841aa9f49cc0e54697a4afa6361ea24d682f'
  fn: PROTOCOL_SHUTDOWN_DATE()(uint32)
  is: '1764820800'
  says: the shutdown date is 1764820800, 2025-12-04
  for:
  - what
- id: attempt
  call: '0xef2e841aa9f49cc0e54697a4afa6361ea24d682f'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xd56519c20000000000000000000000001111111111111111111111111111111111111111000000000000000000000000111111111111111111111111111111111111111100000000000000000000000011111111111111111111111111111111111111110000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: reward slashing disabled
  says: a claimSlashedReward call at the block reverts at the shutdown check, before any signature is recovered
  for:
  - justification
  - what
- id: features
  call: '0xef2e841aa9f49cc0e54697a4afa6361ea24d682f'
  fn: features()(uint256)
  is: '287'
  says: the slashing feature bit (0x100) is on, so the refusal comes from the shutdown date
  for:
  - notes
- id: rotate
  source: '0x6ad8b0c50761e54838314aa8f50f894feb07bbd3'
  file: '@lazy-sol/access-control-upgradeable/contracts/InitializableAccessControlCore.sol'
  lines:
  - 253
  - 258
  has: _requireSenderInRole(ROLE_ACCESS_MANAGER);
  says: updateRole lets a ROLE_ACCESS_MANAGER holder change any address's roles
  for:
  - action
  - justification
- id: upgrade
  source: '0x6ad8b0c50761e54838314aa8f50f894feb07bbd3'
  file: '@lazy-sol/access-control-upgradeable/contracts/UpgradeableAccessControlCore.sol'
  lines:
  - 84
  - 87
  has: _requireSenderInRole(ROLE_UPGRADE_MANAGER);
  says: a ROLE_UPGRADE_MANAGER holder can upgrade the code
  for:
  - justification
  - what
- id: impl
  storage: '0xef2e841aa9f49cc0e54697a4afa6361ea24d682f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006ad8b0c50761e54838314aa8f50f894feb07bbd3'
  says: the proxy runs the SlashedStakingV3 implementation
  for:
  - notes
- id: mgr-role
  call: '0xef2e841aa9f49cc0e54697a4afa6361ea24d682f'
  fn: getRole(address)(uint256)
  args:
  - '0x0e268a7fc49bf5585740443a533488e9d451eca6'
  is: '16777216'
  says: 0x0e268a7f holds the engagement manager role (0x01000000) and no other
  for:
  - notes
- id: mgr-code
  code: '0x0e268a7fc49bf5585740443a533488e9d451eca6'
  is: empty
  says: the engagement manager is an account without code
  for:
  - notes
- id: safe-role
  call: '0xef2e841aa9f49cc0e54697a4afa6361ea24d682f'
  fn: getRole(address)(uint256)
  args:
  - '0xbc0ea14686c6177101dcde63a6c359bde48f1067'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the Safe 0xbc0ea146 holds every role, the access and upgrade manager roles included
  for:
  - action
- id: safe-threshold
  call: '0xbc0ea14686c6177101dcde63a6c359bde48f1067'
  fn: getThreshold()(uint256)
  is: '2'
  says: that Safe needs 2 owner signatures
  for:
  - notes
- id: safe-rotate
  call: '0xef2e841aa9f49cc0e54697a4afa6361ea24d682f'
  from: '0xbc0ea14686c6177101dcde63a6c359bde48f1067'
  is: 0x
  says: a call of updateRole from the Safe, granting the engagement manager role to a new address, succeeds at the
    block
  data: '0xae5b102e000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000001000000'
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ef2e841a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (proxy running 0x6ad8b0c5). Dormant PQ-17 notice, INFORMATIONAL: SlashedStakingV3 pays
    slashed rewards only on a signature recovered to an engagement-manager role holder; the path is closed since
    the 2025-12-04 shutdown, but the 2-of-4 Safe that holds every role (upgrade included) could reopen it and can
    replace the manager. Correction: the author''s question (who holds the roles) is answered from the proxy''s
    RoleUpdated logs in XATU, re-read with getRole at the block: the keyless engagement manager 0x0e268a7f and the
    Safe 0xbc0ea146; five checks added, including the Safe''s updateRole call. The refuter agrees.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, role or owner, no ERC-1271 path exists, and the stated party can replace the key, act directly or reopen the path as the calls show; no other card covers this address."
  claims: "3c5179eede9bf3d53c80fb08c716851ffaf23af8aea26a4175cdb55313342322"
related: []
---

## What happens

This staking contract pays slashed rewards only on a signature recovered to a holder of its engagement manager role. That path has refused every call since its shutdown date, 4 December 2025; an upgrade could reopen it. A manager whose account then has real code stops counting.

## Evidence

- [__claimSlashed](https://etherscan.io/address/0x6ad8b0c50761e54838314aa8f50f894feb07bbd3#code) refuses calls after the shutdown date, then requires the engagement manager role of the recovered signer.

## Reviewer notes

### Mechanism

claimSlashedReward and claimSlashedRewardWithAuth both call __claimSlashed (SlashedStakingV3.sol, lines 288-302). Line 294 requires the slashing feature and a time before PROTOCOL_SHUTDOWN_DATE (1764820800, 2025-12-04, TimeWeightedStakingV3.sol line 297); line 297 recovers the EIP-712 slash request with ECDSA (EIP712Support.sol line 66, ecrecover in ECDSA.sol line 40) and requires the recovered address to hold ROLE_ENGAGEMENT_MANAGER. features() is 287 at the block, so slashing is switched on, but the block's time is past the shutdown date: a call of claimSlashedReward reverts with 'reward slashing disabled' before any recovery. The role is held in userRoles and replaced by updateRole, which a ROLE_ACCESS_MANAGER holder calls; the code is a UUPS proxy upgraded by a ROLE_UPGRADE_MANAGER holder (_authorizeUpgrade), so an upgrade could reopen the path. Under the code at the block nothing breaks. Role holders, from this proxy's RoleUpdated logs and re-read with getRole at the block: 0x0e268a7f..., an account without code, holds only the engagement manager role (mgr-role, mgr-code); the 2-of-4 Safe 0xbc0ea146... holds every role, so it can replace the manager and authorize upgrades (safe-role, safe-threshold, safe-rotate).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a path closed for good: the shutdown date is a constant, but the proxy is upgradeable by a ROLE_UPGRADE_MANAGER holder, which cannot be read without logs, so the path is dormant, not closed.
- Ruled out: an ERC-1271 path for a manager with code: __claimSlashed has none (line 297 compares the recovered address's role only).
- Ruled out: the staker's own signed claim (claimRewardWithAuth, still open after shutdown beside the direct claimReward) is a separate signed-shortcut issue, not this card's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
