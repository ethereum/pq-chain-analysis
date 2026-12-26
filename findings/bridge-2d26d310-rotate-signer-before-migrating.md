---
id: bridge-2d26d310-rotate-signer-before-migrating
format: 2
title: Bridge stops withdrawals if its validators move to real code unrotated
status: confirmed
severity: CRITICAL
justification: If validators move to real code, users' withdrawals stop; only the validators' own signatures replace their keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61#code
  copies: 2
  family: 7d5f7af80a3d382036afdb9872912209
  upgradeable: 'no'
value:
  usd: 684
  whose: users
  basis: held
activity:
  txs_90d: 252
impact: funds-locked
unfixed: third-party
action: Replace a validator's key with updateValidatorSet before that validator moves its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: contracts/Signature.sol
  line: 37
  has: address signerRecovered = ecrecover(
  says: each validator signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: contracts/Signature.sol
  line: 46
  has: Invalid signature, recovered the zero address
  says: a recovery that returns no address reverts
  for:
  - what
- id: match
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: contracts/Bridge.sol
  line: 546
  has: signer == activeValidatorSet.validators[activeValidatorSetIdx]
  says: the recovered address must be the next validator of the set
  for:
  - evidence-1
  - what
- id: quorum
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: contracts/Bridge.sol
  line: 563
  has: 3 * cumulativePower > 2 * totalValidatorPower,
  says: the signing validators must hold over two thirds of the power
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: contracts/Bridge.sol
  lines:
  - 391
  - 396
  has: hotValidatorSetHash
  says: a withdrawal request is checked against the hot validator set
  for:
  - what
- id: rotate
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: contracts/Bridge.sol
  lines:
  - 575
  - 602
  has: function updateValidatorSet(
  says: updateValidatorSet installs a new set signed by the current hot validators
  for:
  - action
  - evidence-2
  - justification
- id: hotset
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: contracts/Bridge.sol
  line: 636
  has: validatorSetHash = hotValidatorSetHash;
  says: a set update without the cold flag is checked against the hot set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: finalize
  call: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  fn: disputePeriodSeconds()(uint64)
  is: '60'
  says: a requested update can be finalized after a 60-second dispute period
  for:
  - action
- id: lock
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: contracts/Bridge.sol
  lines:
  - 925
  - 938
  has: _pause();
  says: lockers pause the bridge by direct call once enough of them vote
  for:
  - what
- id: threshold
  call: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  fn: lockerThreshold()(uint64)
  is: '1'
  says: one locker's vote pauses the bridge
  for:
  - what
- id: unlock
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: contracts/Bridge.sol
  lines:
  - 967
  - 995
  has: activeColdValidatorSet,
  says: emergencyUnlock installs and finalizes a new set signed by the cold validators while paused
  for:
  - evidence-2
  - what
- id: paused
  call: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused at the block
  for:
  - notes
- id: epoch
  call: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  fn: epoch()(uint64)
  is: '0'
  says: the validator set has not changed since deployment
  for:
  - notes
- id: deposit
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: contracts/Bridge.sol
  line: 1046
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), amount);
  says: deposits are users' tokens
  for:
  - whose
- id: payout
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: contracts/Bridge.sol
  lines:
  - 463
  - 466
  has: withdrawal.destination,
  says: withdrawals pay the user's destination from the bridge's tokens
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  is: '684865270'
  says: the bridge holds 684.87 USDT
  for:
  - notes
- id: req
  tx: '0x8e8c70f885a01d67a134a9bbf3c2b9f6ba7ff9f4de6c01e1c70eb364b8188bf3'
  to: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  ok: true
  says: a withdrawal request with validator signatures succeeded on 2026-11-10
  for:
  - notes
- id: setter
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: contracts/Bridge.sol
  lines:
  - 575
  - 579
  has: Signature[] memory signatures
  says: updateValidatorSet takes the current hot validators' signatures to install a new set
  for:
  - notes
