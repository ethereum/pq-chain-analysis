---
id: spendverifier-5745a35b-proof-of-burn-groth16
format: 2
title: WORM BETH spend verifier accepts Groth16 proofs a quantum attacker could forge
status: confirmed
severity: HIGH
justification: "Forged proofs mint BETH that dilutes every holder; the key is hard-coded, so only a new WORM deployment fixes it."
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5745a35b9c5938b2307f0287f45df5743a9d02e6'
  name: SpendVerifier
  project: worm
  code: verified
  code_url: https://etherscan.io/address/0x5745a35b9c5938b2307f0287f45df5743a9d02e6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Deploy a new BETH with a hash-based (STARK/FRI or WHIR) spend verifier and move holders and pools to it
evidence_level: source
checks:
- id: c1
  source: '0x5745a35b9c5938b2307f0287f45df5743a9d02e6'
  file: src/SpendVerifier.sol
  line: 62
  has: function verifyProof(
  says: verifyProof entry point
  for:
  - what
- id: c2
  source: '0x5745a35b9c5938b2307f0287f45df5743a9d02e6'
  file: src/SpendVerifier.sol
  line: 153
  has: let success := staticcall(sub(gas(), 2000), 8, _pPairing, 768, _pPairing, 0x20)
  says: Groth16 check via the BN254 pairing precompile
  for:
  - evidence-1
  - justification
  - what
- id: vk
  source: '0x5745a35b9c5938b2307f0287f45df5743a9d02e6'
  file: src/SpendVerifier.sol
  has: uint256 constant deltax1 =
  line: 45
  says: The verifying key is hard-coded as constants
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setup
  source: '0x5745a35b9c5938b2307f0287f45df5743a9d02e6'
  file: src/SpendVerifier.sol
  has: https://github.com/worm-privacy/trusted-setup/releases/tag/final
  line: 22
  says: Parameters come from the WORM trusted setup
  for:
  - evidence-3
  - what
- id: beth-link
  call: '0x5624344235607940d4d4ee76bf8817d403eb9cf8'
  fn: spendVerifier()(address)
  is: '0x5745a35b9c5938b2307f0287f45df5743a9d02e6'
  says: BETH's spend verifier is this address
  for:
  - evidence-1
  - what
- id: beth-check
  source: '0x5624344235607940d4d4ee76bf8817d403eb9cf8'
  file: src/BETH.sol
  line: 290
  has: spendVerifier.verifyProof(_spendParams.pA, _spendParams.pB, _spendParams.pC, [commitment]), "Invalid proof!"
  says: BETH's spendCoin requires this verifier's proof
  for:
  - evidence-1
  - what
- id: beth-mint
  source: '0x5624344235607940d4d4ee76bf8817d403eb9cf8'
  file: src/BETH.sol
  line: 299
  has: _mint(owner, revealedAmountAfterFee);
  says: after the proof check, spendCoin mints new BETH to the coin's owner
  for:
  - what
  - whose
- id: beth-supply
  call: '0x5624344235607940d4d4ee76bf8817d403eb9cf8'
  fn: totalSupply()(uint256)
  is: '80736329048278851299'
  says: BETH supply at the block, in raw token units (18 decimals)
  for:
  - notes
- id: no-reserve
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/18f308f2abcf81e2bc57ba744395746c21e5707c/beth-redemption/README.md'
  says: no contract was found that holds ETH or tokens and pays them out for BETH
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
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: beth-link: BETH.spendVerifier() is this address; spendCoin mints new BETH (_mint, BETH.sol 299), so 0 USD held"
  claims: "d819c12019fa3f10431cd5cb2545a0380267cbca19cafbf67335df06fafc79d8"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: after the proof check, spendCoin mints new BETH to the coin's owner, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "f9502c3b19af9e8743abdd047ec4758c81c53acae49f5e3ce6433ab1e7d1c7f3"
related: []
---

## What happens

This verifier checks Groth16 proofs for BETH spends against a hard-coded verifying key using the BN254 pairing precompile. A quantum attacker who recovers the trusted-setup trapdoor can make proofs that verify for any statement, letting BETH mint coins that were never burned.

## Evidence

- [verifyProof](https://etherscan.io/address/0x5745a35b9c5938b2307f0287f45df5743a9d02e6#code) returns the result of a BN254 pairing check (precompile 8).
- The [verifying key](https://etherscan.io/address/0x5745a35b9c5938b2307f0287f45df5743a9d02e6#code) is stored as compile-time constants, and the contract has no function that changes it.
- The [parameters](https://etherscan.io/address/0x5745a35b9c5938b2307f0287f45df5743a9d02e6#code) come from the WORM trusted-setup ceremony.

## Reviewer notes

### Mechanism

BETH.spendCoin calls spendVerifier.verifyProof(pA, pB, pC, [commitment]). In SpendVerifier.verifyProof (line 62), checkField checks the single public signal (line 163). checkPairing then builds vk_x = IC0 + s*IC1 using ecMul and ecAdd (lines 84 and 94). It runs the Groth16 pairing check against the constant alpha, beta, gamma and delta (lines 35-48) with staticcall to precompile 8 (line 153). The function returns that result (lines 155-169). Anyone who knows the setup trapdoor (toxic waste), which a CRQC can recover from the key through discrete logs, can forge A, B and C for any commitment. The key is a set of constants, and BETH holds the verifier as immutable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The verifier itself holds no funds
- Ruled out: No upgrade path or admin on the verifier
- Ruled out: a forged proof mints new BETH (beth-mint) rather than releasing a pot the contract already holds, and that is not the permit AGENTS.md's market-cap basis names, so the card stays $0 held; BETH's supply at the block is recorded (beth-supply) and BETH is not priced by tools/tokens.json.
- Rated HIGH (step 3, the census on #7302): a forged proof makes new BETH and releases no pooled value. Of the 22 contracts that BETH ever reached, none was found to pay out a reserve for it, and the four without source hold almost nothing (no-reserve). WORM's staking contract shares out small rewards, but only in BETH itself.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: re-checked for an escrow or market-cap value; kept $0 held, a mint has no pot and does not fit market-cap (active link to BETH.spendCoin added; BETH supply recorded, unpriced).
- 2026-12-12: value.whose set to users and backed by the source line that mints BETH to the coin's owner (task #2225).
- 2027-01-01: CRITICAL to HIGH, step 3: a forged proof mints new BETH and releases no pooled value (#7302).
