---
id: optimisticblockverifier4-00c8972e-zkbridge-groth16
format: 2
title: Polyhedra zkBridge Groth16 header verifier lets a quantum attacker forge proofs
status: confirmed
severity: MEDIUM
justification: Groth16 setup trapdoor falls to a quantum computer; Polyhedra's Safe can repoint updaters to a post-quantum
  verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00c8972ef8e2937af50f3d5ee115a5e2dfa2216c'
  name: OptimisticBlockVerifier4
  project: polyhedra
  code: verified
  code_url: https://etherscan.io/address/0x00c8972ef8e2937af50f3d5ee115a5e2dfa2216c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 68
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Deploy a hash-based post-quantum header verifier and have the owner Safe point the updaters at it instead
  of this one.
evidence_level: source
checks:
- id: c4
  source: '0x00c8972ef8e2937af50f3d5ee115a5e2dfa2216c'
  file: contracts/block/optimistic/OptimisticBlockVerifier4.sol
  line: 132
  has: success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)
  says: Calls the BN254 pairing precompile (address 8).
  for:
  - evidence-2
  - justification
  - what
- id: c5
  source: '0x00c8972ef8e2937af50f3d5ee115a5e2dfa2216c'
  file: contracts/block/optimistic/OptimisticBlockVerifier4.sol
  line: 166
  has: function verifyingKey() internal pure returns (VerifyingKey memory vk) {
  says: Verifying key is hard-coded in the contract.
  for:
  - action
  - evidence-3
  - justification
  - what
- id: c6
  source: '0x00c8972ef8e2937af50f3d5ee115a5e2dfa2216c'
  file: contracts/block/optimistic/OptimisticBlockVerifier4.sol
  line: 167
  has: vk.alfa1 = Pairing.G1Point(
  says: Hard-coded alfa1 G1 point.
  for:
  - evidence-3
- id: c7
  source: '0x00c8972ef8e2937af50f3d5ee115a5e2dfa2216c'
  file: contracts/block/optimistic/OptimisticBlockVerifier4.sol
  line: 171
  has: vk.beta2 = Pairing.G2Point(
  says: Hard-coded beta2 G2 point.
  for:
  - evidence-3
- id: c8
  source: '0x00c8972ef8e2937af50f3d5ee115a5e2dfa2216c'
  file: contracts/block/optimistic/OptimisticBlockVerifier4.sol
  line: 181
  has: vk.gamma2 = Pairing.G2Point(
  says: Hard-coded gamma2 G2 point.
  for:
  - evidence-3
- id: vp
  source: '0x00c8972ef8e2937af50f3d5ee115a5e2dfa2216c'
  file: contracts/block/optimistic/OptimisticBlockVerifier4.sol
  has: function verifyProof(
  line: 215
  says: Public Groth16 proof verification entry point.
  for:
  - evidence-1
  - what
- id: ret
  source: '0x00c8972ef8e2937af50f3d5ee115a5e2dfa2216c'
  file: contracts/block/optimistic/OptimisticBlockVerifier4.sol
  has: Pairing.pairing(Pairing.negate(proof.A), proof.B, vk.alfa1, vk.beta2, vk_x, vk.gamma2, proof.C, vk.delta2)
  line: 253
  says: The result is the Groth16 pairing equation against the fixed key.
  for:
  - evidence-1
- id: active
  call: '0x7d09d6491df52f1511ec29ff2f0571854a440cb1'
  fn: blockVerifier(uint256)(address)
  args:
  - 4
  is: '0x00c8972ef8e2937af50f3d5ee115a5e2dfa2216c'
  says: 'the optimistic-chain block router''s verifier slot 4 is this address'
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
  claims: "7126bbaee8a828e74f9a060f03fbf0ea35cbc132c3e7a2f74b2829c94eb4e5c9"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: zkReceive pays the recipient from the pool's own balance (ETH at line 118) once the endpoint accepts the block proof, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "37e1a4f1473c69a72bbe251825775953a863054b45ae60487d14c4dedd30efe4"
related: []
---

## What happens

This contract checks Groth16 proofs over BN254 for Polyhedra's zkBridge block headers, using a pairing check against a hard-coded verifying key. A quantum attacker who recovers the setup trapdoor can produce proofs this verifier accepts for false statements.

## Evidence

- [verifyProof](https://etherscan.io/address/0x00c8972ef8e2937af50f3d5ee115a5e2dfa2216c#code) returns the result of a BN254 pairing check on the proof.
- [pairing](https://etherscan.io/address/0x00c8972ef8e2937af50f3d5ee115a5e2dfa2216c#code) calls the BN254 pairing precompile at address 8.
- [verifyingKey](https://etherscan.io/address/0x00c8972ef8e2937af50f3d5ee115a5e2dfa2216c#code) hard-codes the Groth16 key points alfa1, beta2, gamma2 and delta2.

## Reviewer notes

### Mechanism

verifyProof(a,b,c,input) (line 215) builds vk_x from the hard-coded IC points with scalar_mul (precompile 7, line 87) and plus (precompile 6, line 63), then returns Pairing.pairing(-A, B, alfa1, beta2, vk_x, gamma2, C, delta2) (line 253), which calls precompile 8 (line 132). Soundness rests on the secrecy of the setup trapdoor behind the key in verifyingKey() (lines 166-209); discrete logs in BN254 are recoverable with a quantum computer, letting an attacker craft accepting proofs for any public input. Per kev, OptimisticBlockRouter.importBlock calls blockVerifier[4].verifyProof (this address), so forged Optimism/Arbitrum-type headers would reach the ZKBridge endpoint and the LayerZero zkLightClient DVN.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not upgradeable; the fix is repointing the router's verifier slot.
- Escrow: the zkBridge V1 Bridge/Pool contract (0x89a56ff4…), which pays recipients from its own ETH, USDT and WETH balance once the endpoint's `validateTransactionProof` accepts a block this verifier confirmed; also holds 72.38M ZKJ, not in tools/tokens.json. Same value on every zkBridge V1 verifier card, not additive.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued at the escrow a forged proof releases (was 0, held).
- 2026-12-13: whose: users (task #2283).
