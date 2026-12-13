---
id: rollup-603bb2c0-committee-attestations
format: 2
title: Aztec Rollup v0 trusts ECDSA attestations that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: The attester ECDSA check is fixed in code; only Governance can fix it, by registering a new post-quantum
  rollup version.
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x603bb2c05d474794ea97805e8de69bccfb3bca12'
  name: Rollup
  project: aztec
  code: verified
  code_url: https://etherscan.io/address/0x603bb2c05d474794ea97805e8de69bccfb3bca12#code
  copies: 1
  admin: '0x1102471eb3378fee427121c9efcea452e4b6b75e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 112
impact: funds-loss
action: Register a new rollup version whose attestations use post-quantum signatures, and move portals and users
  to it.
evidence_level: source
checks:
- id: c1
  source: '0x603bb2c05d474794ea97805e8de69bccfb3bca12'
  file: lib/l1-contracts/src/shared/libraries/SignatureLib.sol
  line: 25
  has: address recovered = ECDSA.recover(_digest, _signature.v, _signature.r, _signature.s);
  says: SignatureLib.verify recovers the signer with ECDSA.recover.
  for:
  - evidence-2
  - justification
  - what
- id: c3
  source: '0x603bb2c05d474794ea97805e8de69bccfb3bca12'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.tryRecover calls the ecrecover precompile.
  for:
  - what
- id: c4
  source: '0x603bb2c05d474794ea97805e8de69bccfb3bca12'
  file: lib/l1-contracts/src/core/libraries/rollup/ValidatorSelectionLib.sol
  line: 339
  has: stack.reconstructedCommittee[i] = ECDSA.recover(digest, v, r, s);
  says: verifyAttestations rebuilds the committee with ECDSA.recover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c5
  source: '0x603bb2c05d474794ea97805e8de69bccfb3bca12'
  file: lib/l1-contracts/src/core/libraries/rollup/InvalidateLib.sol
  line: 109
  has: (recovered,,) = ECDSA.tryRecover(digest, signature.v, signature.r, signature.s);
  says: invalidateBadAttestation checks attestations with ECDSA.tryRecover.
  for:
  - evidence-3
- id: held-aztec
  call: '0xa27ec0006e59f245217ff08cd52a7e8b169e62d2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x603bb2c05d474794ea97805e8de69bccfb3bca12'
  is: 6913634044044930221336888
  says: The rollup holds 6,913,634 AZTEC at the block
  for:
  - what
  - notes
- id: exit-seq
  source: '0x603bb2c05d474794ea97805e8de69bccfb3bca12'
  file: lib/l1-contracts/src/core/libraries/rollup/RewardLib.sol
  line: 116
  has: rollupStore.config.feeAsset.safeTransfer(_sequencer, amount);
  says: claimSequencerRewards pays the accrued reward to the named sequencer
  for:
  - notes
- id: exit-prover
  source: '0x603bb2c05d474794ea97805e8de69bccfb3bca12'
  file: lib/l1-contracts/src/core/libraries/rollup/RewardLib.sol
  line: 151
  has: rollupStore.config.feeAsset.safeTransfer(_prover, accumulatedRewards);
  says: claimProverRewards pays the accrued reward to the named prover
  for:
  - notes
- id: exit-stake
  source: '0x603bb2c05d474794ea97805e8de69bccfb3bca12'
  file: lib/l1-contracts/src/core/libraries/rollup/StakingLib.sol
  line: 202
  has: store.stakingAsset.safeTransfer(exit.recipientOrWithdrawer, exit.amount);
  says: finalizeWithdraw pays an exiting validator's stake to its recipient
  for:
  - notes
  - whose
- id: exit-owner
  source: '0x603bb2c05d474794ea97805e8de69bccfb3bca12'
  file: lib/l1-contracts/src/core/RollupCore.sol
  line: 342
  has: function setRewardsClaimable(bool _isRewardsClaimable) external override(IRollupCore) onlyOwner {
  says: The owner can only open or close reward claims; no owner function sweeps the AZTEC
  for:
  - justification
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review00 (Sourcify/Blockscout source of rollup versions 0, 2 and 3; Registry, GSE, Governance and portal
    reads; Xatu activity of the new contracts)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: c1/c4/c5 show ECDSA.recover in SignatureLib.sol:25, ValidatorSelectionLib.sol:339 and InvalidateLib.sol:109; exit list matches every compiled safeTransfer; 6,913,634 AZTEC matches held-aztec."
  claims: "e39a9ba60bd3b86758cc9d274137449c5c645b1a5196f89cb3a5f7cf3d1cedf8"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: finalizeWithdraw pays an exiting validator's stake to its recipient, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "f3ba440a41eb48dd5138d1b4be041430609f73fed7041356fef3b165e597c2ee"
related: []
---

## What happens

This Aztec rollup version rebuilds the block committee by recovering each attester's ECDSA signature, and checks the proposer's signature the same way. A quantum attacker who derives attester keys could sign as those validators. It holds 6,913,634 AZTEC at the block.

## Evidence

- [verifyAttestations](https://etherscan.io/address/0x603bb2c05d474794ea97805e8de69bccfb3bca12#code) rebuilds the committee with ECDSA.recover over each attestation.
- [SignatureLib.verify](https://etherscan.io/address/0x603bb2c05d474794ea97805e8de69bccfb3bca12#code) accepts a signature if ECDSA recovers the expected signer.
- [invalidateBadAttestation](https://etherscan.io/address/0x603bb2c05d474794ea97805e8de69bccfb3bca12#code) also judges attestations with ECDSA.tryRecover.

## Reviewer notes

### Mechanism

Rollup.propose calls ValidatorSelectionLib, which verifies the proposer's signature through SignatureLib.verify (line 25: ECDSA.recover, then require signer == recovered). In verifyAttestations (line 339), each committee member's attestation is recovered with ECDSA.recover into reconstructedCommittee, which is matched against the stored committee commitment. InvalidateLib.invalidateBadAttestation (line 109) uses ECDSA.tryRecover, which reaches ecrecover (ECDSA.sol line 148). Every gate on who may propose or attest is secp256k1 ECDSA, so recovered private keys let an attacker pass them. Releasing portal funds also needs a forged epoch proof; that is a separate finding. Kev records that this version has no active attesters and proven = pending, so no committee can currently be sampled.

Holdings and exits (read at the block): the rollup holds 6,913,634 AZTEC, which is both its fee asset and its staking asset. Its compiled functions that send tokens out are: claimSequencerRewards and claimProverRewards (anyone may call them; they pay accrued rewards to the sequencer or prover named in the call, only once the owner has set rewards claimable), finalizeWithdraw (pays a validator's exit to its recipient after the delay), the failed-deposit refund in the entry-queue flush (to the depositor's withdrawer), and the burn of a proven epoch's fees. No owner or admin function sweeps, rescues or withdraws this AZTEC to the owner; the owner (Governance) can only open or close reward claims via setRewardsClaimable. So the fix for the attestation forgery is not an owner move of funds: Governance registers a new rollup version with post-quantum attestations, and operators, provers and stakers move to it; their already-accrued AZTEC keeps leaving through the claim and withdraw functions above regardless of version.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: "Contract holds about $0" was wrong; it holds 6,913,634 AZTEC at the block (check held-aztec), its own fee/staking asset, not an unpriced or spam token.
- Ruled out: Version 0 has no active attesters, so it cannot currently propose blocks.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
