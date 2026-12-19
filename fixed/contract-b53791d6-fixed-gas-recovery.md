---
id: contract-b53791d6-fixed-gas-recovery
format: 2
title: Oraclize random-number consumer can never verify a proof once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Its signature check uses a constant 3,000 gas, and no proxy or upgrade can change it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb53791d60a3b95a4e0de1bc979b51fe31bd9d6f4'
  code: bytecode
  code_url: https://etherscan.io/address/0xb53791d60a3b95a4e0de1bc979b51fe31bd9d6f4#code
  copies: 2
  family: 07ca3dcc7061edfbfbf90c8ca3fa5d97
  upgradeable: 'no'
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
- id: fixed-gas
  bytecode: '0xb53791d60a3b95a4e0de1bc979b51fe31bd9d6f4'
  has: 60808360006001610bb8f1
  says: the code calls the recovery precompile 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback-proof
  selector: '0xb53791d60a3b95a4e0de1bc979b51fe31bd9d6f4'
  fn: __callback(bytes32,string,bytes)
  says: the code has the Oraclize callback that carries a proof
  for:
  - what
- id: oraclize-net
  bytecode: '0xb53791d60a3b95a4e0de1bc979b51fe31bd9d6f4'
  has: 6574685f6d61696e6e6574
  says: the code holds the Oraclize API's network name eth_mainnet
  for:
  - what
- id: no-proxy
  storage: '0xb53791d60a3b95a4e0de1bc979b51fe31bd9d6f4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xb53791d60a3b95a4e0de1bc979b51fe31bd9d6f4'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: oraclize-a-old
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: the first known Oraclize sender's count at block 12,000,000
  for:
  - what
- id: oraclize-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known Oraclize sender sent nothing since block 12,000,000
  for:
  - what
- id: oraclize-b-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the second known Oraclize sender's count in August 2021
  for:
  - what
- id: oraclize-b-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: the second known Oraclize sender's count in January 2022
  for:
  - what
- id: oraclize-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known Oraclize sender sent nothing since January 2022
  for:
  - what
- id: oar
  bytecode: '0xb53791d60a3b95a4e0de1bc979b51fe31bd9d6f4'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code holds the Oraclize resolver address, as an Oraclize consumer does
  for:
  - what
- id: cb-sender
  call: '0xb53791d60a3b95a4e0de1bc979b51fe31bd9d6f4'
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
- contract-7c2dc5ec-fixed-gas-recovery
---

## What happens

This unverified contract waits on Oraclize callbacks that carry a proof. Its signature check calls the recovery with a constant 3,000 gas, so under EIP-8151 every check fails for everyone. The oracle's known senders have sent nothing since January 2022.

## Evidence

- The [bytecode](https://etherscan.io/address/0xb53791d60a3b95a4e0de1bc979b51fe31bd9d6f4#code) calls address 0x01 with a constant 3,000 gas (PUSH1 0x01 PUSH2 0x0bb8 CALL, the CALL at 0x3b5e).

## Reviewer notes

### Mechanism

The same code family as 0x7c2dc5eceb8e4a277d99cd6e7631a050c1513f13 (the same code), whose reviewed card (contract-7c2dc5ec-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-10: Written by script from the reviewed card of the same code (contract-7c2dc5ec-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
