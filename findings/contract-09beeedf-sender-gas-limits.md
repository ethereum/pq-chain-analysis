---
id: contract-09beeedf-sender-gas-limits
format: 2
title: Bridge batch submissions with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real batch submission runs out of gas at its sender's limit under the change; its sender can raise
  the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  code: bytecode
  code_url: https://etherscan.io/address/0x09beeedf51aa45718f46837c94712d89b157a9d3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 67
  basis: held
activity:
  txs_90d: 136
impact: liveness
action: Re-estimate the gas limit of batch submissions under EIP-8151 before it activates; today's margins are too
  small.
evidence_level: executed
checks:
- id: code
  code: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  is: contract
  says: the address holds contract code
  for:
  - what
- id: rec
  bytecode: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls precompile 0x01 (ecrecover) with STATICCALL forwarding all remaining gas (PUSH1 0x01 ...
    GAS STATICCALL)
  for:
  - evidence-2
  - justification
  - what
- id: sel
  bytecode: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  has: 638690ff98
  says: the code dispatches selector 0x8690ff98, the batch submission function the cited transaction calls
  for:
  - what
- id: tx
  tx: '0x36b9edf535d47558d358793fc4f370520845e2e47ab92446c0f093b69c542e2c'
  to: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  ok: true
  says: a real batch submission sent to this bridge succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: out
  logs: '0x4c11249814f11b9346808179cf06e71ac328c1b5'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000009beeedf51aa45718f46837c94712d89b157a9d3'
  from: 26421213
  to: 26421213
  min: 1
  says: in the block of that submission the bridge sent ORAI tokens out
  for:
  - what
- id: r-today
  replay: '0x36b9edf535d47558d358793fc4f370520845e2e47ab92446c0f093b69c542e2c'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - evidence-1
  - justification
  - what
- id: r-8151
  replay: '0x36b9edf535d47558d358793fc4f370520845e2e47ab92446c0f093b69c542e2c'
  run: eip8151
  ok: false
  says: under EIP-8151 the same transaction, with its own gas limit, fails
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender-eoa
  code: '0x10049c176e29f1ab862cfd9595b743ccbc5f6e09'
  is: empty
  says: the sender of the cited submission is an account without code, which set its own gas limit
  for:
  - action
  - justification
- id: sender-nonce
  nonce: '0x10049c176e29f1ab862cfd9595b743ccbc5f6e09'
  min: 354
  says: the sender is a live account that has sent hundreds of transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-09beeedf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified ORAI bridge (Gravity fork): a real batch submission used 96,063 of a 101,091 limit and
    runs out of gas under EIP-8151 in the study''s replay; three recoveries cost up to 9,300 more; the sender sets
    its own limit, so LOW PQ-18, candidate until a more-gas replay is recorded. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode calls precompile 0x01 with all gas; submission 0x36b9 succeeded with 96,063 of 101,091 from a live plain sender; the study's replay runs out under EIP-8151"
  claims: "c31c10107ef3d0e80c294ae63d8f4c4c82ed5b1b2b47298964e270f033fbab6a"
related: []
---

## What happens

This bridge pays out token batches when a submission carries ECDSA signatures, each recovered with all remaining gas. A real batch submission that succeeded with its sender's gas limit runs out of gas when replayed under EIP-8151.

## Evidence

- [This batch submission](https://etherscan.io/tx/0x36b9edf535d47558d358793fc4f370520845e2e47ab92446c0f093b69c542e2c) succeeded; replayed under EIP-8151 with the same gas limit it runs out of gas.
- The [contract's code](https://etherscan.io/address/0x09beeedf51aa45718f46837c94712d89b157a9d3#code) calls the signature recovery with all remaining gas, not a fixed amount.

## Reviewer notes

### Mechanism

The code is unverified; this was read from its bytecode. Function 0x8690ff98 takes a batch with the signer set (addresses, powers) and v, r, s signatures; for each signature it builds the precompile input and calls address 0x01 with STATICCALL forwarding GAS (bytecode offset 0x1683-0x1699), so no gas amount is fixed in the code. Transaction 0x36b9edf5 (block 26,421,213) from the EOA 0x10049c17 with a gas limit of 101,091 (read with cast) recovered three signatures and sent ORAI out of the bridge; it used 96,063 gas. On the fork engine its unmodified run reproduces the receipt, and under EIP-8151 it fails with OutOfGas having used all 101,091. The sender, an EOA, chose the limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery STATICCALL forwards GAS (bytecode check); the other two STATICCALLs in the code are token balanceOf reads, also with GAS.
- Ruled out: a signer with real code: the three recovered addresses in the window have no code at the block (dossier signers); this card is only about the gas limit, and any migration notice for the signers is a separate row.
- Ruled out: the contract being dormant: the cited transaction is at block 26,421,213, about 17,800 blocks before the pinned block, and the dossier counts 136 transactions in the 90 days to it.

### Questions

- The study's replay record has no run of transaction 0x36b9edf5 with more gas under EIP-8151; that more gas makes it succeed rests on the code forwarding all gas to the recovery, so how much more this transaction needs is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
