---
id: verifier-23369a60-zktrueup-groth16-verifier
format: 2
title: zkTrue-up rollup trusts a Groth16 setup a quantum attacker could break
status: confirmed
severity: MEDIUM
justification: Groth16 on BN254 falls to a recovered setup trapdoor; Term Structure's Safe can repoint the rollup
  to a new verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23369a60e5a8f422e38d799ed55e7ad8ed4a86ce'
  name: Verifier
  project: term-structure
  code: verified
  code_url: https://etherscan.io/address/0x23369a60e5a8f422e38d799ed55e7ad8ed4a86ce#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1743
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Point the rollup diamond at a hash-based (STARK/FRI) verifier and replace the evacuation verifier if the
  rollup resumes.
evidence_level: source
checks:
- id: c1
  source: '0x23369a60e5a8f422e38d799ed55e7ad8ed4a86ce'
  file: contracts/zkTrueUp/verifier/Verifier.sol
  line: 62
  has: function verifyProof(
  says: verifyProof is the public proof-checking entry point.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0x23369a60e5a8f422e38d799ed55e7ad8ed4a86ce'
  file: contracts/zkTrueUp/verifier/Verifier.sol
  line: 155
  has: let success := staticcall(sub(gas(), 2000), 8, _pPairing, 768, _pPairing, 0x20)
  says: The proof is accepted through the BN254 pairing precompile.
  for:
  - evidence-1
  - justification
  - what
- id: c3
  source: '0x23369a60e5a8f422e38d799ed55e7ad8ed4a86ce'
  file: contracts/zkTrueUp/verifier/Verifier.sol
  line: 85
  has: success := staticcall(sub(gas(), 2000), 7, mIn, 96, mIn, 64)
  says: The public-input term uses the BN254 ecmul precompile.
  for:
  - evidence-3
  - what
- id: c4
  source: '0x23369a60e5a8f422e38d799ed55e7ad8ed4a86ce'
  file: contracts/zkTrueUp/verifier/Verifier.sol
  line: 95
  has: success := staticcall(sub(gas(), 2000), 6, mIn, 128, pR, 64)
  says: The public-input term uses the BN254 ecadd precompile.
  for:
  - evidence-3
- id: vk
  source: '0x23369a60e5a8f422e38d799ed55e7ad8ed4a86ce'
  file: contracts/zkTrueUp/verifier/Verifier.sol
  has: uint256 constant deltax1 =
  line: 45
  says: The trusted-setup delta point is hard-coded in the verification key.
  for:
  - evidence-2
  - what
- id: in-use
  call: '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  fn: getVerifier()(address)
  is: '0x23369a60e5a8f422e38d799ed55e7ad8ed4a86ce'
  says: the zkTrueUp diamond's active verifier is this address
  for:
  - notes
- id: verify-gate
  source: '0x955cdd2e56ca2776a101a552a318d28fe311398d'
  file: contracts/zkTrueUp/rollup/RollupLib.sol
  line: 70
  has: if (!verifier.verifyProof(proof.a, proof.b, proof.c, proof.commitment)) revert InvalidProof(proof);
  says: a block is accepted only if this verifier accepts its proof
  for:
  - notes
- id: claim-pay
  source: '0x8d0fc76595e42f38c771ecee627da5654ca2e75a'
  file: contracts/zkTrueUp/account/AccountFacet.sol
  line: 248
  has: Utils.tokenTransfer(token, payable(accountAddr), amount, assetConfig.isTsbToken);
  says: withdraw pays out the diamond's held token after an executed block credits it
  for:
  - notes
- id: vault-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  is: '600102836'
  says: USDT held by the diamond, in raw token units
  for:
  - notes
- id: vault-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  is: '76633941'
  says: USDC held by the diamond, in raw token units
  for:
  - notes
- id: vault-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  is: '564970579008103430'
  says: WETH held by the diamond, in raw token units
  for:
  - notes
- id: vault-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  is: '3463952848'
  says: wstETH held by the diamond, in raw token units
  for:
  - notes
- id: vault-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  is: '26447'
  says: WBTC held by the diamond, in raw token units
  for:
  - notes
- id: vault-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  is: '30364342116600000000'
  says: DAI held by the diamond, in raw token units
  for:
  - notes
- id: vault-crvusd
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  is: '100000000000000'
  says: crvUSD held by the diamond, in raw token units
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
  who: Review10 (source and on-chain review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: in-use: the diamond's getVerifier() is this address; blocks need its proof (RollupLib.sol 70); withdraw pays the diamond's tokens (AccountFacet.sol 248); valuer: 1,743.00 USD = value.usd"
  claims: "2c41c8bfc3e06a72ec033c63393ce1d30af883f16b32fdf35d1c3854ba3b404f"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: crvUSD held by the diamond, in raw token units, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "77fe825b20a1aa3a837bf26409aa61dd0090750b8908af5c83921f9098351435"
related: []
---

## What happens

This contract checks Groth16 proofs for zkTrue-up rollup blocks with a pairing check on BN254 against a fixed verification key. A quantum attacker who recovers the setup trapdoor can make proofs of false states that this check accepts.

## Evidence

- [verifyProof](https://etherscan.io/address/0x23369a60e5a8f422e38d799ed55e7ad8ed4a86ce#code) returns the result of a BN254 pairing check through precompile 8.
- [The verification key](https://etherscan.io/address/0x23369a60e5a8f422e38d799ed55e7ad8ed4a86ce#code) is embedded as constants, including the delta point from the trusted setup.
- [g1_mulAccC](https://etherscan.io/address/0x23369a60e5a8f422e38d799ed55e7ad8ed4a86ce#code) builds the public-input term with the ecmul and ecadd precompiles.

## Reviewer notes

### Mechanism

verifyProof (line 62) runs checkField on the single public signal (line 164), then checkPairing (line 167). checkPairing computes vk_x = IC0 + IC1*pubSignals[0] via g1_mulAccC (ecmul precompile 7 at line 85, ecadd precompile 6 at line 95), negates A, and calls the ecpairing precompile 8 at line 155 with A, B, alpha, beta, vk_x, gamma, C and delta (constants lines 35-54). The result is returned at line 170. Whoever knows the setup toxic waste (recoverable by discrete log with a quantum computer) can produce a valid-looking proof for any public input. Kev's finding: the ZkTrueUp diamond calls this verifier from verifyBlocks; executed blocks allow withdrawals, so a forged state could release the rollup's tokens. Block submission requires the committer role, and Term Structure's 4-of-6 Safe can swap the verifier.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The verifier has no owner or storage; it cannot be upgraded itself.

- Escrow: the zkTrueUp diamond (0x09E0…37CF9), whose getVerifier() names this address: USDT, USDC, WETH, wstETH,
  WBTC, DAI and crvUSD, $1,743 total at the block.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued at the diamond's escrow (was 0, held).
- 2026-12-13: whose: users (task #2283).
