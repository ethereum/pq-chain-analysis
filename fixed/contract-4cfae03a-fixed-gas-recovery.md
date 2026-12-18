---
id: contract-4cfae03a-fixed-gas-recovery
format: 2
title: Oraclize consumer's fixed 3,000-gas ecrecover fails for every proof
status: candidate
severity: CRITICAL
justification: The 3,000 gas is a constant in the code, and the contract is not a proxy, so no update can change
  it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4cfae03ad849ca169720256feab7e095498a53f0'
  code: bytecode
  code_url: https://etherscan.io/address/0x4cfae03ad849ca169720256feab7e095498a53f0#code
  copies: 2
  family: 716b0b5366f06adecbb0dc933136abb2
  upgradeable: 'no'
  admin: '0xcfe47bb8f1c6cde04e4ba73a89747e7f62f98b36'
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
  bytecode: '0x4cfae03ad849ca169720256feab7e095498a53f0'
  has: 60006001610bb8f1
  says: a CALL to the ecrecover precompile with value 0 and a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: one
  code: '0x4cfae03ad849ca169720256feab7e095498a53f0'
  is: contract
  bytes: 18120
  says: the runtime code that holds the constant
  for:
  - justification
- id: cb
  selector: '0x4cfae03ad849ca169720256feab7e095498a53f0'
  fn: __callback(bytes32,string,bytes)
  says: the Oraclize callback that carries a proof
  for:
  - what
- id: cb2
  selector: '0x4cfae03ad849ca169720256feab7e095498a53f0'
  fn: __callback(bytes32,string)
  says: the plain Oraclize callback
  for:
  - what
- id: oar
  bytecode: '0x4cfae03ad849ca169720256feab7e095498a53f0'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the Oraclize address resolver constant
  for:
  - what
- id: paused
  call: '0x4cfae03ad849ca169720256feab7e095498a53f0'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4cfae03ad849ca169720256feab7e095498a53f0'
  is: 0
  says: it holds no ETH at the block
  for:
  - what
- id: s1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: first sender's count in 2021
  for:
  - what
- id: s1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: s2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: second sender's count in August 2021
  for:
  - what
- id: s2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: its count in January 2022
  for:
  - what
- id: s2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
- id: cb-sender
  call: '0x4cfae03ad849ca169720256feab7e095498a53f0'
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
- contract-eff22cb3-fixed-gas-recovery
---

## What happens

The contract takes Oraclize callbacks with proofs and calls ecrecover with a fixed 3,000 gas; under EIP-8151 that call fails for every signature. It holds no ETH and is not paused. Oraclize's two known callback senders have sent nothing since January 2022.

## Evidence

- [Bytecode](https://etherscan.io/address/0x4cfae03ad849ca169720256feab7e095498a53f0#code) holds CALL(3000, 0x01, 0), the ecrecover precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

The same code family as 0xeff22cb35a0fa3b1d00370b5d529d4541e231717 (the same code), whose reviewed card (contract-eff22cb3-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (bal) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-10: Written by script from the reviewed card of the same code (contract-eff22cb3-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
