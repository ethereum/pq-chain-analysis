---
id: multibridge-26206bfd-rotate-signer-before-migrating
format: 2
title: Bridge withdrawals stop if a validator moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a validator moves to real code; the admin timelock can replace the validator set first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26206bfdee32128739f08aa12f57505a3a4ccaaf'
  name: MultiBridge
  code: verified
  code_url: https://etherscan.io/address/0x6833291b4a005dfce22ce251548e099cd4c0431e#code
  proxy_of: '0x6833291b4a005dfce22ce251548e099cd4c0431e'
  copies: 2
  family: 99787abb6d510b4a4aa0d61d868641f3
  upgradeable: 'yes'
value:
  usd: 556
  whose: users
  basis: held
activity:
  txs_90d: 107
impact: liveness
action: Replace a validator's key with updateValidatorSet, through the admin timelock, before that validator moves
  its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6833291b4a005dfce22ce251548e099cd4c0431e'
  file: contracts/MultiBridge.sol
  line: 595
  has: address signer = ECDSA.recover(ethSignedHash, signatures[i]);
  says: each withdrawal signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: active
  source: '0x6833291b4a005dfce22ce251548e099cd4c0431e'
  file: contracts/MultiBridge.sol
  line: 601
  has: if (!$.validators[signer].isActive) revert InvalidValidator(signer);
  says: the recovered address must be an active validator
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x6833291b4a005dfce22ce251548e099cd4c0431e'
  file: contracts/MultiBridge.sol
  line: 613
  has: uint256 requiredSignatures = (totalValidators * CONSENSUS_THRESHOLD_NUMERATOR + CONSENSUS_THRESHOLD_DENOMINATOR
    - 1) / CONSENSUS_THRESHOLD_DENOMINATOR;
  says: the signatures needed are 66.7 % of the validator count, rounded up
  for:
  - evidence-1
  - what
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
- id: required
  call: '0x26206bfdee32128739f08aa12f57505a3a4ccaaf'
  fn: getRequiredSignatures()(uint256)
  is: 3
  says: all three validators must sign a withdrawal
  for:
  - what
- id: v1-code
  code: '0xc77dbb1a2647c625dbf90cfda1bc882cebd64ac5'
  is: empty
  says: the first validator has no code today
  for:
  - notes
- id: v2-code
  code: '0x91893635643abfe7ed3e5563f29931dbc0867b27'
  is: empty
  says: the second validator has no code today
  for:
  - notes
- id: v3-code
  code: '0x3c822d341c90cd0ea17f1555cf47311a63fb22b6'
  is: empty
  says: the third validator has no code today
  for:
  - notes
- id: whitelist
  call: '0x26206bfdee32128739f08aa12f57505a3a4ccaaf'
  fn: getWhitelistedTokens()(address[])
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: USDC is the only token the bridge carries
  for:
  - what
- id: rotate
  source: '0x6833291b4a005dfce22ce251548e099cd4c0431e'
  file: contracts/MultiBridge.sol
  line: 426
  has: function updateValidatorSet(
  says: updateValidatorSet replaces the whole validator set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-role
  source: '0x6833291b4a005dfce22ce251548e099cd4c0431e'
  file: contracts/MultiBridge.sol
  line: 428
  has: ) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: only the admin role can replace the set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x26206bfdee32128739f08aa12f57505a3a4ccaaf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x902c48ee25529ac2c67f45b1dfdf5e322798fca2'
  is: true
  says: the timelock holds the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrader
  call: '0x26206bfdee32128739f08aa12f57505a3a4ccaaf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x902c48ee25529ac2c67f45b1dfdf5e322798fca2'
  is: true
  says: the timelock holds the upgrader role
  for:
  - notes
- id: authorize
  source: '0x6833291b4a005dfce22ce251548e099cd4c0431e'
  file: contracts/MultiBridge.sol
  line: 148
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(UPGRADER_ROLE) {}
  says: upgrades need the upgrader role
  for:
  - notes
- id: tl-code
  code: '0x902c48ee25529ac2c67f45b1dfdf5e322798fca2'
  is: contract
  says: the admin is a contract
  for:
  - evidence-2
- id: delay
  call: '0x902c48ee25529ac2c67f45b1dfdf5e322798fca2'
  fn: getMinDelay()(uint256)
  is: 86400
  says: the timelock waits at least 86,400 seconds, one day
  for:
  - action
  - evidence-2
  - what
- id: proposer
  call: '0x902c48ee25529ac2c67f45b1dfdf5e322798fca2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x25fa2a4a722d1a8cb941eefda5a0fdab9a011f20'
  is: true
  says: a Safe holds the timelock's proposer role
  for:
  - notes
