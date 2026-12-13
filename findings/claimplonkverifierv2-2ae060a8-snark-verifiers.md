---
id: claimplonkverifierv2-2ae060a8-snark-verifiers
format: 2
title: INTMAX ITX claim verifier accepts BN254 proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: A forged pairing proof passes this verifier; INTMAX's admin can repoint the minter to a post-quantum
  verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ae060a830f2f6c7c1cc7d87ea7de4a8bfc707cd'
  name: ClaimPlonkVerifierV2
  project: intmax
  code: verified
  code_url: https://etherscan.io/address/0x2ae060a830f2f6c7c1cc7d87ea7de4a8bfc707cd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Build a post-quantum claim verifier and have the admin Safe repoint MinterV1V3 to it.
evidence_level: source
checks:
- id: c1
  source: '0x2ae060a830f2f6c7c1cc7d87ea7de4a8bfc707cd'
  file: contracts/verifiers/ClaimPlonkVerifierV2.sol
  line: 837
  has: let check_staticcall := staticcall(gas(), 7, folded_evals_commit, 0x60, folded_evals_commit, 0x40)
  says: Folding uses the BN254 scalar-multiplication precompile on the SRS point.
  for:
  - evidence-2
  - what
- id: c2
  source: '0x2ae060a830f2f6c7c1cc7d87ea7de4a8bfc707cd'
  file: contracts/verifiers/ClaimPlonkVerifierV2.sol
  line: 886
  has: let l_success := staticcall(gas(), 8, mPtr, 0x180, 0x00, 0x20)
  says: The final KZG check is a BN254 pairing precompile call.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: escrow-link
  call: '0x38de07d2526ae929f1903e5f109b70c50e12a8e0'
  fn: verifier()(address)
  is: '0x2AE060a830f2f6C7c1CC7D87ea7dE4a8bFc707cd'
  says: MinterV1V3's verifier getter returns this card's address.
  for:
  - notes
- id: escrow-impl
  storage: '0x38de07d2526ae929f1903e5f109b70c50e12a8e0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x9e98569942f7af96f42a8a385297156248c9a030'
  says: The minter proxy runs MinterV1V3.
  for:
  - notes
- id: escrow-token
  call: '0x38de07d2526ae929f1903e5f109b70c50e12a8e0'
  fn: token()(address)
  is: '0xe24e207c6156241cafb41d025b3b5f0677114c81'
  says: The minter pays claims in this ITX token.
  for:
  - notes
- id: escrow-balance
  call: '0xe24e207c6156241cafb41d025b3b5f0677114c81'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38de07d2526ae929f1903e5f109b70c50e12a8e0'
  is: '162063166395000000000000000'
  says: ITX held by the minter, in raw token units; ITX has no Chainlink feed in tools/tokens.json, so it prices as $0.
  for:
  - notes
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review01)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: escrow-link: the minter's verifier() is this address; it holds 162.06M ITX (escrow-balance), absent from tools/tokens.json, so 0 USD escrow, stated in notes"
  claims: "64b579430895e307989d5df0624f72e2bfca62c3a000aa5c2a6559a9c7ad1ed2"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: ITX held by the minter, in raw token units; ITX has no Chainlink feed in tools/tokens.json, so it prices as $0., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "ce00de471c574c639c94339cdfbb20eb7e0adda4d85eed5d326538c1143a29d1"
related: []
---

## What happens

This contract verifies PLONK proofs for INTMAX ITX claims using a KZG pairing check on BN254. A quantum attacker who recovers the setup trapdoor can make a false claim proof pass here.

## Evidence

- [check_pairing_kzg](https://etherscan.io/address/0x2ae060a830f2f6c7c1cc7d87ea7de4a8bfc707cd#code) decides the proof with the BN254 pairing precompile.
- [batch_verify_multi_points](https://etherscan.io/address/0x2ae060a830f2f6c7c1cc7d87ea7de4a8bfc707cd#code) folds openings against the SRS point with BN254 scalar multiplication.

## Reviewer notes

### Mechanism

Verify (line 178) runs the gnark PLONK checks. batch_verify_multi_points multiplies the SRS G1 point via precompile 7 (line 837), folds digests and quotients with point_add/point_acc_mul (lines 1218, 1280-1283), then check_pairing_kzg calls the pairing precompile 8 at line 886 and ANDs the result into STATE_SUCCESS. Whoever knows the KZG SRS trapdoor (computable from public SRS points with a quantum computer) can open commitments to any value, so any statement verifies. Per kev, MinterV1V3.claimTokens relies on this verifier to release ITX to claimed recipients.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: This contract is not upgradeable and holds no funds itself.
- Escrow: MinterV1V3.claimTokens (line 95) pays claim.amount of its own ITX balance to claim.recipient once this verifier accepts the proof; the minter holds about 162.06M ITX. ITX has no Chainlink feed in tools/tokens.json, so this prices as $0.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: basis set to escrow (was held); the minter's ~162.06M ITX is unpriced by tools/tokens.json, so usd stays 0.
- 2026-12-13: whose: users (task #2283).