- id: open-submit
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: contracts/Bridge.sol
  lines:
  - 413
  - 416
  has: ) external nonReentrant whenNotPaused {
  says: batchedRequestWithdrawals has no caller check
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2d26d310, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A validator bridge (verified Bridge): withdrawals and validator-set changes need ECDSA signatures
    from hot validators holding over two thirds of the power (total 801; all five are accounts with no code). If
    validators with a third of the power take real code unrotated, withdrawals stop until the cold keys sign a new
    set: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact liveness. In use: 252 transactions
    in 90 days; not paused. A withdrawal near its sender''s gas limit is a sender-limit lead only (no gas fixed
    in the code). The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signature.sol:37-47 recovers only via ecrecover and reverts on a zero address; Bridge.sol:546/563 needs >2/3 matched power, so a third moving to real code breaks the hot quorum first"
  claims: "2b4d7832cbe45c58a0acc8504d85a24d4a68b9c4ebc279f07b5794dfd8e82581"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: batchedRequestWithdrawals takes any caller (Bridge.sol:413-416); only hot-signed updateValidatorSet or cold-signed emergencyUnlock replace the set; deposits leave only by withdrawal (463)"
  claims: "466e186354bf27c2c387041adb13a032d74923d2a3de7328aaf61d5bfd276fa7"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks and the header facts re-ran ok, no other card covers it; a quorum that needs no single key replaces keys (updateValidatorSet), so HIGH by R4 (the lead's reading, 2026-12-25)."
  claims: "924a6cbbddd75cdc0cf03e57b932847dc22db0963b018264e61f15c8a8c0eff0"
- who: "skylenet:T-01a2ad80-33b5-737f-96df-24a706b43c64, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks and header facts re-ran ok: ecrecover-only signatures, over two thirds power quorum, updateValidatorSet and emergencyUnlock rotate keys, 684.87 USDT held; no other card covers it."
  claims: "924a6cbbddd75cdc0cf03e57b932847dc22db0963b018264e61f15c8a8c0eff0"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks and the header facts re-ran ok at the card's block (ref checks are written records). Only the signers' own signatures replace the set (updateValidatorSet); the checks show no owner, admin, upgrade or trusting contract that can change the verification without them. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "a40009700df6ad0babeecb5f6524586adf673335646045afdd906fa96a2349cc"
related: []
---

## What happens

Withdrawals need ECDSA signatures of validators with over two thirds of the power; anyone sends them in. A validator account with real code cannot vouch there, as its code does not run in that call. Only hot or cold validator signatures replace the set, so withdrawals stop. EIP-7702 still works.

## Evidence

- [checkValidatorSignatures](https://etherscan.io/address/0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61#code) recovers each signature with ecrecover, matches validators in order and needs over two thirds of the power.
- [updateValidatorSet](https://etherscan.io/address/0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61#code) installs a set signed by the current hot keys; emergencyUnlock does it with the cold keys while paused.

## Reviewer notes

### Mechanism

batchedRequestWithdrawals -> requestWithdrawal calls checkValidatorSignatures against hotValidatorSetHash (Bridge.sol 391-396). checkValidatorSignatures (Bridge.sol 518-566) requires the caller-supplied set to hash to the stored checkpoint (525), then walks the validators in order, recovering signatures[signatureIdx] with SignatureLib.recoverSigner (plain ecrecover, Signature.sol 37) and adding the power of each match (546); it needs 3*power > 2*totalValidatorPower (563). recoverSigner reverts when ecrecover returns zero (Signature.sol 44-47), so under EIP-8151 a signature by a validator with real code reverts the whole call and the submitter must leave it out: that validator stops counting. updateValidatorSet (575-602) asks the hot set to sign a new hot and cold set; a finalizer finalizes it after the 60-second dispute period. If the hot quorum is lost, any locker (threshold 1) pauses with voteEmergencyLock, and emergencyUnlock (967-995) installs and finalizes a new set signed by the cold quorum. Withdrawals pay the destination from the bridge's token balance (463-466); deposits come from users (1046). At the block: epoch 0 (the set has not changed since deployment), not paused, holds 684.87 USDT. Amended text: batchedRequestWithdrawals takes any caller (open-submit); the validator's code never runs there to vouch, and only hot-signed updateValidatorSet (setter) or cold-signed emergencyUnlock replaces the set.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for validators with code: recoverSigner uses ecrecover only (Signature.sol 22-50).
- Ruled out: a direct path without signatures for withdrawals or set changes: none; lockers pause by direct call, which stays open.
- Ruled out: a signature another party relies on (PQ-15): a validator that moves to code acts like one that stops signing; the other validators' signatures still count and the source says the L1 re-signs unclaimed withdrawals.
- Ruled out: a fixed gas amount: the contract uses Solidity's ecrecover, which forwards all gas.
- Ruled out: the permit in batchedDepositWithPermit: the token checks it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: a quorum that needs no single key replaces keys (updateValidatorSet).
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the signers' own key change is no update by a live admin or owner (R4).
