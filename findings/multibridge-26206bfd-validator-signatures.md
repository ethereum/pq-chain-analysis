---
id: multibridge-26206bfd-validator-signatures
format: 2
title: MultiBridge pays USDC withdrawals on its three validators' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Three forged validator keys withdraw the bridge's USDC; a timelock run by a Safe can upgrade it to another scheme.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x26206bfdee32128739f08aa12f57505a3a4ccaaf"
  name: "MultiBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x26206bfdee32128739f08aa12f57505a3a4ccaaf#code
  proxy_of: "0xc209b6b7f89c9033116d8eb7a6d07432854595d2"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 155
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge to check post-quantum validator signatures on withdrawals.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6833291b4a005dfce22ce251548e099cd4c0431e'
  file: contracts/MultiBridge.sol
  line: 595
  has: address signer = ECDSA.recover(ethSignedHash, signatures[i]);
  says: each withdrawal signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: active
  source: '0x6833291b4a005dfce22ce251548e099cd4c0431e'
  file: contracts/MultiBridge.sol
  line: 601
  has: if (!$.validators[signer].isActive) revert InvalidValidator(signer);
  says: the recovered address must be an active validator
  for:
  - what
  - evidence-1
- id: quorum
  source: '0x6833291b4a005dfce22ce251548e099cd4c0431e'
  file: contracts/MultiBridge.sol
  line: 613
  has: uint256 requiredSignatures = (totalValidators * CONSENSUS_THRESHOLD_NUMERATOR + CONSENSUS_THRESHOLD_DENOMINATOR
    - 1) / CONSENSUS_THRESHOLD_DENOMINATOR;
  says: the signatures needed are 66.7 % of the validator count, rounded up
  for:
  - what
  - evidence-1
- id: set
  call: '0x26206bfdee32128739f08aa12f57505a3a4ccaaf'
  fn: getValidatorSet()(address[])
  is:
  - '0xc77dbb1a2647c625dbf90cfda1bc882cebd64ac5'
  - '0x91893635643abfe7ed3e5563f29931dbc0867b27'
  - '0x3c822d341c90cd0ea17f1555cf47311a63fb22b6'
  says: the bridge has three validators
  for:
  - what
  - evidence-1
- id: required
  call: '0x26206bfdee32128739f08aa12f57505a3a4ccaaf'
  fn: getRequiredSignatures()(uint256)
  is: 3
  says: all three validators must sign a withdrawal
  for:
  - what
  - evidence-1
- id: rotate
  source: '0x6833291b4a005dfce22ce251548e099cd4c0431e'
  file: contracts/MultiBridge.sol
  line: 426
  has: function updateValidatorSet(
  says: updateValidatorSet replaces the whole validator set
  for:
  - notes
- id: rotate-role
  source: '0x6833291b4a005dfce22ce251548e099cd4c0431e'
  file: contracts/MultiBridge.sol
  line: 428
  has: ) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: only the admin role can replace the set
  for:
  - notes
- id: upgrader
  call: '0x26206bfdee32128739f08aa12f57505a3a4ccaaf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x902c48ee25529ac2c67f45b1dfdf5e322798fca2'
  is: true
  says: the timelock holds the upgrader role
  for:
  - evidence-3
  - justification
- id: authorize
  source: '0x6833291b4a005dfce22ce251548e099cd4c0431e'
  file: contracts/MultiBridge.sol
  line: 148
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(UPGRADER_ROLE) {}
  says: upgrades need the upgrader role
  for:
  - evidence-3
  - justification
  - action
- id: tl-code
  code: '0x902c48ee25529ac2c67f45b1dfdf5e322798fca2'
  is: contract
  says: the admin is a contract
  for:
  - evidence-3
- id: delay
  call: '0x902c48ee25529ac2c67f45b1dfdf5e322798fca2'
  fn: getMinDelay()(uint256)
  is: 86400
  says: the timelock waits at least 86,400 seconds, one day
  for:
  - evidence-3
- id: proposer
  call: '0x902c48ee25529ac2c67f45b1dfdf5e322798fca2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x25fa2a4a722d1a8cb941eefda5a0fdab9a011f20'
  is: true
  says: a Safe holds the timelock's proposer role
  for:
  - evidence-3
- id: safe-threshold
  call: '0x25fa2a4a722d1a8cb941eefda5a0fdab9a011f20'
  fn: getThreshold()(uint256)
  is: 2
  says: the proposer Safe needs two signatures
  for:
  - evidence-3
