---
id: openvmhalo2verifier-0d2a59fd-plonk-verifier-bn254
format: 2
title: Scroll Halo2 verifier accepts BN254 proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: BN254 KZG trapdoor lets a forged bundle proof pass; Scroll's timelocked owner can register a hash-based
  verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d2a59fd7060460f07c30c2817b4e79576da01c6'
  name:
  project: scroll
  code: bytecode
  code_url: https://etherscan.io/address/0x0d2a59fd7060460f07c30c2817b4e79576da01c6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 25850916
  whose: users
  basis: escrow
activity:
  txs_90d: 869
impact: funds-loss
action: Deploy a hash-based verifier and have the Scroll owner register it in the rollup verifier via updateVerifier.
evidence_level: bytecode
checks:
- id: c1
  source: "0x51042e17894cd8f955439d4e22bb75b3943343c0"
  file: src/v2.0-deferral/Halo2Verifier.sol
  line: 2120
  has: success := and(eq(staticcall(gas(), 0x8, 0x64a0, 0x180, 0x64a0, 0x20), 1), success)
  says: final BN254 pairing precompile (0x8) call
  for:
  - evidence-2
  - justification
  - what
- id: c2
  source: "0x51042e17894cd8f955439d4e22bb75b3943343c0"
  file: src/v2.0-deferral/Halo2Verifier.sol
  line: 1910
  has: success := and(eq(staticcall(gas(), 0x7, 0x50c0, 0x60, 0x50c0, 0x40), 1), success)
  says: BN254 ecmul precompile call in MSM
  for:
  - evidence-3
- id: c3
  source: "0x51042e17894cd8f955439d4e22bb75b3943343c0"
  file: src/v2.0-deferral/Halo2Verifier.sol
  line: 1915
  has: success := and(eq(staticcall(gas(), 0x6, 0x5120, 0x80, 0x5120, 0x40), 1), success)
  says: BN254 ecadd precompile call in MSM
  for:
  - evidence-3
- id: v-verify
  source: "0x51042e17894cd8f955439d4e22bb75b3943343c0"
  file: src/v2.0-deferral/OpenVmHalo2Verifier.sol
  has: function verify(bytes calldata publicValues, bytes calldata proofData, bytes32 appExeCommit, bytes32 appVmCommit)
  line: 61
  says: verify entry point taking public values, proof and commits
  for:
  - action
  - evidence-1
  - justification
  - what
- id: v-self
  source: "0x51042e17894cd8f955439d4e22bb75b3943343c0"
  file: src/v2.0-deferral/OpenVmHalo2Verifier.sol
  has: if iszero(staticcall(gas(), address(), proofPtr, fullProofLength, 0, 0))
  line: 98
  says: verify self-calls the Halo2 fallback
  for:
  - evidence-1
- id: v-pv
  source: "0x51042e17894cd8f955439d4e22bb75b3943343c0"
  file: src/v2.0-deferral/OpenVmHalo2Verifier.sol
  has: MemoryPointer proofPtr = _constructProof(publicValues, proofData, appExeCommit, appVmCommit);
  line: 91
  says: public values are bound into the proof
  for:
  - what
- id: c1b
  source: "0x51042e17894cd8f955439d4e22bb75b3943343c0"
  file: src/v2.0-deferral/Halo2Verifier.sol
  has: success := and(eq(mload(0x64a0), 1), success)
  line: 2121
  says: acceptance requires the pairing result to equal 1
  for:
  - evidence-2
  - what
- id: escrow-chain-verifier
  call: '0xa13baf47339d63b743e7da8741db5456dac1e556'
  fn: verifier()(address)
  is: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  says: ScrollChain checks bundle proofs through this MultipleVersionRollupVerifier.
  for:
  - notes
- id: escrow-version-10
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  fn: latestVerifier(uint256)(uint64,address)
  args:
  - 10
  is: [0, '0xb15417122fb6e853d84e498517268d33d7301e74']
  says: The rollup verifier's latest verifier for batch version 10.
  for:
  - notes
- id: escrow-version-10-now
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  fn: getVerifier(uint256,uint256)(address)
  args:
  - 10
  - 520996
  is: '0xb15417122fb6e853d84e498517268d33d7301e74'
  says: Version 10 batches up to the last finalized one are checked by this verifier.
  for:
  - notes
