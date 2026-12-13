---
id: optimisticblockverifier1-8f34332d-zkbridge-groth16
format: 2
title: Polyhedra zkBridge verifier accepts Groth16 proofs a quantum attacker can forge
status: confirmed
severity: MEDIUM
justification: A recovered Groth16 trapdoor forges optimistic-chain headers; Polyhedra's Safe can repoint the router
  to a PQ verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f34332dec0c624c3ccf3733d0998d5aee92800f'
  name: OptimisticBlockVerifier1
  project: polyhedra
  code: verified
  code_url: https://etherscan.io/address/0x8f34332dec0c624c3ccf3733d0998d5aee92800f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 68
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Deploy a hash-based post-quantum block verifier and have the Safe repoint the router's blockVerifier slot
  to it.
evidence_level: source
checks:
- id: c4
  source: '0x8f34332dec0c624c3ccf3733d0998d5aee92800f'
  file: contracts/block/optimistic/OptimisticBlockVerifier1.sol
  line: 132
  has: success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)
  says: Calls the BN254 ecpairing precompile.
  for:
  - evidence-1
  - justification
  - what
- id: c5
  source: '0x8f34332dec0c624c3ccf3733d0998d5aee92800f'
  file: contracts/block/optimistic/OptimisticBlockVerifier1.sol
  line: 166
  has: function verifyingKey() internal pure returns (VerifyingKey memory vk) {
  says: Verifying key is hard-coded in the contract.
  for:
  - evidence-2
  - justification
  - what
- id: c6
  source: '0x8f34332dec0c624c3ccf3733d0998d5aee92800f'
  file: contracts/block/optimistic/OptimisticBlockVerifier1.sol
  line: 167
  has: vk.alfa1 = Pairing.G1Point(
  says: Hard-coded alpha point.
  for:
  - evidence-2
- id: c7
  source: '0x8f34332dec0c624c3ccf3733d0998d5aee92800f'
  file: contracts/block/optimistic/OptimisticBlockVerifier1.sol
  line: 171
  has: vk.beta2 = Pairing.G2Point(
  says: Hard-coded beta point.
  for:
  - evidence-2
- id: c8
  source: '0x8f34332dec0c624c3ccf3733d0998d5aee92800f'
  file: contracts/block/optimistic/OptimisticBlockVerifier1.sol
  line: 181
  has: vk.gamma2 = Pairing.G2Point(
  says: Hard-coded gamma point.
  for:
  - evidence-2
- id: vp
  source: '0x8f34332dec0c624c3ccf3733d0998d5aee92800f'
  file: contracts/block/optimistic/OptimisticBlockVerifier1.sol
  has: function verifyProof(
  line: 215
  says: Public Groth16 proof verification entry point.
  for:
  - action
  - what
- id: ret
  source: '0x8f34332dec0c624c3ccf3733d0998d5aee92800f'
  file: contracts/block/optimistic/OptimisticBlockVerifier1.sol
  has: Pairing.pairing(Pairing.negate(proof.A), proof.B, vk.alfa1, vk.beta2, vk_x, vk.gamma2, proof.C, vk.delta2)
  line: 253
  says: Result is the Groth16 pairing equation over the hard-coded key.
  for:
  - evidence-1
  - what
- id: active
  call: '0x7d09d6491df52f1511ec29ff2f0571854a440cb1'
  fn: blockVerifier(uint256)(address)
  args:
  - 1
  is: '0x8f34332dec0c624c3ccf3733d0998d5aee92800f'
  says: 'the optimistic-chain block router''s verifier slot 1 is this address'
  for:
  - notes
- id: chain-link
  call: '0xa8a4547be2ece6dde2dd91b4a5adfe4a043b21c7'
  fn: blockUpdaters(uint16)(address)
  args:
  - 7
  is: '0x9d5a7f0ce68bba0ea9a720ad5b4a3a0e2513c0a0'
  says: 'the zkBridge V1 endpoint routes chain id 7 to a router proxy sharing this same router; chains 8 and 22 share it too'
  for:
  - notes
- id: pool-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x89a56ff41a4be1360f780c5abfba8fd7eced2c7a'
  is: '5083620827549272'
  says: 'ETH held by the zkBridge Bridge/Pool contract, in wei'
  for:
  - notes
- id: pool-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89a56ff41a4be1360f780c5abfba8fd7eced2c7a'
  is: '59106705'
  says: 'USDT held by the zkBridge Bridge/Pool contract, in raw token units'
  for:
  - notes
- id: pool-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89a56ff41a4be1360f780c5abfba8fd7eced2c7a'
  is: '100000000000'
  says: 'WETH held by the zkBridge Bridge/Pool contract, in raw token units'
  for:
  - notes
- id: pool-zkj
  call: '0xc71b5f631354be6853efe9c3ab6b9590f8302e81'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89a56ff41a4be1360f780c5abfba8fd7eced2c7a'
  is: '72381914185344113976372'
  says: 'ZKJ held by the zkBridge Bridge/Pool contract, in raw token units; ZKJ is not in tools/tokens.json, so it prices as $0'
  for:
  - notes
- id: pool-pay
  source: '0xb74fc0398cd923be98fb8e27d4aea277fa4c481a'
  file: src/Bridge.sol
  line: 120
  has: 'IERC20(_poolInfo[poolId].token).safeTransfer(recipient, amount);'
  says: 'zkReceive pays the recipient from the pool''s own balance (ETH at line 118) once the endpoint accepts the block proof'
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
  who: Review18 (updater verifier slots, ZKBridge endpoint and ZkBridgeOracleV2 sources, owner reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: active/chain-link: the updater's verifier slot is this address and endpoint 0xa8a4547b routes the chain to it; the pool's zkBridgeEndpoint() is that endpoint, zkReceive requires it; pool 68.22 USD"
  claims: "bb16d135222755ef298ce42d65ee9574997fcada1e8f028c250ccc23f6cc950a"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: zkReceive pays the recipient from the pool's own balance (ETH at line 118) once the endpoint accepts the block proof, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "731f44e971aa55a38c610b93eb41266e7e669d699efb6c5352a46d9b05ad478f"
related: []
---

## What happens

This contract checks Groth16 proofs over BN254 against a hard-coded verifying key for the zkBridge optimistic-chain block router. It accepts a proof when the BN254 pairing check passes, so a quantum attacker who recovers the setup trapdoor can prove false block headers.

## Evidence

- [verifyProof](https://etherscan.io/address/0x8f34332dec0c624c3ccf3733d0998d5aee92800f#code) returns the result of a BN254 pairing check on the proof and the verifying key.
- [verifyingKey](https://etherscan.io/address/0x8f34332dec0c624c3ccf3733d0998d5aee92800f#code) hard-codes the Groth16 alpha, beta, gamma and delta points.

## Reviewer notes

### Mechanism

verifyProof(a,b,c,input) (line 215) range-checks the proof points, then builds vk_x from IC[0] and IC[1]·input[0] with the ecmul (scalar_mul, line 87) and ecadd (plus, line 63) precompiles. It returns Pairing.pairing(-A, B, alfa1, beta2, vk_x, gamma2, C, delta2) (line 253), which calls the ecpairing precompile 0x08 (line 132) against the constant key from verifyingKey (lines 166-209). Kev's finding states that OptimisticBlockRouter.importBlock calls blockVerifier[1].verifyProof, that this address sits in that slot, and that imported headers feed ZKBridge.checkBlock and the LayerZero DVN's checkBlockConfirmation. Whoever knows the setup trapdoor (toxic waste) can produce a valid-looking proof for any public input. The contract itself is not upgradeable, but the router owner (Polyhedra 3-of-5 Safe) can repoint the slot.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Contract holds no funds itself
- Ruled out: No admin or upgrade path in this contract
- Escrow: the zkBridge V1 Bridge/Pool contract (0x89a56ff4…), which pays recipients from its own ETH, USDT and WETH balance once the endpoint's `validateTransactionProof` accepts a block this verifier confirmed; also holds 72.38M ZKJ, not in tools/tokens.json. Same value on every zkBridge V1 verifier card, not additive.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued at the escrow a forged proof releases (was 0, held).
- 2026-12-13: whose: users (task #2283).
