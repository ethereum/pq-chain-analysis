---
id: fflonkverifier-985e8913-fflonk-verifier
format: 2
title: Vizing fflonk verifier trusts a BN254 setup a quantum attacker could break
status: confirmed
severity: MEDIUM
justification: Pairing-based proofs fall to a quantum attacker; Vizing's timelock can upgrade to a post-quantum
  verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x985e89135fb4968bca0db46422dc1ed31b985d52'
  name: FflonkVerifier
  project: vizing
  code: verified
  code_url: https://etherscan.io/address/0x985e89135fb4968bca0db46422dc1ed31b985d52#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 165
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Upgrade the validium to an implementation that uses a post-quantum verifier, through Vizing's timelock.
evidence_level: source
checks:
- id: c1
  source: '0x985e89135fb4968bca0db46422dc1ed31b985d52'
  file: contracts/verifiers/FflonkVerifier.sol
  line: 162
  has: function verifyProof(bytes32[24] calldata proof, uint256[1] calldata pubSignals) public view returns (bool)
    {
  says: verifyProof is the proof-checking entry point.
  for:
  - evidence-1
  - what
- id: c3
  source: '0x985e89135fb4968bca0db46422dc1ed31b985d52'
  file: contracts/verifiers/FflonkVerifier.sol
  line: 1090
  has: success := staticcall(sub(gas(), 2000), 7, mIn, 96, mIn, 64)
  says: ecMul precompile used for G1 commitments.
  for:
  - evidence-3
- id: c4
  source: '0x985e89135fb4968bca0db46422dc1ed31b985d52'
  file: contracts/verifiers/FflonkVerifier.sol
  line: 1100
  has: success := staticcall(sub(gas(), 2000), 6, mIn, 128, pR, 64)
  says: ecAdd precompile used for G1 commitments.
  for:
  - evidence-3
- id: c7
  source: '0x985e89135fb4968bca0db46422dc1ed31b985d52'
  file: contracts/verifiers/FflonkVerifier.sol
  line: 1199
  has: let success := staticcall(sub(gas(), 2000), 8, mIn, 384, mIn, 0x20)
  says: Final acceptance is a BN254 pairing precompile call.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: active
  call: '0x283286888a834a60fb0ded64bfbc246ab175950b'
  fn: rollupVerifier()(address)
  is: '0x985e89135fb4968bca0db46422dc1ed31b985d52'
  says: "Vizing's CDKValidium proxy names this address as its rollup verifier"
  for:
  - notes
- id: bridge-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x44db454c15846c5521d4c9581b31b5c359518c73'
  is: '76942780104834070'
  says: 'ETH held by the Vizing PolygonZkEVMBridge, in wei'
  for:
  - notes
- id: bridge-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x44db454c15846c5521d4c9581b31b5c359518c73'
  is: '20000000'
  says: 'USDC held by the Vizing PolygonZkEVMBridge, in raw token units'
  for:
  - notes
- id: bridge-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x44db454c15846c5521d4c9581b31b5c359518c73'
  is: '6000000'
  says: 'USDT held by the Vizing PolygonZkEVMBridge, in raw token units'
  for:
  - notes
- id: bridge-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x44db454c15846c5521d4c9581b31b5c359518c73'
  is: '100000000000'
  says: 'WETH held by the Vizing PolygonZkEVMBridge, in raw token units'
  for:
  - notes
- id: bridge-mixq
  call: '0x3e452a416dae9f0bf4bf69fa0bf529c2b7c7360f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x44db454c15846c5521d4c9581b31b5c359518c73'
  is: '133734421000'
  says: 'MIXQ held by the Vizing PolygonZkEVMBridge, in raw token units; MIXQ is not in tools/tokens.json, so it prices as $0'
  for:
  - notes
- id: bridge-pay
  source: '0x67037d1a56b755de5cd18a3d0a81027238ee6d60'
  file: contracts/PolygonZkEVMBridge.sol
  line: 352
  has: 'IERC20Upgradeable(originTokenAddress).safeTransfer('
  says: 'claimAsset pays the destination from the bridge''s own balance once a proven batch sets the exit root'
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
  who: Review09 (finding review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the GER manager's rollupAddress 0x28328688 has rollupVerifier() = this address and bridgeAddress() = 0x44db454c, which pays claims; bridge 164.84 USD"
  claims: "3d6ea710c60d8b392e9ef256399133399dae5e077d5a5331bfb392a78d771851"
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: active now reads proxy 0x28328688: rollupVerifier() is this address (GER manager 0x0f662ceb names that proxy); its bridge 0x44db454c pays claims, 164.84 USD = 165"
  claims: "6cf991c784ce449f90fd8079bb42180b4f3a5687d3d6a66d3a13bf808285fa13"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: claimAsset pays the destination from the bridge's own balance once a proven batch sets the exit root, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "1c66553b196bd53cf5b870809afb7f36cc33aaaa2878d7ba7c5a9ad6f4df7251"
related: []
---

## What happens

This contract verifies Vizing's validity proofs with an fflonk check on BN254 that ends in a pairing. A quantum attacker who recovers the setup trapdoor can forge a proof that this check accepts, proving a false Vizing state.

## Evidence

- [verifyProof](https://etherscan.io/address/0x985e89135fb4968bca0db46422dc1ed31b985d52#code) takes a 24-word proof and one public signal and returns a bool.
- [checkPairing](https://etherscan.io/address/0x985e89135fb4968bca0db46422dc1ed31b985d52#code) accepts the proof when the BN254 pairing precompile returns true.
- [g1_mulAcc](https://etherscan.io/address/0x985e89135fb4968bca0db46422dc1ed31b985d52#code) builds the commitments with BN254 point multiplication and addition precompiles.

## Reviewer notes

### Mechanism

verifyProof (l.162) runs checkInput, computeChallenges, computeInversions, computeLagrange, computePi, computeR0-R2, then computeFEJ (l.1235), which uses g1_mulAcc/g1_mulAccC/g1_acc with ecMul (precompile 7, l.1090, l.1116) and ecAdd (precompile 6, l.1074, l.1100, l.1126). checkPairing (l.1164) checks e(F-E-J+yW2,[1]_2)==e(W2,[x]_2) through precompile 8 (l.1199). Soundness rests on the KZG trapdoor x staying unknown. Kev's finding says the proxy's CDKValidium calls this verifier from _verifyAndRewardBatches, so a forged proof sets the state and exit root the bridge pays from. The verifier address is an immutable in that implementation, so the fix is a proxy upgrade through the timelock.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The verifier holds no funds itself.
- Escrow: the PolygonZkEVMBridge (0x44db454c…), which pays claims from its own ETH, USDC and USDT balance once `_verifyAndRewardBatches` accepts a proof from this verifier and the global exit root manager records the new exit root; also holds 133.7 MIXQ and small FAM/QCORE balances, not in tools/tokens.json.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued at the bridge's escrow (was 0, held).
- 2026-12-13: whose: users (task #2283).
