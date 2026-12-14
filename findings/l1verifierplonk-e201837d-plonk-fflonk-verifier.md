---
id: l1verifierplonk-e201837d-plonk-fflonk-verifier
format: 2
title: ZKsync L1VerifierPlonk accepts BN254 PLONK proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Proof soundness rests on the BN254 pairing; ZKsync governance can repoint chains to a new verifier,
  so MEDIUM.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe201837d151e5ac33af3305f287ad6f6a7dfccd7'
  name: L1VerifierPlonk
  project: zksync
  code: verified
  code_url: https://etherscan.io/address/0xe201837d151e5ac33af3305f287ad6f6a7dfccd7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Replace the BN254 PLONK wrapper with a hash-based STARK/FRI verifier and repoint chains to it via governance.
evidence_level: source
checks:
- id: c1
  source: '0xe201837d151e5ac33af3305f287ad6f6a7dfccd7'
  file: contracts/state-transition/verifiers/L1VerifierPlonk.sol
  line: 394
  has: if iszero(staticcall(gas(), 7, 0, 0x60, dest, 0x40)) {
  says: Scalar multiplication uses the BN254 ecMul precompile.
  for:
  - justification
- id: c5
  source: '0xe201837d151e5ac33af3305f287ad6f6a7dfccd7'
  file: contracts/state-transition/verifiers/L1VerifierPlonk.sol
  line: 437
  has: let success := staticcall(gas(), 7, 0, 0x60, 0, 0x40)
  says: pointMulAndAddIntoDest calls the ecMul precompile.
  for:
  - evidence-2
  - what
- id: c6
  source: '0xe201837d151e5ac33af3305f287ad6f6a7dfccd7'
  file: contracts/state-transition/verifiers/L1VerifierPlonk.sol
  line: 441
  has: success := and(success, staticcall(gas(), 6, 0x00, 0x80, dest, 0x40))
  says: pointMulAndAddIntoDest calls the ecAdd precompile.
  for:
  - evidence-2
- id: c7
  source: '0xe201837d151e5ac33af3305f287ad6f6a7dfccd7'
  file: contracts/state-transition/verifiers/L1VerifierPlonk.sol
  line: 1673
  has: let success := staticcall(gas(), 8, 0, 0x180, 0x00, 0x20)
  says: finalPairing checks the proof with the BN254 pairing precompile.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: escrow-dual
  call: '0xd231e2fd0dec5993fceae3e504930631876e8c63'
  fn: getVerifier()(address)
  is: '0x4d335c5c08fec91a39965351abb6e315ad2e9ff3'
  says: Chain 51888's diamond names the DualVerifier that routes proofs to this leg.
  for:
  - notes
- id: escrow-leg
  call: '0x4d335c5c08fec91a39965351abb6e315ad2e9ff3'
  fn: PLONK_VERIFIER()(address)
  is: '0xe201837d151e5ac33af3305f287ad6f6a7dfccd7'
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
  claims: "a39d2c5700762ac225917604c4368e5c2f9ada92e1dccf977c3d0a6f4f50ba87"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: a withdrawal from a chain lowers that chain's balance in the shared vault, which holds the chains' bridged user funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "4f9ed13584afa8b1586c45bdbb8eceff7a70275c4341fdb50608711f9f68728c"
related: []
---

## What happens

This contract checks PLONK proofs over BN254 for ZK Stack batches and accepts a proof when the final pairing check passes. With the setup trapdoor, a quantum attacker can build a proof of a false batch that passes this check.

## Evidence

- [finalPairing](https://etherscan.io/address/0xe201837d151e5ac33af3305f287ad6f6a7dfccd7#code) decides validity with the BN254 pairing precompile.
- [pointMulAndAddIntoDest](https://etherscan.io/address/0xe201837d151e5ac33af3305f287ad6f6a7dfccd7#code) combines proof points with the ecMul and ecAdd precompiles.

## Reviewer notes

### Mechanism

The verifier body runs loadProof, initializeTranscript, verifyQuotientEvaluation, prepareQueries, prepareAggregatedCommitment, then finalPairing (lines 1688-1703). Commitments are combined with ecMul (precompile 7, line 394/437) and ecAdd (precompile 6, lines 405, 416, 427, 441). finalPairing calls precompile 8 at line 1673 against fixed G2 setup elements and reverts on failure; otherwise it returns true (line 1705). The trapdoor of the BN254 setup lets a prover satisfy this pairing for false statements. Per kev's finding, this is the PLONK leg of DualVerifier 0x4d335c5c used by chain 51888; ZKsync governance can swap the verifier through a protocol upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Contract is not upgradeable and has no admin.
- Ruled out: Holds no funds itself; exposure is through the shared L1 vault.
- Value: proofs reach this leg through DualVerifier 0x4d335c5c, which chain 51888's diamond names; the escrow it guards ($274) is counted once, on that card, so this card keeps $0.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: value kept at $0: the escrow this leg guards is counted on its DualVerifier's card.
- 2026-12-13: whose: users (task #2283).
