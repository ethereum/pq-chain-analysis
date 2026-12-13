---
id: eraverifierplonk-71ef07eb-plonk-fflonk-verifier
format: 2
title: ZKsync EraVerifierPlonk accepts BN254 proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Pairing-based proof check breaks with the setup trapdoor; ZKsync governance can repoint chains to
  a new verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  name: EraVerifierPlonk
  project: zksync
  code: verified
  code_url: https://etherscan.io/address/0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Replace the BN254 wrapper with an on-chain STARK/FRI verifier and repoint chains to it via a protocol upgrade.
evidence_level: source
checks:
- id: c1
  source: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  file: contracts/state-transition/verifiers/EraVerifierPlonk.sol
  line: 394
  has: if iszero(staticcall(gas(), 7, 0, 0x60, dest, 0x40)) {
  says: ecMul precompile used for point multiplication.
  for:
  - evidence-2
  - what
- id: c2
  source: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  file: contracts/state-transition/verifiers/EraVerifierPlonk.sol
  line: 405
  has: if iszero(staticcall(gas(), 6, 0x00, 0x80, dest, 0x40)) {
  says: ecAdd precompile used for point addition.
  for:
  - evidence-2
  - what
- id: c5
  source: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  file: contracts/state-transition/verifiers/EraVerifierPlonk.sol
  line: 437
  has: let success := staticcall(gas(), 7, 0, 0x60, 0, 0x40)
  says: ecMul in pointMulAndAddIntoDest.
  for:
  - evidence-2
- id: c6
  source: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  file: contracts/state-transition/verifiers/EraVerifierPlonk.sol
  line: 441
  has: success := and(success, staticcall(gas(), 6, 0x00, 0x80, dest, 0x40))
  says: ecAdd in pointMulAndAddIntoDest.
  for:
  - evidence-2
- id: c7
  source: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  file: contracts/state-transition/verifiers/EraVerifierPlonk.sol
  line: 1673
  has: let success := staticcall(gas(), 8, 0, 0x180, 0x00, 0x20)
  says: Final check is a BN254 pairing precompile call.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: escrow-dual
  call: '0x32400084c286cf3e17e7b677ea9583e60a000324'
  fn: getVerifier()(address)
  is: '0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711'
  says: Chain 324's diamond names the DualVerifier that routes proofs to this leg.
  for:
  - notes
- id: escrow-leg
  call: '0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711'
  fn: PLONK_VERIFIER()(address)
  is: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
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
  claims: "cc6b01731fbc071535237e5d15c64362cf21d11e7b34df964399193bb3b8c74d"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: a withdrawal from a chain lowers that chain's balance in the shared vault, which holds the chains' bridged user funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "ec1c9dc6c1bc43ee2c1f25dd69e25950ccb9b8098992cfb2ded419e9cafeea52"
related: []
---

## What happens

This contract is the PLONK leg of a ZK Stack DualVerifier and accepts a batch proof only if a BN254 pairing check passes. A quantum attacker who recovers the setup trapdoor can make false batch proofs pass this check, opening withdrawals that never happened.

## Evidence

- [finalPairing](https://etherscan.io/address/0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001#code) calls the BN254 pairing precompile and reverts unless it returns true.
- [Point helpers](https://etherscan.io/address/0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001#code) build the pairing inputs with the ecMul and ecAdd precompiles.

## Reviewer notes

### Mechanism

The DualVerifier routes proof type 1 to this immutable PLONK_VERIFIER. Its verification runs loadProof, initializeTranscript, verifyQuotientEvaluation, prepareQueries, prepareAggregatedCommitment and finalPairing (lines 1688-1703). Commitments are combined with ecMul/ecAdd precompiles (pointMulIntoDest line 394, pointAddIntoDest line 405, pointMulAndAddIntoDest lines 437/441), and finalPairing calls precompile 8 at line 1673, reverting on failure (1674-1679) and returning true otherwise (1705-1706). Soundness rests on the KZG setup over BN254; with the trapdoor (discrete log recoverable by a quantum computer) a forged proof satisfies the pairing. The verified batch's L2->L1 logs then authorise withdrawals from the shared L1NativeTokenVault for chains whose DualVerifier uses this leg.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Contract is not upgradeable and holds no funds itself.
- Value: proofs reach this leg through DualVerifier 0x5d5d33b1, which chain 324's diamond names; the escrow it guards ($96,733,130) is counted once, on that card, so this card keeps $0.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: value kept at $0: the escrow this leg guards is counted on its DualVerifier's card.
- 2026-12-13: whose: users (task #2283).
