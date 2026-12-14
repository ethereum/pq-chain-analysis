---
id: update11g16verifier-dbf505b7-lottery-groth16
format: 2
title: FOOM Update11 verifier accepts Groth16 proofs a quantum attacker could forge
status: confirmed
severity: CRITICAL
justification: 'Fixed BN254 Groth16 key: setup trapdoor forges tree updates; only a new FOOM lottery deployment
  fixes it.'
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdbf505b7f76075f699efc66ab0868e6bbce4084c'
  name: Update11G16Verifier
  project: foom
  code: verified
  code_url: https://etherscan.io/address/0xdbf505b7f76075f699efc66ab0868e6bbce4084c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Deploy a new FOOM lottery whose update proofs use a hash-based post-quantum proof system with replaceable
  verifiers.
evidence_level: source
checks:
- id: c1
  source: '0xdbf505b7f76075f699efc66ab0868e6bbce4084c'
  file: src/Update11.sol
  line: 101
  has: function verifyProof(uint[2] calldata _pA, uint[2][2] calldata _pB, uint[2] calldata _pC, uint[15] calldata
    _pubSignals) public view returns (bool) {
  says: verifyProof takes Groth16 points A, B, C and 15 public signals.
  for:
  - evidence-1
  - justification
  - what
- id: c2
  source: '0xdbf505b7f76075f699efc66ab0868e6bbce4084c'
  file: src/Update11.sol
  line: 118
  has: success := staticcall(sub(gas(), 2000), 7, mIn, 96, mIn, 64)
  says: Uses the ecMul precompile (0x07) on BN254.
  for:
  - evidence-2
- id: c3
  source: '0xdbf505b7f76075f699efc66ab0868e6bbce4084c'
  file: src/Update11.sol
  line: 128
  has: success := staticcall(sub(gas(), 2000), 6, mIn, 128, pR, 64)
  says: Uses the ecAdd precompile (0x06) on BN254.
  for:
  - evidence-2
- id: c4
  source: '0xdbf505b7f76075f699efc66ab0868e6bbce4084c'
  file: src/Update11.sol
  line: 218
  has: let success := staticcall(sub(gas(), 2000), 8, _pPairing, 768, _pPairing, 0x20)
  says: Calls the BN254 pairing precompile (0x08) to accept the proof.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vk-alpha
  source: '0xdbf505b7f76075f699efc66ab0868e6bbce4084c'
  file: src/Update11.sol
  has: uint256 constant alphax  = 16428432848801857252194528405604668803277877773566238944394625302971855135431;
  line: 30
  says: Verification key alpha is a compile-time constant.
  for:
  - action
  - evidence-3
  - justification
  - what
- id: vk-delta
  source: '0xdbf505b7f76075f699efc66ab0868e6bbce4084c'
  file: src/Update11.sol
  has: uint256 constant deltax1 = 11559732032986387107991004021392285783925812861821192530917403151452391805634;
  line: 40
  says: Verification key delta is a compile-time constant.
  for:
  - evidence-3
- id: foom-link
  call: '0x239af915abcd0a5dcb8566e863088423831951f8'
  fn: update11()(address)
  is: '0xdbf505b7f76075f699efc66ab0868e6bbce4084c'
  says: FoomLottery's eleven-bet update verifier is this address
  for:
  - evidence-1
  - what
- id: foom-check
  source: '0x239af915abcd0a5dcb8566e863088423831951f8'
  file: src/FoomLottery.sol
  line: 591
  has: require(update11.verifyProof( _pA, _pB, _pC, pubdata), "Invalid update proof");
  says: FoomLottery.reveal requires this verifier's proof for an eleven-bet queue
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
  note: "tools/verify_card.py, another model, from --prepare: foom-link: FoomLottery.update11() is this address; reveal stores the root collect() pays against, and _withdraw pays FOOM from the lottery's own balance (line 760): escrow, 0 USD"
  claims: "456dccad0f9b28a2b7926988f813a4a40f033954c79321ed995658ff3c4843ec"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: after the proof checks, reveal stores the new root that collect() later pays winning leaves against, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "49d3ccadf33fa7088b44fe3c76ccfd8c92fe27f6ea79f2d745b508fe534329d7"
related: []
---

## What happens

This contract checks Groth16 proofs of FOOM lottery tree updates for 11 queued bets, using a BN254 pairing check against hard-coded verification-key constants. A quantum attacker who recovers the setup trapdoor can forge update proofs it accepts, letting winning leaves into the lottery tree.

## Evidence

- [verifyProof](https://etherscan.io/address/0xdbf505b7f76075f699efc66ab0868e6bbce4084c#code) takes proof points A, B, C and 15 public signals.
- [verifyProof](https://etherscan.io/address/0xdbf505b7f76075f699efc66ab0868e6bbce4084c#code) folds signals with the ecMul and ecAdd precompiles and calls the pairing precompile 0x08.
- The [verification key](https://etherscan.io/address/0xdbf505b7f76075f699efc66ab0868e6bbce4084c#code) (alpha, beta, gamma, delta) is stored as constants in the code.

## Reviewer notes

### Mechanism

Update11G16Verifier.verifyProof (line 101) range-checks the 15 public signals (lines 228-256). It then builds vk_x from the IC constants via g1_mulAccC, which uses ecMul precompile 7 (line 118) and ecAdd precompile 6 (line 128). It writes -A, B, alpha1, beta2, vk_x, gamma2, C and delta2 and calls pairing precompile 8 (line 218), returning success AND the result. The key constants (lines 30-43) are compiled in, so nothing can change them. FoomLottery.reveal calls this verifier for 11-bet queues and stores _newRoot when it returns true. Knowing the trusted-setup trapdoor, which a quantum attacker could derive from the BN254 key, lets the attacker produce accepted proofs for false tree updates.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The contract is not a proxy and has no owner or admin.
- Ruled out: The verifier itself holds no funds.
- Value: the escrow is FoomLottery's own pot (pot-eth, pot-foom), which a forged winning leaf eventually collects through collect(); FOOM is not priced by tools/tokens.json, so usd stays 0 though the basis is escrow. The same pot backs every FOOM verifier card (withdraw, update1/3/5/11): not additive across them.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: basis changed held to escrow (active link to FoomLottery.reveal added, pot balances recorded; FOOM unpriced so usd stays 0; not additive with the other FOOM verifier cards' same pot).
- 2026-12-12: value.whose set to users and backed by the source line where a winning leaf collects the lottery pot (task #2225).
