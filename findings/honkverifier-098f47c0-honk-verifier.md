---
id: honkverifier-098f47c0-honk-verifier
format: 2
title: Aztec rollup v2 HonkVerifier accepts BN254 proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Its BN254 KZG check falls to a recovered setup trapdoor; only Aztec Governance can fix it, via a
  new rollup version.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x098f47c00f4df22a8030746eb11378236c24b4bc'
  name: HonkVerifier
  project: aztec
  code: verified
  code_url: https://etherscan.io/address/0x098f47c00f4df22a8030746eb11378236c24b4bc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: escrow
activity:
  txs_90d: 75201
impact: funds-loss
action: Deploy and register a rollup version whose epoch proofs are checked by a hash-based verifier, then move
  portals to it.
evidence_level: source
checks:
- id: c1
  source: '0x098f47c00f4df22a8030746eb11378236c24b4bc'
  file: script/deploy/HonkVerifier.sol
  line: 4914
  has: staticcall(gas(), 7, G1_LOCATION, 0x60, ACCUMULATOR_2, 0x40)
  says: BN254 ecMul precompile call on a verification-key point.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0x098f47c00f4df22a8030746eb11378236c24b4bc'
  file: script/deploy/HonkVerifier.sol
  line: 4918
  has: staticcall(gas(), 6, ACCUMULATOR, 0x80, ACCUMULATOR, 0x40)
  says: BN254 ecAdd precompile call into the accumulator.
  for:
  - evidence-2
  - justification
  - what
- id: c3
  source: '0x098f47c00f4df22a8030746eb11378236c24b4bc'
  file: script/deploy/HonkVerifier.sol
  line: 4926
  has: staticcall(gas(), 7, G1_LOCATION, 0x60, ACCUMULATOR_2, 0x40)
  says: A further BN254 ecMul call on a verification-key point.
  for:
  - evidence-1
- id: c4
  source: '0x098f47c00f4df22a8030746eb11378236c24b4bc'
  file: script/deploy/HonkVerifier.sol
  line: 4930
  has: staticcall(gas(), 6, ACCUMULATOR, 0x80, ACCUMULATOR, 0x40)
  says: A further BN254 ecAdd accumulation.
  for:
  - evidence-2
- id: code
  code: '0x098f47c00f4df22a8030746eb11378236c24b4bc'
  is: contract
  bytes: 16996
  says: The address holds deployed contract code.
  for:
  - what
- id: escrow-link
  call: '0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34'
  fn: getEpochProofVerifier()(address)
  is: '0x098f47c00F4df22a8030746Eb11378236C24b4bC'
  says: Rollup v2's epoch-proof verifier getter returns this card's address.
  for:
  - notes
- id: escrow-portal
  call: '0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34'
  fn: getFeeAssetPortal()(address)
  is: '0xaf73Dd51D1eb8a079BB097f39c832cDD00ac691c'
  says: Rollup v2's fee-asset portal, which releases the AZTEC fee token on a proven epoch.
  for:
  - notes
  - whose
- id: escrow-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaf73Dd51D1eb8a079BB097f39c832cDD00ac691c'
  is: '0'
  says: The fee portal holds no ETH.
  for:
  - notes
- id: escrow-balance-aztec
  call: '0xa27ec0006e59f245217ff08cd52a7e8b169e62d2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaf73Dd51D1eb8a079BB097f39c832cDD00ac691c'
  is: '181586477790467171788300'
  says: AZTEC held by the fee portal, in raw token units; AZTEC has no Chainlink feed in tools/tokens.json, so it prices as $0.
  for:
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review00 (verified source of the three verifiers and their rollups; Registry, GSE and portal reads; Xatu
    activity)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: escrow-link: rollup v2's getEpochProofVerifier() is this address; fee portal holds 181,586 AZTEC, unpriced in tools/tokens.json, so 0 USD escrow, stated in notes"
  claims: "c8fdab744bd0a369e97e90a72367fd4bc4ddd6112f26325215862de19c423ac6"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=operator holds: Rollup v2's fee-asset portal, which releases the AZTEC fee token on a proven epoch., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "abfab9df70c1338a325697eb5c11311d21f33a5950bc619ea14cc1f220a4449c"
related: []
---

## What happens

This contract checks UltraHonk epoch proofs for Aztec rollup v2 with BN254 curve operations. A quantum attacker who recovers the setup trapdoor could make a false epoch proof pass and release portal funds.

## Evidence

- [Verifier](https://etherscan.io/address/0x098f47c00f4df22a8030746eb11378236c24b4bc#code) multiplies verification-key points by proof-derived scalars with the BN254 scalar-multiplication precompile (address 7).
- [Verifier](https://etherscan.io/address/0x098f47c00f4df22a8030746eb11378236c24b4bc#code) accumulates those points with the BN254 point-addition precompile (address 6).

## Reviewer notes

### Mechanism

Rollup v2 submitEpochRootProof -> EpochProofLib (line 441) requires epochProofVerifier.verify(proof, publicInputs). That verifier is this HonkVerifier, which is immutable and set in the rollup constructor. verify (line 1512) runs the Shplemini batch opening: it accumulates VK commitments via ecMul (precompile 7) and ecAdd (precompile 6) at lines 4914-4954 and onward, then checks one BN254 pairing (line 5654) against the fixed SRS G2 point. Recovering the KZG trapdoor lets an attacker forge an opening. During the escape hatch, a bonded designated proposer needs no attestations, so a forged proof finalizes invented L2-to-L1 withdrawals from v2 portals and the FeeJuicePortal.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Validator stake and rollup-held rewards are not reachable by a forged proof.
- Escrow: a forged epoch proof releases portal funds; the identifiable portal is the FeeJuicePortal (~181,586 AZTEC). AZTEC has no Chainlink feed in tools/tokens.json, so this prices as $0; other, per-token user portals exist but are not enumerated here.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: basis set to escrow (was held); the fee portal's ~181,586 AZTEC is unpriced by tools/tokens.json, so usd stays 0.
- 2026-12-13: whose: operator (task #2283).
