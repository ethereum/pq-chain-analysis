---
id: update5g16verifier-ad61d88f-lottery-groth16
format: 2
title: FOOM Update5 verifier accepts Groth16 proofs a quantum attacker could forge
status: confirmed
severity: CRITICAL
justification: Hard-coded BN254 setup; its trapdoor forges lottery tree updates. Only a new deployment by the FOOM
  team fixes it.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad61d88f29dd1c598dd683ad69375cdf45fbf769'
  name: Update5G16Verifier
  project: foom
  code: verified
  code_url: https://etherscan.io/address/0xad61d88f29dd1c598dd683ad69375cdf45fbf769#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Deploy a new lottery whose update proofs use a hash-based post-quantum proof system and replaceable verifiers.
evidence_level: source
checks:
- id: c1
  source: '0xad61d88f29dd1c598dd683ad69375cdf45fbf769'
  file: src/Update5.sol
  line: 83
  has: function verifyProof(uint[2] calldata _pA, uint[2][2] calldata _pB, uint[2] calldata _pC, uint[9] calldata
    _pubSignals) public view returns (bool) {
  says: verifyProof takes a Groth16 proof and nine public signals.
  for:
  - evidence-1
  - what
- id: c2
  source: '0xad61d88f29dd1c598dd683ad69375cdf45fbf769'
  file: src/Update5.sol
  line: 100
  has: success := staticcall(sub(gas(), 2000), 7, mIn, 96, mIn, 64)
  says: vk_x uses the ecMul precompile 7.
  for:
  - evidence-2
- id: c3
  source: '0xad61d88f29dd1c598dd683ad69375cdf45fbf769'
  file: src/Update5.sol
  line: 110
  has: success := staticcall(sub(gas(), 2000), 6, mIn, 128, pR, 64)
  says: vk_x uses the ecAdd precompile 6.
  for:
  - evidence-2
- id: c4
  source: '0xad61d88f29dd1c598dd683ad69375cdf45fbf769'
  file: src/Update5.sol
  line: 188
  has: let success := staticcall(sub(gas(), 2000), 8, _pPairing, 768, _pPairing, 0x20)
  says: The result comes from the BN254 pairing precompile 8.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: vk-alpha
  source: '0xad61d88f29dd1c598dd683ad69375cdf45fbf769'
  file: src/Update5.sol
  has: uint256 constant alphax  = 16428432848801857252194528405604668803277877773566238944394625302971855135431;
  line: 30
  says: The verification key alpha is a compile-time constant.
  for:
  - evidence-3
  - justification
  - what
- id: vk-delta
  source: '0xad61d88f29dd1c598dd683ad69375cdf45fbf769'
  file: src/Update5.sol
  has: uint256 constant deltax1 = 11559732032986387107991004021392285783925812861821192530917403151452391805634;
  line: 40
  says: The verification key delta is a compile-time constant.
  for:
  - evidence-3
- id: foom-link
  call: '0x239af915abcd0a5dcb8566e863088423831951f8'
  fn: update5()(address)
  is: '0xad61d88f29dd1c598dd683ad69375cdf45fbf769'
  says: FoomLottery's five-bet update verifier is this address
  for:
  - evidence-1
  - what
- id: foom-check
  source: '0x239af915abcd0a5dcb8566e863088423831951f8'
  file: src/FoomLottery.sol
  line: 577
  has: require(update5.verifyProof( _pA, _pB, _pC, pubdata), "Invalid update proof");
  says: FoomLottery.reveal requires this verifier's proof for a five-bet queue
  for:
  - evidence-1
  - what
- id: foom-store
  source: '0x239af915abcd0a5dcb8566e863088423831951f8'
  file: src/FoomLottery.sol
  lines:
  - 661
  - 662
  has: roots[_newRoot]=D.nextIndex;
  says: after the proof checks, reveal stores the new root that collect() later pays winning leaves against
  for:
  - what
  - whose
- id: pot-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x239af915abcd0a5dcb8566e863088423831951f8'
  is: '0'
  says: FoomLottery's ETH balance at the block
  for:
  - notes
- id: pot-foom
  call: '0xd0d56273290d339aaf1417d9bfa1bb8cfe8a0933'
  fn: balanceOf(address)(uint256)
  args:
  - '0x239af915abcd0a5dcb8566e863088423831951f8'
  is: '15318394467147939628'
  says: FOOM held by FoomLottery at the block, in raw token units (18 decimals), the pot a forged update's winning leaf collects from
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
  who: Review02 (registry review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: HIGH
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: foom-link: FoomLottery.update5() is this address; reveal stores the root collect() pays against, and _withdraw pays FOOM from the lottery's own balance (line 760): escrow, 0 USD"
  claims: "0e06cd224a762cdc28c5538901a1fddaaee9383d583fadc33b7f9c64106ea1e4"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: after the proof checks, reveal stores the new root that collect() later pays winning leaves against, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "b7d65bedeb8002dc4d0d9b4a75fad7256e00e2b22fbce2d863963a01ad0f0798"
related: []
---

## What happens

This contract checks Groth16 proofs for FOOM lottery tree updates with a BN254 pairing against a hard-coded verification key. A quantum attacker who recovers the setup trapdoor can make false update proofs pass, letting forged winning leaves into the tree.

## Evidence

- [verifyProof](https://etherscan.io/address/0xad61d88f29dd1c598dd683ad69375cdf45fbf769#code) takes nine public signals and returns the result of a BN254 pairing check.
- [verifyProof](https://etherscan.io/address/0xad61d88f29dd1c598dd683ad69375cdf45fbf769#code) folds the signals into vk_x with the ecMul and ecAdd precompiles.
- The [verification key](https://etherscan.io/address/0xad61d88f29dd1c598dd683ad69375cdf45fbf769#code) is compiled in as constants, so it does not change.

## Reviewer notes

### Mechanism

Update5G16Verifier.verifyProof (line 83) range-checks the nine public signals (lines 198-214). It builds vk_x from IC0..IC9 via g1_mulAccC, using precompile 7 (line 100) and precompile 6 (line 110). It then calls the pairing precompile 8 (line 188) on -A,B / alpha,beta / vk_x,gamma / C,delta. The constants are hard-coded at lines 30-74. FoomLottery calls this contract from reveal() when the queue size selects N=5, and stores the new root only if verifyProof returns true. With the setup trapdoor, which is the discrete log of the CRS elements, a quantum attacker can produce A,B,C for any public signals. The reviewer should note that gamma2 (lines 36-39) and delta2 (lines 40-43) are identical constants in this key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not a proxy; the code holds no funds and has no owner.
- Value: the escrow is FoomLottery's own pot (pot-eth, pot-foom), which a forged winning leaf eventually collects through collect(); FOOM is not priced by tools/tokens.json, so usd stays 0 though the basis is escrow. The same pot backs every FOOM verifier card (withdraw, update1/3/5/11): not additive across them.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: basis changed held to escrow (active link to FoomLottery.reveal added, pot balances recorded; FOOM unpriced so usd stays 0; not additive with the other FOOM verifier cards' same pot).
- 2026-12-12: value.whose set to users and backed by the source line where a winning leaf collects the lottery pot (task #2225).
