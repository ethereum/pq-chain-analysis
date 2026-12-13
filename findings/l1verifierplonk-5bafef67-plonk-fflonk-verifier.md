---
id: l1verifierplonk-5bafef67-plonk-fflonk-verifier
format: 2
title: ZKsync L1VerifierPlonk accepts BN254 proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Pairing-based proof with a BN254 setup trapdoor; MEDIUM since ZKsync governance can repoint chains
  to a new verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bafef6729228add8775af4cecd2e68a51424ee1'
  name: L1VerifierPlonk
  project: zksync
  code: verified
  code_url: https://etherscan.io/address/0x5bafef6729228add8775af4cecd2e68a51424ee1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Replace the BN254 wrapper with a hash-based STARK/FRI verifier and repoint chains via a protocol upgrade.
evidence_level: source
checks:
- id: c1
  source: '0x5bafef6729228add8775af4cecd2e68a51424ee1'
  file: contracts/state-transition/verifiers/L1VerifierPlonk.sol
  line: 394
  has: if iszero(staticcall(gas(), 7, 0, 0x60, dest, 0x40)) {
  says: ecMul precompile call on proof points
  for:
  - evidence-2
  - what
- id: c2
  source: '0x5bafef6729228add8775af4cecd2e68a51424ee1'
  file: contracts/state-transition/verifiers/L1VerifierPlonk.sol
  line: 405
  has: if iszero(staticcall(gas(), 6, 0x00, 0x80, dest, 0x40)) {
  says: ecAdd precompile call on proof points
  for:
  - evidence-2
- id: c7
  source: '0x5bafef6729228add8775af4cecd2e68a51424ee1'
  file: contracts/state-transition/verifiers/L1VerifierPlonk.sol
  line: 1673
  has: let success := staticcall(gas(), 8, 0, 0x180, 0x00, 0x20)
  says: final BN254 pairing precompile call decides acceptance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: escrow-dual
  call: '0xc8c4cb5af7c723c7efd360898b47920679f92c92'
  fn: getVerifier()(address)
  is: '0x53f5de9de3b2da90633a2c74beb3b9912cdd1579'
  says: Chain 9637's diamond names the DualVerifier that routes proofs to this leg.
  for:
  - notes
- id: escrow-leg
  call: '0x53f5de9de3b2da90633a2c74beb3b9912cdd1579'
  fn: PLONK_VERIFIER()(address)
  is: '0x5bafef6729228add8775af4cecd2e68a51424ee1'
  says: The DualVerifier routes proofs of this type to this address.
  for:
  - notes
- id: whose
  source: '0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68'
  file: contracts/bridge/ntv/L1NativeTokenVault.sol
  line: 329
  has: 'l1AssetTracker.handleChainBalanceDecreaseOnL1({_chainId: _chainId, _assetId: _assetId, _amount: _amount});'
  says: a withdrawal from a chain lowers that chain's balance in the shared vault, which holds the chains' bridged user funds
  for:
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review06 (Claude), 2026-11-17 review
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: escrow-dual/escrow-leg: a live chain's getVerifier names the DualVerifier whose leg getter is this address; $0 held is right, its escrow counts once on that DualVerifier's card"
  claims: "fb21ce613fc1dd20f0f36f9dce67e989f7058129ecd81a4db76dbaee91a2938c"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: a withdrawal from a chain lowers that chain's balance in the shared vault, which holds the chains' bridged user funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "493629c7f33dc85e9bd6dd94a4b126b1e78dd9336d3fb6ca789932af32002d5b"
related: []
---

## What happens

This PLONK verifier is the plonk leg of a ZK Stack DualVerifier and accepts a batch proof when a BN254 pairing check passes. With the setup trapdoor, a quantum attacker could make a false batch proof pass this check, which could authorise fake withdrawals.

## Evidence

- [finalPairing](https://etherscan.io/address/0x5bafef6729228add8775af4cecd2e68a51424ee1#code) accepts the proof when the BN254 pairing precompile returns true.
- [pointMulIntoDest and pointAddIntoDest](https://etherscan.io/address/0x5bafef6729228add8775af4cecd2e68a51424ee1#code) combine proof points with the ecMul and ecAdd precompiles.

## Reviewer notes

### Mechanism

The verifier's main body runs loadProof, initializeTranscript, verifyQuotientEvaluation, prepareQueries, prepareAggregatedCommitment and finalPairing (lines 1688-1703), then returns true. The G1 arithmetic uses the ecMul precompile (7) at lines 394 and 437 and the ecAdd precompile (6) at lines 405, 416, 427 and 441. finalPairing calls the pairing precompile (8) at line 1673 against the fixed G2 setup elements, and it reverts on failure (lines 1674-1679). Someone who knows the BN254 KZG setup trapdoor, which a quantum computer could recover by solving the discrete log, can build openings that satisfy this pairing for false public inputs. The DualVerifier routes type-1 proofs to this leg. In kev's census it is the plonk leg of DualVerifier 0x53f5de9d, which serves chains 9637 and 2904. Verified batches authorise withdrawals from the shared L1NativeTokenVault.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not upgradeable; no admin read on this contract.
- Ruled out: The contract itself holds about $0.
- Value: proofs reach this leg through DualVerifier 0x53f5de9d, which chain 9637's diamond names; the escrow it guards ($358) is counted once, on that card, so this card keeps $0.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: value kept at $0: the escrow this leg guards is counted on its DualVerifier's card.
- 2026-12-13: whose: users (task #2283).
