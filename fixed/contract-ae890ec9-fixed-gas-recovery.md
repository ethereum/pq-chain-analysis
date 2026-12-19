---
id: contract-ae890ec9-fixed-gas-recovery
format: 2
title: Oraclize callback contract gives ecrecover a fixed 3,000 gas
status: candidate
severity: CRITICAL
justification: The recovery gets a constant 3,000 gas, below the 6,100 EIP-8151 needs, and the code has no upgrade
  path to change it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae890ec972bf7e77cf7de75afe5f3f4c4ba55d58'
  code: bytecode
  code_url: https://etherscan.io/address/0xae890ec972bf7e77cf7de75afe5f3f4c4ba55d58#code
  copies: 2
  family: fa18275320eedbaa38945525b96f7f66
  upgradeable: 'no'
  admin: '0x6a1e11e8877228dd8013faf433cce1900bff9e4c'
  name: null
value:
  usd: 0
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
evidence_level: bytecode
checks:
- id: fixed3000
  bytecode: '0xae890ec972bf7e77cf7de75afe5f3f4c4ba55d58'
  has: 60006001610bb8f1
  says: the code calls precompile 1 (ecrecover) with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: nodelegate
  storage: '0xae890ec972bf7e77cf7de75afe5f3f4c4ba55d58'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no EIP-1967 implementation is set
  for:
  - justification
  - what
- id: callback
  selector: '0xae890ec972bf7e77cf7de75afe5f3f4c4ba55d58'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Oraclize callbacks that carry a proof
  for:
  - justification
  - what
- id: callback2
  selector: '0xae890ec972bf7e77cf7de75afe5f3f4c4ba55d58'
  fn: __callback(bytes32,string)
  says: the contract takes plain Oraclize callbacks
  for:
  - what
- id: oar1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize sender 1 count at block 12,000,000
  for:
  - what
- id: oar1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: oar2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: Oraclize sender 2 count in August 2021
  for:
  - what
- id: oar2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: Oraclize sender 2 count in January 2022
  for:
  - what
- id: oar2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block since January 2022
  for:
  - what
- id: noupgrade
  selector: '0xae890ec972bf7e77cf7de75afe5f3f4c4ba55d58'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - justification
  - what
- id: oar
  bytecode: '0xae890ec972bf7e77cf7de75afe5f3f4c4ba55d58'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code holds the Oraclize resolver address, as an Oraclize consumer does
  for:
  - what
- id: cb-sender
  call: '0xae890ec972bf7e77cf7de75afe5f3f4c4ba55d58'
  fn: __callback(bytes32,string,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - x
  - '0x00'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the proof callback refuses a caller other than the oracle
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews: []
related:
- contract-a543d0ec-fixed-gas-recovery
---

## What happens

This contract takes Oraclize callbacks, one form carrying a proof. Its signature recovery gives the precompile a fixed 3,000 gas, so under EIP-8151 every recovery fails. The code cannot be upgraded. Oraclize's known callback senders have sent nothing since January 2022.

## Evidence

- The [runtime code](https://etherscan.io/address/0xae890ec972bf7e77cf7de75afe5f3f4c4ba55d58#code) holds PUSH2 0x0bb8 (3,000 gas), PUSH1 0x01 (ecrecover), then CALL.

## Reviewer notes

### Mechanism

The same code family as 0xa543d0ec7f52996684daed1552a70e0e84c962a3 (code hash 0xca9f9ee48d575832d4f2e242ce83e1c288f44e468f135e20e3e46325416e87c9), whose reviewed card (contract-a543d0ec-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-10: Written by script from the reviewed card of the same code (contract-a543d0ec-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