- id: safe-owners
  storage: '0x25fa2a4a722d1a8cb941eefda5a0fdab9a011f20'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the proposer Safe has three owners (ownerCount, slot 3)
  for:
  - evidence-3
  - notes
- id: admin-role
  call: '0x26206bfdee32128739f08aa12f57505a3a4ccaaf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x902c48ee25529ac2c67f45b1dfdf5e322798fca2'
  is: true
  says: the timelock also holds the admin role that replaces the validator set
  for:
  - notes
- id: paused
  call: '0x26206bfdee32128739f08aa12f57505a3a4ccaaf'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - notes
- id: withdraw-tx
  tx: '0x1d593553a9fa9b9e44624bfbbe891a3d0a54246f2e5711f541a959f01121b1ed'
  to: '0x26206bfdee32128739f08aa12f57505a3a4ccaaf'
  ok: true
  says: a signed bridgeWithdrawal succeeded at block 26,405,550
  for:
  - evidence-2
  - notes
- id: deposit
  source: '0x6833291b4a005dfce22ce251548e099cd4c0431e'
  file: contracts/MultiBridge.sol
  line: 267
  has: IERC20(token).safeTransferFrom(from, address(this), amount);
  says: the bridge holds tokens users deposit
  for:
  - whose
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x26206bfdee32128739f08aa12f57505a3a4ccaaf'
  is: 155487432
  says: the bridge holds 155.49 USDC
  for:
  - what
  - evidence-2
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-6be5-718f-954d-1f3f26e6c7e8, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks settle it: _executeWithdrawal recovers ECDSA (MultiBridge.sol:595), needs 3 of 3 validators (601,613, getRequiredSignatures()=3), holds 155.49 USDC, not paused"
  claims: "788cd671a82ca08b7a4c12e55179812a3457685cba82707d419691dddbd3e745"
- who: "skylenet:T-01a262dd-6be5-718f-954d-1f3f26e6c7e8, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks settle it: _executeWithdrawal recovers ECDSA (MultiBridge.sol:595), needs 3 of 3 validators (601,613, getRequiredSignatures()=3), holds 155.49 USDC, not paused"
  claims: "3a5c3744777a53415c37678990e1634208141b294a9d7f477352a6bd0547cc43"
related: []
---

## What happens

This bridge holds the USDC users deposit and pays a withdrawal when two thirds of its validators sign it with ECDSA: all three today. A quantum attacker who derives the three validator keys can sign withdrawals of all its USDC to any address.

## Evidence

- [_executeWithdrawal](https://etherscan.io/address/0x26206bfdee32128739f08aa12f57505a3a4ccaaf#readProxyContract) recovers each signature with ECDSA and needs all three active validators.
- A [signed withdrawal](https://etherscan.io/address/0x26206bfdee32128739f08aa12f57505a3a4ccaaf) succeeded in block 26,405,550; the bridge holds users' deposited USDC.
- [_authorizeUpgrade](https://etherscan.io/address/0x26206bfdee32128739f08aa12f57505a3a4ccaaf#readProxyContract) needs the upgrader role, held by a one-day timelock run by a 2-of-3 Safe.

## Reviewer notes

### Mechanism

bridgeWithdrawal and bridgeWithdrawalV2 call _executeWithdrawal (MultiBridge.sol 565-635): every signature is recovered with OpenZeppelin ECDSA.recover (595), must equal the claimed signer, be an active validator (601) and not repeat, and count against ceil(0.667 x validators) (613), three of three today; then the token is paid out. The bridge is not paused. updateValidatorSet (426-457) is DEFAULT_ADMIN_ROLE only, and _authorizeUpgrade (148) needs UPGRADER_ROLE; the timelock holds both (min delay 86,400 s), and a 2-of-3 Safe proposes. Rated MEDIUM (exposure rubric, step 3): the fix is a contract upgrade through the timelock.

### Checks

- eth_getCode at block 26,600,000: 170 bytes
- EIP-1967 implementation slot at block 26,600,000: 0xc209b6b7f89c9033116d8eb7a6d07432854595d2
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,600,000: no answer
- the verified source of 0xc209b6b7f89c9033116d8eb7a6d07432854595d2 can upgrade: _authorizeUpgrade in MultiBridge does not always revert
- Sourcify/Blockscout for 0x26206bfdee32128739f08aa12f57505a3a4ccaaf: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xc209b6b7f89c9033116d8eb7a6d07432854595d2: verified, name MultiBridge
- value at block 26,600,000: 0.00 ETH + 1 priced token = $155
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked at block 26,600,000 and moved to findings; the proposer Safe has three owners, not five, with its owner count and the timelock's admin role read.
