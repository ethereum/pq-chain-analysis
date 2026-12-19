---
id: contract-bff848f0-fixed-gas-recovery
format: 2
title: Coin-flip game checks an Oraclize proof with a fixed 3,000 gas to the precompile
status: candidate
severity: CRITICAL
justification: A fixed 3,000-gas call recovers the proof signer; the code has no upgrade path, so every proof fails
  for good.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbff848f0256ea509cc38d1a255a22156571b6178'
  code: bytecode
  code_url: https://etherscan.io/address/0xbff848f0256ea509cc38d1a255a22156571b6178#code
  copies: 6
  family: b7b87df5355d43eee49107111bc0f29b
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
- id: fixedgas
  bytecode: '0xbff848f0256ea509cc38d1a255a22156571b6178'
  has: 60006001610bb8f1
  says: a CALL to address 1 with value 0 and a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0xbff848f0256ea509cc38d1a255a22156571b6178'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes the Oraclize callback that carries a proof
  for:
  - justification
  - what
- id: deposit
  selector: '0xbff848f0256ea509cc38d1a255a22156571b6178'
  fn: deposit()
  says: the contract takes deposits
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbff848f0256ea509cc38d1a255a22156571b6178'
  is: '0'
  says: it holds no ETH at the block
  for:
  - what
- id: oar1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: first known callback sender's count in 2021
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
  says: second known callback sender's count in August 2021
  for:
  - what
- id: oar2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: oar2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged since January 2022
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
- contract-5fbce55c-fixed-gas-recovery
---

## What happens

This unverified game takes deposits and settles through an Oraclize callback that carries a proof. It recovers the proof's signer with a fixed 3,000 gas, so after the change every proof check fails. It holds no ETH, and the oracle's known callback senders have sent nothing since January 2022.

## Evidence

- The [runtime code](https://etherscan.io/address/0xbff848f0256ea509cc38d1a255a22156571b6178#code) calls the recovery precompile (address 1) with a constant 3,000 gas.

## Reviewer notes

### Mechanism

The same code family as 0x5fbce55cb14b2c99e611a26a9066e77e6d3ae55f (code hash 0x5270e804d2e090a9d1c705b4c202df515de55d40df85cc5ccfa9f7f5d323e319), whose reviewed card (contract-5fbce55c-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (bal) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-10: Written by script from the reviewed card of the same code (contract-5fbce55c-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
