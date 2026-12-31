---
id: contract-64f2095c-signer-key
format: 2
title: Swap executor trusts an ECDSA plan-signing key a quantum attacker could derive
status: confirmed
severity: LOW
justification: The key selects which plans run and the executor holds dust, so LOW; the deployer fixes it by redeploying.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64f2095cc11e4726078f4a64d4279c7e7fb7e6ec'
  code: decompiled
  code_url: code/0xda0657a2aed662768b54f6563002b813e3e369e9dd0d3ee97fc6bf97b75264b6.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Deploy an executor that checks a post-quantum plan signature or only trusts its router.
evidence_level: bytecode
checks:
- id: code
  code: '0x64f2095cc11e4726078f4a64d4279c7e7fb7e6ec'
  is: contract
  bytes: 17752
  says: the address holds 17,752 bytes of contract code
  for:
  - justification
  - what
- id: sel-execute
  selector: '0x64f2095cc11e4726078f4a64d4279c7e7fb7e6ec'
  fn: execute(address)
  says: execute(address) selector is in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-callbytes
  selector: '0x64f2095cc11e4726078f4a64d4279c7e7fb7e6ec'
  fn: callBytes(address,bytes)
  says: callBytes(address,bytes) selector is in the code
  for:
  - notes
- id: sel-univ3cb
  selector: '0x64f2095cc11e4726078f4a64d4279c7e7fb7e6ec'
  fn: uniswapV3SwapCallback(int256,int256,bytes)
  says: uniswapV3SwapCallback selector is in the code
  for:
  - notes
- id: signer-constant
  bytecode: "0x64f2095cc11e4726078f4a64d4279c7e7fb7e6ec"
  has: "4447696e7878c0fa2c581768f04c3871a9a57b76"
  says: "the plan signer 0x4447696e is a constant in the code"
  for: [what, evidence-1, justification, notes]
- id: real-swap
  tx: "0xfe1557f5d6271096cc6ecf208e9dbb0e79d305b5ef54737e8e44a606156edd0b"
  to: "0x111111125421ca6dc452d289314280a0f8842a65"
  ok: true
  says: "a swap that ran this executor"
  for: [what, evidence-2, notes]
- id: signed-route
  call: "0x111111125421ca6dc452d289314280a0f8842a65"
  data: "0x07ed237900000000000000000000000064f2095cc11e4726078f4a64d4279c7e7fb7e6ec000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000064f2095cc11e4726078f4a64d4279c7e7fb7e6ec000000000000000000000000116d4027bfcbdddf10ab9953259606765cb8580100000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000010a40768f54000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000002604c2b372955eb167bd0833d3aae8c14bc28e194f581fbc9e42b54dad0b0a4f14b437a3f51030fa861e46b2ee7aa6be48aae65b6cee6ab9dd2779760c5a10e834f0000000000000000000000000000000000000000000002020001ec0001b05120111111125421ca6dc452d289314280a0f8842a65a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4801449fda64bd000000000000000000000000000000000000000000000000000008457937ac800000000000000000000000004b8ff16b1d97a957a7c649f5b3517199cc8fa3580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000010c0989081fe800000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000d2555f203e0069160356000000000000000000008e9b82e001251fbbce3e6e1d3683bd92f2cadebdaa30d59b2c124657ebc3729538735917220cf881f99906ba328c05e7428998339ee7184885f3c992b5df9dbf000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004101c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200042e1a7d4d0000000000000000000000000000000000000000000000000000000000000000c061111111125421ca6dc452d289314280a0f8842a654a82836d"
  from: "0x116d4027bfcbdddf10ab9953259606765cb85801"
  is: "0x00000000000000000000000000000000000000000000000000010c0989081fe800000000000000000000000000000000000000000000000000000000000f4240"
  at: 23791385
  says: "run again one block earlier, the same swap passes"
  for: [what, evidence-2, notes]
