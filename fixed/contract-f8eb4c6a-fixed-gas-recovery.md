---
id: contract-f8eb4c6a-fixed-gas-recovery
format: 2
title: Random-number relay rejects every oracle proof once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Its proof check gives the signature recovery a fixed 3,000 gas, so it always fails, and the code
  cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8eb4c6a19215234fe82cb375f60947a3be24c06'
  code: bytecode
  code_url: https://etherscan.io/address/0xf8eb4c6a19215234fe82cb375f60947a3be24c06#code
  copies: 2
  family: 78f599adbc8ee614a469f09594a331c7
  upgradeable: 'no'
  name: null
value:
  usd: 0
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Stop requesting randomness from this contract before EIP-8151 activates; its code cannot be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xf8eb4c6a19215234fe82cb375f60947a3be24c06'
  has: 60208160808360006001610bb8f1
  says: the code calls precompile 0x01 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: callback
  bytecode: '0xf8eb4c6a19215234fe82cb375f60947a3be24c06'
  has: 33600160a060020a03161415156101f257600080fd5b6101fd84848461051e565b60ff161561020a57600080fd
  says: the callback requires the oracle as sender and reverts unless the proof check returns 0
  for:
  - evidence-2
  - what
- id: deliver
  bytecode: '0xf8eb4c6a19215234fe82cb375f60947a3be24c06'
  has: 6000908152600560205260409020805477ffffffffffffffffffffffffffffffffffffffffffffffff191663ffffffff
  says: a request stores a target address and selector per query id, which the callback later calls
  for:
  - what
- id: oracle
  bytecode: '0xf8eb4c6a19215234fe82cb375f60947a3be24c06'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code holds the Oraclize address resolver as a constant
  for:
  - what
- id: no-proxy
  storage: '0xf8eb4c6a19215234fe82cb375f60947a3be24c06'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xf8eb4c6a19215234fe82cb375f60947a3be24c06'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: n-old-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the older callback sender's count at block 12,000,000
  for:
  - what
- id: n-old-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'the same count at the block: nothing sent since'
  for:
  - what
- id: n-new-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the newer sender's count at block 13,000,000
  for:
  - what
- id: n-new-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count at block 14,000,000 (2022-01-13)
  for:
  - what
- id: n-new-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'the same count at the block: nothing sent since January 2022'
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
- contract-8e2cf2d0-fixed-gas-recovery
---

## What happens

It asks Oraclize for random numbers and passes each to the requesting contract after checking the oracle's proof. The proof check gives the signature recovery a fixed 3,000 gas; under EIP-8151 every proof fails and delivery reverts. The oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0xf8eb4c6a19215234fe82cb375f60947a3be24c06#code) calls the recovery precompile with a constant 3,000 gas inside its proof check.
- The [callback](https://etherscan.io/address/0xf8eb4c6a19215234fe82cb375f60947a3be24c06#code) reverts unless the oracle sends it and the proof check returns success.

## Reviewer notes

### Mechanism

The same code family as 0x8e2cf2d061197e8eeccdbb292a4a61d8579cdd4d (code hash 0x152792c1d1d5a739b3b1f0e9db57b43277aa66614b956f30b4f63157fd4eab17), whose reviewed card (contract-8e2cf2d0-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-10: Written by script from the reviewed card of the same code (contract-8e2cf2d0-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