- id: escrow-plonk
  call: '0xb15417122fb6e853d84e498517268d33d7301e74'
  fn: plonkVerifier()(address)
  is: '0x0d2a59fd7060460f07c30c2817b4e79576da01c6'
  says: The version-10 verifier hands the proof to this card's address.
  for:
  - notes
- id: escrow-plonk-call
  source: '0xb15417122fb6e853d84e498517268d33d7301e74'
  file: src/libraries/verifier/ZkEvmVerifierPostFeynman.sol
  line: 84
  has: IOpenVmHalo2Verifier(plonkVerifier).verify(
  says: The version-10 verifier calls its plonk verifier on every bundle proof.
  for:
  - notes
- id: escrow-last-finalized
  call: '0xa13baf47339d63b743e7da8741db5456dac1e556'
  fn: lastFinalizedBatchIndex()(uint256)
  is: '520996'
  says: The last batch ScrollChain finalized before the card's block.
  for:
  - notes
- id: escrow-last-finalize-tx
  tx: '0x31c56b36f08bec85393cd4034736452901740007a8040cac2d920293c9f2babc'
  to: '0xa13baf47339d63b743e7da8741db5456dac1e556'
  ok: true
  says: The finalization of batch 520,996, whose batch header carries version 10.
  for:
  - notes
- id: escrow-chain-impl
  storage: '0xa13baf47339d63b743e7da8741db5456dac1e556'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000a20703878e68e587c59204cc0ea86098b8c3ba7'
  says: ScrollChain runs the implementation at 0x0a207038.
  for:
  - notes
- id: escrow-chain-verify
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  line: 686
  has: IRollupVerifier(verifier).verifyBundleProof(version, batchIndex, aggrProof, publicInputs);
  says: ScrollChain finalizes a bundle, with its withdraw root, only after the verifier accepts its proof.
  for:
  - notes
- id: escrow-chain-withdraw-root
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  line: 577
  has: withdrawRoots[batchIndex] = withdrawRoot;
  says: The proven withdraw root is stored for the finalized batch.
  for:
  - notes
- id: escrow-messenger-rollup
  call: '0x6774bcbd5cecef1336b5300fb5186a12ddd8b367'
  fn: rollup()(address)
  is: '0xa13baf47339d63b743e7da8741db5456dac1e556'
  says: L1ScrollMessenger trusts this ScrollChain.
  for:
  - notes
- id: escrow-messenger-impl
  storage: '0x6774bcbd5cecef1336b5300fb5186a12ddd8b367'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000079b6eabffaa958fdf2aa2bf632878bd323dcbf69'
  says: L1ScrollMessenger runs the implementation at 0x79b6eabf.
  for:
  - notes
- id: escrow-messenger-relay
  source: '0x79b6eabffaa958fdf2aa2bf632878bd323dcbf69'
  file: src/L1/L1ScrollMessenger.sol
  lines: [188, 189]
  has: require(IScrollChain(rollup).isBatchFinalized(_proof.batchIndex), "Batch is not finalized"); bytes32 _messageRoot = IScrollChain(rollup).withdrawRoots(_proof.batchIndex);
  says: The messenger relays an L2 message, with its ETH, against a finalized batch's withdraw root.
  for:
  - notes
- id: escrow-messenger-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6774bcbd5cecef1336b5300fb5186a12ddd8b367'
  is: '9534059722096410311309'
  says: ETH held by L1ScrollMessenger, in wei.
  for:
  - notes
- id: escrow-gateway-impl
  storage: '0xd8a791fe2be73eb6e6cf1eb0cb3f36adc9b3f8f9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ff8238be22cc583b3d69a76da9d84da7788c0ee9'
  says: The standard ERC20 gateway runs the implementation at 0xff8238be.
  for:
  - notes
- id: escrow-gateway-pay
  source: '0xff8238be22cc583b3d69a76da9d84da7788c0ee9'
  file: src/L1/gateways/L1ERC20Gateway.sol
  lines: [69, 74]
  has: IERC20Upgradeable(_l1Token).safeTransfer(_to, _amount);
  says: A gateway pays out a withdrawal relayed by the messenger from its L2 counterpart.
  for:
  - notes
- id: escrow-gateway-counterpart
  source: '0xff8238be22cc583b3d69a76da9d84da7788c0ee9'
  file: src/libraries/gateway/ScrollGatewayBase.sol
  line: 59
  has: if (counterpart != IScrollMessenger(messenger).xDomainMessageSender()) {
  says: The gateway accepts only a message the messenger relays from its counterpart.
  for:
  - notes
- id: escrow-gw-default
  call: '0xf8b1378579659d8f7ee5f3c929c2f3e332e41fd6'
  fn: defaultERC20Gateway()(address)
  is: '0xd8a791fe2be73eb6e6cf1eb0cb3f36adc9b3f8f9'
  says: Scroll's gateway router sends tokens with no gateway of their own through the standard ERC20 gateway.
  for:
  - notes
- id: escrow-gw-usdc
  call: '0xf8b1378579659d8f7ee5f3c929c2f3e332e41fd6'
  fn: getERC20Gateway(address)(address)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '0xf1af3b23de0a5ca3cab7261cb0061c0d779a5c7b'
  says: Scroll's gateway router sends USDC through this gateway.
  for:
  - notes
- id: escrow-gw-wsteth
  call: '0xf8b1378579659d8f7ee5f3c929c2f3e332e41fd6'
  fn: getERC20Gateway(address)(address)
  args:
  - '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  is: '0x6625c6332c9f91f2d27c304e729b86db87a3f504'
  says: Scroll's gateway router sends wstETH through this gateway.
  for:
  - notes
- id: escrow-gw-dai
  call: '0xf8b1378579659d8f7ee5f3c929c2f3e332e41fd6'
  fn: getERC20Gateway(address)(address)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '0x67260a8b73c5b77b55c1805218a42a7a6f98f515'
  says: Scroll's gateway router sends DAI through this gateway.
  for:
  - notes
- id: escrow-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd8a791fe2be73eb6e6cf1eb0cb3f36adc9b3f8f9'
  is: '4129438382165'
  says: USDT held by Scroll's standard ERC20 gateway, in raw token units.
  for:
  - notes
- id: escrow-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf1af3b23de0a5ca3cab7261cb0061c0d779a5c7b'
  is: '3907017615715'
  says: USDC held by Scroll's USDC gateway, in raw token units.
  for:
  - notes
- id: escrow-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6625c6332c9f91f2d27c304e729b86db87a3f504'
  is: '132725821873502182915'
  says: wstETH held by Scroll's wstETH gateway, in raw token units.
  for:
  - notes
- id: escrow-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd8a791fe2be73eb6e6cf1eb0cb3f36adc9b3f8f9'
  is: '379805315'
  says: WBTC held by Scroll's standard ERC20 gateway, in raw token units.
  for:
  - notes
- id: escrow-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x67260a8b73c5b77b55c1805218a42a7a6f98f515'
  is: '55701598057834655132192'
  says: DAI held by Scroll's DAI gateway, in raw token units.
  for:
  - notes
- id: escrow-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd8a791fe2be73eb6e6cf1eb0cb3f36adc9b3f8f9'
  is: '2569026889957972256'
  says: weETH held by Scroll's standard ERC20 gateway, in raw token units.
  for:
  - notes
- id: escrow-reth
  call: '0xae78736cd615f374d3085123a210448e74fc6393'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd8a791fe2be73eb6e6cf1eb0cb3f36adc9b3f8f9'
  is: '3488656340747395088'
  says: rETH held by Scroll's standard ERC20 gateway, in raw token units.
  for:
  - notes
- id: escrow-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd8a791fe2be73eb6e6cf1eb0cb3f36adc9b3f8f9'
  is: '688924870658712573328'
  says: UNI held by Scroll's standard ERC20 gateway, in raw token units.
  for:
  - notes
- id: escrow-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd8a791fe2be73eb6e6cf1eb0cb3f36adc9b3f8f9'
  is: '2178807450984278964'
  says: AAVE held by Scroll's standard ERC20 gateway, in raw token units.
  for:
  - notes
- id: escrow-crv
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd8a791fe2be73eb6e6cf1eb0cb3f36adc9b3f8f9'
  is: '216098245128865133065'
  says: CRV held by Scroll's standard ERC20 gateway, in raw token units.
  for:
  - notes
- id: escrow-lusd
  call: '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd8a791fe2be73eb6e6cf1eb0cb3f36adc9b3f8f9'
  is: '670735457834987565074'
  says: LUSD held by Scroll's standard ERC20 gateway, in raw token units.
  for:
  - notes
  - whose
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000000d2a59fd7060460f07c30c2817b4e79576da01c6"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x00dfb6855747412fa70b8a75aaa4950f1deafaace9d2a4e9923ad2e1a3589928"
  says: "this contract's code hashes to this"
  for: [action, evidence-1, evidence-2, evidence-3, justification, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000051042e17894cd8f955439d4e22bb75b3943343c0"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x00dfb6855747412fa70b8a75aaa4950f1deafaace9d2a4e9923ad2e1a3589928"
  says: "so does the code of the contract the source lines are read at: the same code"
  for: [action, evidence-1, evidence-2, evidence-3, justification, what]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode), for 0x9f66505c
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review13 (0x9f66505c deployer, wrapper and caller trace; Scroll verifier registry reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
- study: top-callers-classification
  who: Review14 (verified source of the current verifier, verifier registry and bridge reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode), for 0x39854df3
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review01 (0x39854df3 creator, last caller trace, bytecode constants, verifier registry reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ScrollChain verifier() -> 0x4cea3e86, version 10 (latest and at batch 520,996) -> 0xb1541712, plonkVerifier() = this; repo valuer sums messenger+4 gateways to 25,850,916 USD, matching value.usd"
  claims: "a9093696c08b0ccacfdd7ae3d3c9e3fe3384857c71ae292b420ae6352ae0fa93"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: LUSD held by Scroll's standard ERC20 gateway, in raw token units., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "52b2461128fcf360ed321bc5cf9c72e50dbbd726e14205006d2ac78f5208a536"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "01399bc44e9be7ebf8f0e8f4e8aa5615280f71ab1c106ac40295ffa1e36e4f19"
related: []
---

## What happens

This contract checks Scroll bundle proofs with a Halo2/KZG verifier on BN254, accepting a proof when the final pairing check passes. A quantum attacker who recovers the setup trapdoor can forge a passing proof for false public values.

## Evidence

- [verify](https://etherscan.io/address/0x51042e17894cd8f955439d4e22bb75b3943343c0#code) packs the public values and commits into the proof and self-calls the Halo2 fallback.
- [The fallback](https://etherscan.io/address/0x51042e17894cd8f955439d4e22bb75b3943343c0#code) ends with a BN254 pairing precompile call that decides success.
- [The fallback](https://etherscan.io/address/0x51042e17894cd8f955439d4e22bb75b3943343c0#code) builds KZG commitments with BN254 ecmul and ecadd precompile calls.

## Reviewer notes

### Mechanism

OpenVmHalo2Verifier.verify (OpenVmHalo2Verifier.sol line 61) checks lengths and field ranges. It builds the proof with _constructProof (accumulator, appExeCommit, appVmCommit, 32 public-value bytes, suffix) and self-calls at line 98 into the snark-verifier Halo2Verifier fallback. The fallback computes MSMs with precompiles 0x7/0x6 (Halo2Verifier.sol lines 1910-1937) and runs the final BN254 pairing at line 2120. It requires result 1 at line 2121 and otherwise reverts at line 2124. Per kev's finding, ScrollChain reaches this contract through MultipleVersionRollupVerifier (version 10) and finalizes withdraw roots once it accepts a proof. A trapdoor-forged KZG opening passes this pairing check.

### Checks

- Etherscan shows source for 0x0d2a59fd7060460f07c30c2817b4e79576da01c6 only as a Similar Match of 0x51042e17894cd8f955439d4e22bb75b3943343c0 (OpenVmHalo2Verifier), which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: The contract holds no funds itself.
- Ruled out: The contract is not upgradeable; the fix is repointing in MultipleVersionRollupVerifier.
- Escrow: ScrollChain's verifier() names MultipleVersionRollupVerifier 0x4cea3e86, whose version-10 verifier 0xb1541712 calls this contract; batch 520,996, the last finalized, has a version-10 header. The messenger relays withdrawals against finalized withdraw roots, and the gateways pay only messages it relays. Value: the messenger's 9,534.06 ETH and the priced tokens of the standard ERC20, USDC, wstETH and DAI gateways at the block's Chainlink prices; dust under $1 and unpriced tokens left out.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: value set from 0 held to the Scroll bridge escrow this verifier guards ($25,850,916).
- 2026-12-13: whose: users (task #2283).
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