- id: changed-route
  call: "0x111111125421ca6dc452d289314280a0f8842a65"
  data: "0x07ed237900000000000000000000000064f2095cc11e4726078f4a64d4279c7e7fb7e6ec000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000064f2095cc11e4726078f4a64d4279c7e7fb7e6ec000000000000000000000000116d4027bfcbdddf10ab9953259606765cb8580100000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000010a40768f54000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000002604c2b372955eb167bd0833d3aae8c14bc28e194f581fbc9e42b54dad0b0a4f14b437a3f51030fa861e46b2ee7aa6be48aae65b6cee6ab9dd2779760c5a10e834f0000000000000000000000000000000000000000000002020001ec0001b05120111111125421ca6dc452d289314280a0f8842a65a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4801449fda64bd000000000000000000000000000000000000000000000000000008457937ac800000000000000000000000004b8ff16b1d97a957a7c649f5b3517199cc8fa3580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000010c0989081fe800000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000d2555f203e0069160356000000000000000000008e9b82e001251fbbce3e6e1d3683bd92f2cadebdaa30d59b2c124657ebc3729538735917220cf881f99906ba328c05e7428998339ee7184885f3c992b5df9dbf000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004101c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200042e1a7d4d0000000000000000000000000000000000000000000000000000000000000000c061111111125421ca6dc452d289314280a0f8842a054a82836d"
  from: "0x116d4027bfcbdddf10ab9953259606765cb85801"
  reverts_with: "0xddb5de5e"
  at: 23791385
  says: "with one digit of the signed plan changed, the executor refuses it"
  for: [what, evidence-2, justification, notes]
- id: usdt-held
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x64f2095cc11e4726078f4a64d4279c7e7fb7e6ec"]
  is: "0"
  says: "it holds no USDT"
  for: [justification, what, notes]
- id: usdc-held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x64f2095cc11e4726078f4a64d4279c7e7fb7e6ec"]
  is: "0"
  says: "it holds no USDC"
  for: [justification, what, notes]
- id: weth-held
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x64f2095cc11e4726078f4a64d4279c7e7fb7e6ec"]
  is: "0"
  says: "it holds no WETH"
  for: [justification, what, notes]
- id: eth-held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x64f2095cc11e4726078f4a64d4279c7e7fb7e6ec"]
  is: "1"
  says: "it holds 1 wei"
  for: [justification, what, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review06 (Claude), 2026-11-17 review
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: re-run: a real 1inch swap passes a block earlier and is refused with one digit of its plan changed; the signer is a constant in the code, and the executor holds only dust."
  claims: "a79c212995b39981da8393837ffae137f80c75147a8beb94d2f06c3f72591e05"
related: []
---

## What happens

This unverified executor is called by the 1inch router through execute(address) and runs a swap plan after checking with ecrecover that a fixed key signed it. A quantum attacker who derives that key can make the executor run their own plans; they work on what the executor holds during the call.

## Evidence

- [The code](https://etherscan.io/address/0x64f2095cc11e4726078f4a64d4279c7e7fb7e6ec#code) holds the plan signer's address, 0x4447696e, as a constant, and the router enters it through execute(address).
- [A real swap](https://etherscan.io/tx/0xfe1557f5d6271096cc6ecf208e9dbb0e79d305b5ef54737e8e44a606156edd0b) through 1inch's router passes when run again. With one digit of the signed plan changed, the executor refuses it.

## Reviewer notes

### Mechanism

Traced swaps show this flow. Router 0x11111112… calls execute(address) (0x4b64e492) on the executor. The executor's first action is a STATICCALL to precompile 0x01, which recovers the immutable signer 0x4447696e…. That signer has no code and only signs off-chain. The executor then runs the plan: WETH deposit, approve, uniswapV3SwapCallback swaps and callBytes. It returns the output to the router, and the router enforces the user's minimum return. If the key is derived, a forged plan can only move what the executor holds during the call: the calling swap's input. At rest the executor holds dust.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Pooled funds at risk: executor holds dust
- Ruled out: Upgrade path: no proxy, no admin read

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: corrected after a second reading (#7059): the signer's constant and a real swap, run again as sent and changed, now back the claim.
