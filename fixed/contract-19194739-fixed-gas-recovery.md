---
id: contract-19194739-fixed-gas-recovery
format: 2
title: Oraclize random-number consumer's proof check fails for every callback
status: candidate
severity: CRITICAL
justification: The proof check gives the recovery a fixed 3,000 gas and the contract has no function to change it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19194739775f65e410e07d55266f099c508ba0cd'
  code: bytecode
  code_url: https://etherscan.io/address/0x19194739775f65e410e07d55266f099c508ba0cd#code
  copies: 2
  family: 38524b81aa3f3a76260e149967d9a2d4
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
- id: gas
  bytecode: '0x19194739775f65e410e07d55266f099c508ba0cd'
  has: 60006001610bb8f1
  says: a CALL to precompile 0x01 with a constant gas of 3,000
  for:
  - evidence-1
  - justification
  - what
- id: proof
  selector: '0x19194739775f65e410e07d55266f099c508ba0cd'
  fn: __callback(bytes32,string,bytes)
  says: the contract has the Oraclize callback that carries a proof, __callback(bytes32,string,bytes)
  for:
  - justification
  - what
- id: query
  selector: '0x19194739775f65e410e07d55266f099c508ba0cd'
  fn: update()
  says: update() sends the Oraclize query
  for:
  - justification
  - what
- id: oar
  storage: '0x19194739775f65e410e07d55266f099c508ba0cd'
  slot: '0x0'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: slot 0 holds the Oraclize address resolver
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x19194739775f65e410e07d55266f099c508ba0cd'
  is: '0'
  says: it holds no ETH at the block
  for:
  - what
- id: oldone
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize sender nonce at block 12,000,000
  for:
  - what
- id: oldnow
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'same nonce at the block: no transaction since'
  for:
  - what
- id: newone
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: Provable sender nonce at block 14,000,000 (January 2022)
  for:
  - what
- id: newnow
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'same nonce at the block: no transaction since'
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
- contract-857ad4f3-fixed-gas-recovery
---

## What happens

It asks Oraclize for a random number and checks the proof on the callback. Its signature recovery gets a fixed 3,000 gas, too little after the change, so every proved callback fails. It holds nothing, and the oracle's known callback senders have sent nothing since January 2022.

## Evidence

- The [contract's code](https://etherscan.io/address/0x19194739775f65e410e07d55266f099c508ba0cd#code) calls the recovery precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

The same code family as 0x857ad4f3f15c65f5519eedf5f904a499a1658c32 (the same code), whose reviewed card (contract-857ad4f3-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (oar, eth) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-10: Written by script from the reviewed card of the same code (contract-857ad4f3-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
