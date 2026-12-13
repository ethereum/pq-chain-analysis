---
id: bscverifier1-bf9720de-zkbridge-groth16
format: 2
title: Polyhedra BSC verifier trusts a Groth16 setup a quantum attacker could break
status: confirmed
severity: MEDIUM
justification: Groth16 BN254 trapdoor recovery lets forged BSC headers prove; Polyhedra's Safe must repoint to post-quantum
  verifiers.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf9720de605b7c3886bc151976a5140b1ae8a3e0'
  name: BscVerifier1
  project: polyhedra
  code: verified
  code_url: https://etherscan.io/address/0xbf9720de605b7c3886bc151976a5140b1ae8a3e0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 68
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Deploy a post-quantum BSC header verifier and have the Safe point the BSC updater's blockVerifier at it.
evidence_level: source
checks:
- id: c4
  source: '0xbf9720de605b7c3886bc151976a5140b1ae8a3e0'
  file: contracts/block/bsc/verify/52338000/BscVerifier1.sol
  line: 135
  has: success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)
  says: pairing uses the BN254 pairing precompile 8
  for:
  - evidence-2
  - justification
  - what
- id: c5
  source: '0xbf9720de605b7c3886bc151976a5140b1ae8a3e0'
  file: contracts/block/bsc/verify/52338000/BscVerifier1.sol
  line: 167
  has: function verifyingKey() internal pure returns (VerifyingKey memory vk) {
  says: verifying key is defined in the code
  for:
  - justification
  - what
- id: c6
  source: '0xbf9720de605b7c3886bc151976a5140b1ae8a3e0'
  file: contracts/block/bsc/verify/52338000/BscVerifier1.sol
  line: 168
  has: vk.alfa1 = Pairing.G1Point(uint256(9492101525052878528858568419452118538405385613214348752963322344089703680033),
    uint256(34140113435458459266591349545510513880
  says: verifying key constants are fixed BN254 points
  for:
  - what
- id: vk-call
  source: '0xbf9720de605b7c3886bc151976a5140b1ae8a3e0'
  file: contracts/block/bsc/verify/52338000/BscVerifier1.sol
  has: VerifyingKey memory vk = verifyingKey();
  line: 192
  says: verifyProof uses the hard-coded verifying key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pair-call
  source: '0xbf9720de605b7c3886bc151976a5140b1ae8a3e0'
  file: contracts/block/bsc/verify/52338000/BscVerifier1.sol
  has: return Pairing.pairing(
  line: 218
  says: verifyProof returns the Groth16 pairing check result
  for:
  - evidence-3
  - what
- id: active
  call: '0x11732663d735db99569bd9fd19dc853fbea48696'
  fn: blockVerifier(uint256)(address)
  args:
  - 1
  is: '0xbf9720de605b7c3886bc151976a5140b1ae8a3e0'
  says: 'the BSC block updater''s verifier slot 1 is this address'
  for:
  - notes
- id: chain-link
  call: '0xa8a4547be2ece6dde2dd91b4a5adfe4a043b21c7'
  fn: blockUpdaters(uint16)(address)
  args:
  - 3
  is: '0x11732663d735db99569bd9fd19dc853fbea48696'
  says: 'the zkBridge V1 endpoint routes chain id 3 (BSC) to this updater'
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
  claims: "2eaca6ff20a5e2fbfec5e66a97b5056c644d92a658422076abfbc17c030d2f23"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: zkReceive pays the recipient from the pool's own balance (ETH at line 118) once the endpoint accepts the block proof, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "6544fce6e4d945038c3bc78fe8bb02fd92b0a5776848b7941d449c1bad1337e3"
related: []
---

## What happens

This contract checks Groth16 proofs over BN254 for Polyhedra's BSC block updater, using a hard-coded verifying key and the pairing precompile. A quantum attacker who recovers the setup trapdoor can make it accept a proof of a false BSC header.

## Evidence

- [verifyProof](https://etherscan.io/address/0xbf9720de605b7c3886bc151976a5140b1ae8a3e0#code) loads a verifying key that is fixed in the code.
- [pairing](https://etherscan.io/address/0xbf9720de605b7c3886bc151976a5140b1ae8a3e0#code) calls the BN254 pairing precompile at address 8.
- [verifyProof](https://etherscan.io/address/0xbf9720de605b7c3886bc151976a5140b1ae8a3e0#code) returns the result of the pairing check against that key.

## Reviewer notes

### Mechanism

verifyProof(a,b,c,input) (line 180) loads verifyingKey() (lines 167-174, constants alfa1/beta2/gamma2/delta2/IC). It computes vk_x from the inputs using scalar_mul (precompile 7, line 92) and plus (precompile 6, line 70). It then returns Pairing.pairing(-A, B, alfa1, beta2, vk_x, gamma2, C, delta2) (line 218), which runs precompile 8 (line 135). Groth16 soundness rests on the discrete-log hardness of the setup trapdoor. Per kev, the BscBlockUpdater's blockVerifier(1) is this contract. A proof forged with the trapdoor imports a fake BSC header whose receiptsRoot the ZKBridge endpoint and the LayerZero DVN then trust.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Contract is not upgradeable and holds no funds itself.
- Escrow: the zkBridge V1 Bridge/Pool contract (0x89a56ff4…), which pays recipients from its own ETH, USDT and WETH balance once the endpoint's `validateTransactionProof` accepts a block this verifier confirmed; also holds 72.38M ZKJ, not in tools/tokens.json. Same value on every zkBridge V1 verifier card, not additive.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued at the escrow a forged proof releases (was 0, held).
- 2026-12-13: whose: users (task #2283).