- id: safe-threshold
  call: '0x25fa2a4a722d1a8cb941eefda5a0fdab9a011f20'
  fn: getThreshold()(uint256)
  is: 2
  says: the proposer Safe needs two signatures
  for:
  - notes
- id: tl-exec
  tx: '0x9c3fda4d82a76715f1408afcabb843e98566964af7eaaf73f5fc845702eb2501'
  to: '0x902c48ee25529ac2c67f45b1dfdf5e322798fca2'
  ok: true
  says: the timelock executed a call (an upgrade of this bridge) at block 26,394,194, so it is in use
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
  - evidence-3
- id: deposit
  source: '0x6833291b4a005dfce22ce251548e099cd4c0431e'
  file: contracts/MultiBridge.sol
  line: 267
  has: IERC20(token).safeTransferFrom(from, address(this), amount);
  says: the bridge holds tokens users deposit
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x26206bfdee32128739f08aa12f57505a3a4ccaaf'
  is: 555922531
  says: the bridge holds 555.92 USDC
  for:
  - whose
- id: no-1271
  selector: '0x6833291b4a005dfce22ce251548e099cd4c0431e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-26206bfd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiBridge: bridgeWithdrawal and bridgeWithdrawalV2 pay out only when each signature recovers
    (ECDSA) to the stored validator set, all three required today; updateValidatorSet is held only by a live one-day
    timelock (the deployer''s admin role is revoked), so the set can be rotated first. A migration notice (PQ-17),
    re-rated from the old LOW to INFORMATIONAL. The refuter agreed. A second address runs this code (copies 2);
    the dossier does not name it.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _executeWithdrawal (MultiBridge.sol:595-613) needs ECDSA.recover of active validators, 3 of 3 at the block; updateValidatorSet (426-428) is admin-only, held by a 1-day timelock."
  claims: "ac7b08780fafcc39f6ae1125885b2e5920d8b8a4f9e6ec7eae11d45115917714"
related: []
---

## What happens

Withdrawals from this USDC bridge need ECDSA signatures from two thirds of its validators: all three today. A validator whose account takes real code stops counting; withdrawals stop until the admin timelock installs a new set. An EIP-7702 delegation keeps working.

## Evidence

- [The verified source](https://etherscan.io/address/0x6833291b4a005dfce22ce251548e099cd4c0431e#code) recovers each withdrawal signature with ECDSA and needs active validators making up two thirds of the set.
- updateValidatorSet replaces the set; only the admin role may call it, held by a [timelock](https://etherscan.io/address/0x902c48ee25529ac2c67f45b1dfdf5e322798fca2) with a one-day delay.
- A [withdrawal](https://etherscan.io/tx/0x1d593553a9fa9b9e44624bfbbe891a3d0a54246f2e5711f541a959f01121b1ed) signed by the validators succeeded at block 26,405,550.

## Reviewer notes

### Mechanism

bridgeWithdrawal (V1) and bridgeWithdrawalV2 both call _executeWithdrawal (MultiBridge.sol 565-635). It recovers every signature with OpenZeppelin ECDSA.recover (line 595), requires it to equal the claimed signer, that signer to be an active validator (line 601) and no duplicates, and counts them against ceil(0.667 x validator count) (line 613); then it pays the token out. At the block the set has three EOAs and three signatures are required, so one validator with real code halts every withdrawal. updateValidatorSet (426-457) replaces the whole set and is DEFAULT_ADMIN_ROLE only; that role and UPGRADER_ROLE (which gates UUPS upgrades, line 148) are held by a timelock (min delay 86,400 s) whose proposer role is held by a Safe 1.4.1 (2 of 5). The timelock executed an upgrade of this proxy at block 26,394,194. The validator keys gate only withdrawals, not upgrades or rotation. Deposits (bridgeDeposit) need no signature from this contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for validators with code: _executeWithdrawal only calls ECDSA.recover (line 595), and the implementation code has no ERC-1271 selector.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover forwards all gas to the precompile; the scan found no gas constant and the family lists no replay that fails under the change alone.
- Ruled out: a direct path that does the same act: no function pays out a token without the validators' signatures; the admin can only replace the set or upgrade.
- Ruled out: dormancy: the bridge is not paused, and a signed withdrawal succeeded at block 26,405,550.
- Ruled out: bridgeDepositWithPermit: the signature there is checked by the token's own permit, not by this contract, and bridgeDeposit does the same deposit by a direct call.
- Ruled out: the scan counts two addresses running this code; the dossier names no copy, and the second address was not identified here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
