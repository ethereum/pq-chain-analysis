---
id: contract-499ba551-fixed-gas-recovery
format: 2
title: 'Lucky-number game''s random draw stops at EIP-8151: fixed 3,000 gas'
status: candidate
severity: CRITICAL
justification: 'The 3,000 gas is a constant in code that cannot change: the address is no proxy and has no upgrade
  function.'
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x499ba5510c182e8a36fb357792f1c93401f39b97'
  code: bytecode
  code_url: https://etherscan.io/address/0x499ba5510c182e8a36fb357792f1c93401f39b97#code
  copies: 3
  family: f9496ef5df66913657977bd2ea94d43f
  upgradeable: 'no'
  admin: '0x5e063783fd4e3305d351420d3fe4624b95e8adc1'
  name: null
value:
  usd: 0
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Retire this game before EIP-8151 activates; the fixed gas in its signature check cannot be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x499ba5510c182e8a36fb357792f1c93401f39b97'
  has: 60208160808360006001610bb8f1
  says: the code calls address 0x01 with a constant 0x0bb8 (3,000) gas, the shape of Oraclize's safer_ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0x499ba5510c182e8a36fb357792f1c93401f39b97'
  fn: __callback(bytes32,string,bytes)
  says: the code has Provable's callback with a proof
  for:
  - evidence-2
  - what
- id: lucky
  call: '0x499ba5510c182e8a36fb357792f1c93401f39b97'
  fn: luckyNumber()(uint256)
  is: '888'
  says: the game's lucky number is 888
  for:
  - what
- id: oar
  bytecode: '0x499ba5510c182e8a36fb357792f1c93401f39b97'
  has: 731d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code holds Provable's mainnet resolver 0x1d3b...06ed
  for:
  - what
- id: no-proxy
  storage: '0x499ba5510c182e8a36fb357792f1c93401f39b97'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - evidence-2
  - justification
- id: no-upgrade
  selector: '0x499ba5510c182e8a36fb357792f1c93401f39b97'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x499ba5510c182e8a36fb357792f1c93401f39b97'
  is: '0'
  says: it holds no ETH at the block
  for:
  - what
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: Provable's first sender had sent 584,553 transactions by block 12,000,000
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: and none since
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the second sender was at 63,418 at block 13,000,000
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: it was at 63,426 at block 14,000,000 (January 2022)
  for:
  - what
- id: n2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: and has sent nothing since
  for:
  - what
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: the first known sender is not a registered callback address
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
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
- contract-92fd9f59-fixed-gas-recovery
---

## What happens

This investment game draws a lucky number from Provable's random proof, giving each signature check of the proof a fixed 3,000 gas; under EIP-8151 every check fails, so no draw completes. It holds no ETH, and Provable's two known callback senders, silent since early 2022, are not registered today.

## Evidence

- The [deployed code](https://etherscan.io/address/0x499ba5510c182e8a36fb357792f1c93401f39b97#code) calls the signature precompile at address 0x01 with a constant 3,000 gas.
- The [code](https://etherscan.io/address/0x499ba5510c182e8a36fb357792f1c93401f39b97#code) has Provable's proof callback and no proxy slot or upgrade function.

## Reviewer notes

### Mechanism

The same code family as 0x92fd9f597e43c1166b04bc39f9b4d139cc04802a (code hash 0xbc7af536715bbe4ae406cb40855174215793ecb9a20e63aa1a21e47fd8ee87bf), whose reviewed card (contract-92fd9f59-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (balance) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-10: Written by script from the reviewed card of the same code (contract-92fd9f59-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
