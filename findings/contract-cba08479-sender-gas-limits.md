---
id: contract-cba08479-sender-gas-limits
format: 2
title: Calls to this unverified contract that send tight gas fail under EIP-8151
status: confirmed
severity: LOW
justification: A call with little spare gas fails once recovery costs more; the sender fixes it with a higher gas
  limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcba0847962bca2050733f3c689b75bd297daa9dc'
  code: decompiled
  code_url: code/0x1db448dde69f9433e9c07b9c8a95a8a3a2ce0afef02fa07d51330d15344c83ee.sol
  copies: 1
  admin: '0x3d03a6427d9eeb1620d210924a8d4ceb0dc1b152'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 37
impact: liveness
action: Re-estimate the gas limit of calls to this contract under EIP-8151, which charges up to 3,100 more per signature
  recovery.
evidence_level: executed
checks:
- id: selector
  bytecode: '0xcba0847962bca2050733f3c689b75bd297daa9dc'
  has: 637556a6ea
  says: the runtime code dispatches selector 0x7556a6ea (PUSH4)
  for:
  - what
- id: forward-gas
  bytecode: '0xcba0847962bca2050733f3c689b75bd297daa9dc'
  has: 5afa
  says: a STATICCALL is preceded by GAS, so it forwards all remaining gas
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcba0847962bca2050733f3c689b75bd297daa9dc'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
- id: tx
  tx: '0xfd6c070387fb0b3cc30653bd20340438fb364028093b701a5e13efa87d1769f7'
  to: '0xcba0847962bca2050733f3c689b75bd297daa9dc'
  ok: true
  says: the real call to this contract succeeded
  for:
  - evidence-1
- id: replay-today
  replay: '0xfd6c070387fb0b3cc30653bd20340438fb364028093b701a5e13efa87d1769f7'
  run: today
  ok: true
  says: replayed as it is today, the call succeeds
  for:
  - evidence-1
  - justification
  - what
- id: replay-8151
  replay: '0xfd6c070387fb0b3cc30653bd20340438fb364028093b701a5e13efa87d1769f7'
  run: eip8151
  ok: false
  says: replayed with EIP-8151 and the same gas limit, the call runs out of gas
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cba08479, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: kept
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-18 fits: selector 0x7556a6ea and GAS-before-STATICCALL (5afa) checked, no fixed gas, no ETH held, tx succeeded; margin 2,343 gas is under the extra 3,100."
  claims: "3a6b5ddeedf6d1a5fcb69e1259f2e99d56252b1bbc21efd389363b5a216c43c4"
related: []
---

## What happens

A call to this contract with selector 0x7556a6ea recovers signatures with ECDSA and forwards all remaining gas to the precompile. A real call sent with a tight gas limit succeeds today and runs out of gas under EIP-8151. The contract holds no ETH.

## Evidence

- [Real call](https://etherscan.io/tx/0xfd6c070387fb0b3cc30653bd20340438fb364028093b701a5e13efa87d1769f7) to selector 0x7556a6ea; its sender gave 52,078 gas.

## Reviewer notes

### Mechanism

Unverified code, read from the decompiler and the bytecode. The 0x7556a6ea function recovers a stored signature with ecrecover and compares it with the caller. Every STATICCALL to the precompile is preceded by GAS, so no gas amount is fixed in the code. The replayed call used 49,735 gas today against a 52,078 limit, a margin of 2,343, less than the extra 3,100 a recovery can cost under EIP-8151; with the change the run uses the whole limit and runs out of gas. The dossier lists no replay with extra gas, so that more gas fixes it rests on the code forwarding all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount in the code: every STATICCALL in the runtime code is preceded by GAS.
- Ruled out: a signer with real code: both recovered addresses had no code at the call (the sender's nonce is 6035).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
