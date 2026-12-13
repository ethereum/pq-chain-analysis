---
id: honkverifier-09ae3b03-honk-verifier
format: 2
title: Aztec HonkVerifier accepts BN254 KZG proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Proofs rest on a BN254 trusted setup a CRQC can break; only Aztec Governance can fix it, via a new
  rollup version.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09ae3b0362bcce6e447ce4130c4963630b5a67db'
  name: HonkVerifier
  project: aztec
  code: verified
  code_url: https://etherscan.io/address/0x09ae3b0362bcce6e447ce4130c4963630b5a67db#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: escrow
activity:
  txs_90d: 18990
impact: funds-loss
action: Deploy and register a rollup version whose epoch proofs are checked by a hash-based verifier.
evidence_level: source
checks:
- id: c1
  source: '0x09ae3b0362bcce6e447ce4130c4963630b5a67db'
  file: script/deploy/HonkVerifier.sol
  line: 4966
  has: staticcall(gas(), 7, G1_LOCATION, 0x60, ACCUMULATOR_2, 0x40)
  says: VK point scaled with BN254 ecMul precompile (0x07)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0x09ae3b0362bcce6e447ce4130c4963630b5a67db'
  file: script/deploy/HonkVerifier.sol
  line: 4970
  has: staticcall(gas(), 6, ACCUMULATOR, 0x80, ACCUMULATOR, 0x40)
  says: Accumulator updated with BN254 ecAdd precompile (0x06)
  for:
  - evidence-2
  - justification
  - what
- id: c3
  source: '0x09ae3b0362bcce6e447ce4130c4963630b5a67db'
  file: script/deploy/HonkVerifier.sol
  line: 4978
  has: staticcall(gas(), 7, G1_LOCATION, 0x60, ACCUMULATOR_2, 0x40)
  says: Second VK point scaled with ecMul
  for:
  - what
- id: c4
  source: '0x09ae3b0362bcce6e447ce4130c4963630b5a67db'
  file: script/deploy/HonkVerifier.sol
  line: 4982
  has: staticcall(gas(), 6, ACCUMULATOR, 0x80, ACCUMULATOR, 0x40)
  says: Second accumulation with ecAdd
  for:
  - what
- id: escrow-link
  call: '0xe37a2663cc9c119ba41572c40fab0bbb23a5402f'
  fn: getEpochProofVerifier()(address)
  is: '0x09ae3B0362bCce6E447ce4130c4963630b5a67db'
  says: Rollup v3's epoch-proof verifier getter returns this card's address.
  for:
  - notes
- id: escrow-portal
  call: '0xe37a2663cc9c119ba41572c40fab0bbb23a5402f'
  fn: getFeeAssetPortal()(address)
  is: '0x534361be805CA30Bdb6404eC5E6cDAFFB3E9f3b3'
  says: Rollup v3's fee-asset portal, which releases the AZTEC fee token on a proven epoch.
  for:
  - notes
  - whose
- id: escrow-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x534361be805CA30Bdb6404eC5E6cDAFFB3E9f3b3'
  is: '0'
  says: The fee portal holds no ETH.
  for:
  - notes
- id: escrow-balance-aztec
  call: '0xa27ec0006e59f245217ff08cd52a7e8b169e62d2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x534361be805CA30Bdb6404eC5E6cDAFFB3E9f3b3'
  is: '23098217377439019832368'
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
  note: "tools/verify_card.py, another model, from --prepare: escrow-link: rollup v3's getEpochProofVerifier() is this address; fee portal holds 23,098 AZTEC, unpriced in tools/tokens.json, so 0 USD escrow, stated in notes"
  claims: "aa77ab8f12abec76727f7b208882083c24705ddc0414cb922e4039bfdb9155ba"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=operator holds: Rollup v3's fee-asset portal, which releases the AZTEC fee token on a proven epoch., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "3d0cd917d20369b9b6190c495d5ad3707734ccbc5db17995c076692bc7033209"
related: []
---

## What happens

This contract checks Aztec rollup epoch proofs by combining verification-key points with the BN254 elliptic-curve precompiles. A quantum attacker who recovers the setup trapdoor could make a false epoch proof pass.

## Evidence

- [Verifier code](https://etherscan.io/address/0x09ae3b0362bcce6e447ce4130c4963630b5a67db#code) multiplies verification-key points with the BN254 scalar-multiplication precompile.
- [Verifier code](https://etherscan.io/address/0x09ae3b0362bcce6e447ce4130c4963630b5a67db#code) adds the results into the batch accumulator with the BN254 point-addition precompile.

## Reviewer notes

### Mechanism

Rollup v3's EpochProofLib calls epochProofVerifier.verify(proof, publicInputs) on this HonkVerifier. Inside the assembly verifier, after the Shplemini batching scalars are computed, loadVk() loads the fixed verification key. Each VK commitment (sigma_1..4, id_1..4, ...) is multiplied by its batch scalar via staticcall to precompile 7 (lines 4966, 4978, 4990, 5002) and added to the accumulator via precompile 6 (lines 4970, 4982, 4994, 5006). Per kev's finding, the result then goes to a single BN254 pairing check against the fixed SRS G2 point. Recovering the KZG trapdoor lets an attacker open commitments to false values. Through the escape hatch, a bonded proposer needs no attestations, so a forged proof alone could finalize invented withdrawals from the portals.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Verifier is immutable in the rollup; no setter
- Ruled out: Rollup's own AZTEC and validator stake not reachable via forged proof
- Escrow: a forged epoch proof releases portal funds; the identifiable portal is the FeeJuicePortal (~23,098 AZTEC). AZTEC has no Chainlink feed in tools/tokens.json, so this prices as $0; other, per-token user portals exist but are not enumerated here.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: basis set to escrow (was held); the fee portal's ~23,098 AZTEC is unpriced by tools/tokens.json, so usd stays 0.
- 2026-12-13: whose: operator (task #2283).
