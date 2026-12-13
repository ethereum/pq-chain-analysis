---
id: honkverifier-14dacd53-honk-verifier
format: 2
title: Payy rollup verifier accepts pairing proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Forged KZG proofs pass one rollup gate; MEDIUM since Payy's owner Safe can swap in a post-quantum
  verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14dacd534ddc676601b27f41eb541a7951524a2f'
  name: HonkVerifier
  project: payy
  code: verified
  code_url: https://etherscan.io/address/0x14dacd534ddc676601b27f41eb541a7951524a2f#code
  copies: 1
value:
  usd: 711
  whose: users
  basis: escrow
activity:
  txs_90d: 273
impact: funds-loss
action: Deploy a post-quantum verifier for the rollup circuit and switch RollupV1 to it, removing this verifier.
evidence_level: source
checks:
- id: c3
  source: '0x14dacd534ddc676601b27f41eb541a7951524a2f'
  file: agg_final.sol
  line: 1842
  has: function pairing(Honk.G1Point memory rhs, Honk.G1Point memory lhs) view returns (bool decodedResult) {
  says: The pairing function builds a BN254 pairing input.
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x14dacd534ddc676601b27f41eb541a7951524a2f'
  file: agg_final.sol
  line: 2330
  has: return pairing(pair.P_0, pair.P_1);
  says: Verification returns the result of the pairing check.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c5
  source: '0x14dacd534ddc676601b27f41eb541a7951524a2f'
  file: agg_final.sol
  line: 2417
  has: success := and(success, staticcall(gas(), 7, add(free, 0x40), 0x60, add(free, 0x40), 0x40))
  says: batchMul calls the ecMul precompile.
  for:
  - evidence-3
  - what
- id: c6
  source: '0x14dacd534ddc676601b27f41eb541a7951524a2f'
  file: agg_final.sol
  line: 2419
  has: success := and(success, staticcall(gas(), 6, free, 0x80, free, 0x40))
  says: batchMul calls the ecAdd precompile.
  for:
  - evidence-3
- id: g2vk
  source: '0x14dacd534ddc676601b27f41eb541a7951524a2f'
  file: agg_final.sol
  has: // G2 point from VK
  line: 1853
  says: The pairing uses a G2 point taken from the setup's verification key.
  for:
  - evidence-2
  - what
- id: escrow-impl
  storage: '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  says: Payy's rollup proxy runs RollupV1 0x7d8837b5.
  for:
  - notes
- id: escrow-key
  call: '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  fn: zkVerifierKeys(uint256)(bytes32)
  args:
  - 0
  is: '0x0701c58cb73e870b8da74294bb1a820e346546e4d3cdca393aa84d3716d3787c'
  says: The rollup's first verifier key.
  for:
  - notes
- id: escrow-key-only
  call: '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  fn: zkVerifierKeys(uint256)(bytes32)
  args:
  - 1
  reverts: true
  says: The rollup has no second verifier key.
  for:
  - notes
- id: escrow-verifier
  call: '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  fn: zkVerifiers(bytes32)(address,uint256,bool)
  args:
  - '0x0701c58cb73e870b8da74294bb1a820e346546e4d3cdca393aa84d3716d3787c'
  is:
  - '0x14dacd534ddc676601b27f41eb541a7951524a2f'
  - 1000
  - true
  says: The rollup's only verifier key is enabled and points to this verifier.
  for:
  - notes
- id: escrow-messages
  source: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  file: contracts/rollup3/RollupV1.sol
  line: 349
  has: verifyAllMessages(
  says: verifyRollup applies the batch's messages, burns included.
  for:
  - notes
- id: escrow-proof
  source: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  file: contracts/rollup3/RollupV1.sol
  line: 357
  has: zkVerifiers[verificationKeyHash].verifier.verify(
  says: verifyRollup requires the enabled verifier to accept the proof.
  for:
  - notes
- id: escrow-burn
  source: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  file: contracts/rollup3/RollupV1.sol
  line: 466
  has: executeBurn(token, burn_addr, hash, value, false);
  says: A burn message pays its value to the burn address.
  for:
  - notes
- id: escrow-transfer
  source: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  file: contracts/rollup3/RollupV1.sol
  line: 522
  has: abi.encodeCall(IERC20.transfer, (recipient, value))
  says: The burn is an ERC-20 transfer out of the rollup's own balance.
  for:
  - notes
  - whose
- id: escrow-eth-1
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  is: '0'
  says: ETH held by the rollup, in wei.
  for:
  - notes
- id: escrow-balance-1-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  is: '710762302'
  says: USDC held by the rollup, in raw token units.
  for:
  - notes
- id: escrow-balance-1-shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  is: '9600000000000000000'
  says: SHIB held by the rollup, in raw token units.
  for:
  - notes
- id: escrow-symbol-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: decimals()(uint8)
  is: 6
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: symbol()(string)
  is: SHIB
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-feed-1-pair
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: description()(string)
  is: ETH / USD
  says: Chainlink price pair for the ETH / USD conversion.
  for:
  - notes
- id: escrow-feed-1-decimals
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-1-round
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966897254'
  - '180456000258'
  - '1794966675'
  - '1794966695'
  - '129127208515966897254'
  says: Chainlink round used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-2-pair
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: description()(string)
  is: USDC / USD
  says: Chainlink price pair for the USDC / USD conversion.
  for:
  - notes
- id: escrow-feed-2-decimals
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-2-round
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '73786976294838206532'
  - '99974673'
  - '1794952559'
  - '1794952571'
  - '73786976294838206532'
  says: Chainlink round used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-3-pair
  call: '0x8dd1cd88f43af196ae478e91b9f5e4ac69a97c61'
  fn: description()(string)
  is: SHIB / ETH
  says: Chainlink price pair for the SHIB / ETH conversion.
  for:
  - notes
- id: escrow-feed-3-decimals
  call: '0x8dd1cd88f43af196ae478e91b9f5e4ac69a97c61'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-3-round
  call: '0x8dd1cd88f43af196ae478e91b9f5e4ac69a97c61'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419105131'
  - '2110474404'
  - '1794926177'
  - '1794926207'
  - '36893488147419105131'
  says: Chainlink round used by new_finding.Value.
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
  who: review (Review22)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: escrow-verifier: the rollup's only key is enabled and names this verifier; burns transfer from the rollup (lines 466, 522); valuer: 710.58 USD, rounding to 711"
  claims: "62e381303d52c2e08dcdf27bd0b569bb4eff2343172eb96044f39de2834d7038"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: The burn is an ERC-20 transfer out of the rollup's own balance., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "e2fcdc2f4f27154e7a107f0ac5d2b772d29d32aeffdd2db60db0dbe68e9bd2e5"
related: []
---

## What happens

This HonkVerifier checks Payy rollup proofs with a KZG pairing check over BN254, using a fixed setup point. A quantum attacker who recovers the setup trapdoor can forge proofs that pass this verifier.

## Evidence

- [verify](https://etherscan.io/address/0x14dacd534ddc676601b27f41eb541a7951524a2f#code) ends by returning the result of a BN254 pairing check.
- [pairing](https://etherscan.io/address/0x14dacd534ddc676601b27f41eb541a7951524a2f#code) checks the proof against a fixed G2 point from the verification key.
- [batchMul](https://etherscan.io/address/0x14dacd534ddc676601b27f41eb541a7951524a2f#code) combines the proof commitments with BN254 ecMul and ecAdd precompiles.

## Reviewer notes

### Mechanism

RollupV1.verifyRollup calls zkVerifiers[key].verifier.verify(aggrProof, publicInputs), which points to this HonkVerifier. Here, the verifier batches the commitments with batchMul (lines 2390-2428), using ecMul and ecAdd precompiles 7 and 6. It aggregates the result with the proof's pairing point object (lines 2318-2328) and returns pairing(P_0, P_1) (line 2330). That function (lines 1842-1861) calls precompile 0x08 with a fixed G2 generator and the verification key's G2 point (lines 1854-1857). Anyone who knows the trusted-setup trapdoor, which a quantum computer can recover from the public setup points, can produce commitments that satisfy this check for false public inputs. Even so, a forged root also needs the ECDSA prover and validator checks in RollupV1 to pass.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The retired verifier 0xb553c325 is not enabled in the rollup.
- Escrow: Payy's rollup 0x367c1eaf (RollupV1 0x7d8837b5) has one verifier key, enabled and pointing here. verifyRollup applies the batch's burns (RollupV1.sol line 349), each an ERC-20 transfer out of the rollup (lines 466, 522), and reverts unless this verifier accepts (line 357). The rollup holds 710.76 USDC, 9.6 SHIB and no ETH: $711 at the pinned Chainlink prices. A forged root still needs the prover's and validators' ECDSA signatures.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: value set to the escrow of Payy's rollup, $711 (was $0 held): what a root this verifier accepts can pay out.
- 2026-12-13: whose: users (task #2283).
