---
id: withdrawg16verifier-c043865f-lottery-groth16
format: 2
title: FOOM withdraw verifier accepts Groth16 proofs a quantum attacker could forge
status: confirmed
severity: CRITICAL
justification: Lottery payouts rest on a fixed BN254 Groth16 key; the code has no upgrade path, so only a new deployment
  fixes it.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc043865fb4d542e2bc5ed5ed9a2f0939965671a6'
  name: WithdrawG16Verifier
  project: foom
  code: verified
  code_url: https://etherscan.io/address/0xc043865fb4d542e2bc5ed5ed9a2f0939965671a6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Deploy a new lottery whose withdraw proofs use a hash-based proof system and whose verifiers can be replaced.
evidence_level: source
checks:
- id: c1
  source: '0xc043865fb4d542e2bc5ed5ed9a2f0939965671a6'
  file: src/Withdraw.sol
  line: 77
  has: function verifyProof(uint[2] calldata _pA, uint[2][2] calldata _pB, uint[2] calldata _pC, uint[7] calldata
    _pubSignals) public view returns (bool) {
  says: verifyProof entry point taking a Groth16 proof and 7 public signals.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c4
  source: '0xc043865fb4d542e2bc5ed5ed9a2f0939965671a6'
  file: src/Withdraw.sol
  line: 178
  has: let success := staticcall(sub(gas(), 2000), 8, _pPairing, 768, _pPairing, 0x20)
  says: Pairing check through the BN254 precompile 0x08.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vk-const
  source: '0xc043865fb4d542e2bc5ed5ed9a2f0939965671a6'
  file: src/Withdraw.sol
  has: uint256 constant alphax
  line: 30
  says: Verification key alpha is a hard-coded constant.
  for:
  - evidence-3
  - what
- id: foom-link
  call: '0x239af915abcd0a5dcb8566e863088423831951f8'
  fn: withdraw()(address)
  is: '0xc043865fb4d542e2bc5ed5ed9a2f0939965671a6'
  says: FoomLottery's withdraw verifier is this address
  for:
  - evidence-1
  - what
- id: foom-check
  source: '0x239af915abcd0a5dcb8566e863088423831951f8'
  file: src/FoomLottery.sol
  line: 407
  has: require(withdraw.verifyProof( _pA, _pB, _pC, [ _root, _nullifierHash, _rewardbits, uint(uint160(_recipient)), uint(uint160(_relayer)), _fee, _refund ]), "Invalid withdraw proof");
  says: FoomLottery.collect requires this verifier's proof
  for:
  - evidence-1
  - what
- id: foom-pay
  source: '0x239af915abcd0a5dcb8566e863088423831951f8'
  file: src/FoomLottery.sol
  line: 428
  has: _withdraw(_recipient,reward - _fee);
  says: after the proof check, collect pays the reward in FOOM from FoomLottery's own balance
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
  says: FOOM held by FoomLottery at the block, in raw token units (18 decimals), the pot a forged withdraw proof pays from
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
  note: "tools/verify_card.py, another model, from --prepare: foom-link: FoomLottery.withdraw() is this address; collect pays via _withdraw, a token.transfer from the lottery's own FOOM (lines 428, 760): escrow, 0 USD"
  claims: "afa6cfdf1207b910b53bfaad10b0fffd56004332bfefa0a7a6c6117c47efd677"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: after the proof check, collect pays the reward in FOOM from FoomLottery's own balance, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "743db84792ed632b1d4896ed6f4c92cf8232804670137576865da49d4629b76a"
related: []
---

## What happens

This contract checks the Groth16 withdraw proofs that FOOM's lottery relies on before it pays out FOOM. It accepts a proof when a BN254 pairing check against hard-coded key constants passes. With the setup trapdoor, a quantum attacker forges proofs that pass this check.

## Evidence

- [verifyProof](https://etherscan.io/address/0xc043865fb4d542e2bc5ed5ed9a2f0939965671a6#code) takes proof points A, B, C and seven public signals.
- [checkPairing](https://etherscan.io/address/0xc043865fb4d542e2bc5ed5ed9a2f0939965671a6#code) calls the BN254 pairing precompile 0x08 and returns its result.
- [The verification key](https://etherscan.io/address/0xc043865fb4d542e2bc5ed5ed9a2f0939965671a6#code) is stored as compile-time constants.

## Reviewer notes

### Mechanism

verifyProof (line 77) range-checks the seven public signals (lines 188-200). It folds them into vk_x through g1_mulAccC, which uses ecMul (precompile 7, line 94) and ecAdd (precompile 6, line 104). It then builds the pairing input from -A, B, alpha, beta, vk_x, gamma, C and delta, using the constants at lines 30-43, and calls precompile 8 at line 178. It returns the result. According to kev, FoomLottery.collect() calls this verifier through an immutable address and pays FOOM when the check passes. Anyone holding the BN254 setup trapdoor, which a quantum computer can recover, can make proofs of false withdraw statements verify.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Contract holds no funds itself
- Ruled out: No proxy or owner on the verifier
- Value: the escrow is FoomLottery's own pot (pot-eth, pot-foom), which a forged withdraw proof pays out through collect(); FOOM is not priced by tools/tokens.json, so usd stays 0 though the basis is escrow. The same pot backs every FOOM verifier card (withdraw, update1/3/5/11): not additive across them.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: basis changed held to escrow (active link to FoomLottery.collect added, pot balances recorded; FOOM unpriced so usd stays 0; not additive with the other FOOM verifier cards' same pot).
- 2026-12-12: value.whose set to users and backed by the source line where collect pays the winner from the lottery pot (task #2225).
