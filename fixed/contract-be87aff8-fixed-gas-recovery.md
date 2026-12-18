---
id: contract-be87aff8-fixed-gas-recovery
format: 2
title: Oracle random-number consumer cannot accept proofs once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Its proof check gives signature recovery a fixed 3,000 gas, and the code has no way to change it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe87aff8814d4a465ad04c47ec2570ca9ef15b36'
  code: bytecode
  code_url: https://etherscan.io/address/0xbe87aff8814d4a465ad04c47ec2570ca9ef15b36#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xbe87aff8814d4a465ad04c47ec2570ca9ef15b36'
  has: 60006001610bb8f1
  says: a CALL to precompile 0x01 with value 0 and a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: no-proxy
  storage: '0xbe87aff8814d4a465ad04c47ec2570ca9ef15b36'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - what
- id: no-upgrade
  selector: '0xbe87aff8814d4a465ad04c47ec2570ca9ef15b36'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
  - what
- id: cb
  selector: '0xbe87aff8814d4a465ad04c47ec2570ca9ef15b36'
  fn: __callback(bytes32,string,bytes)
  says: the code takes the Oraclize callback with a proof
  for:
  - justification
  - what
- id: update
  selector: '0xbe87aff8814d4a465ad04c47ec2570ca9ef15b36'
  fn: update()
  says: the code has the update() function that sends the query
  for:
  - what
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: first callback sender's count in 2021
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: second sender's count in August 2021
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: its count in January 2022
  for:
  - what
- id: n2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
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
reviews:
- who: r-be87aff8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize proof consumer: its only recovery call gives address 1 a constant 3,000 gas,
    and it has no owner, setter or upgrade function: re-rated from MEDIUM to CRITICAL PQ-14 (fixed gas, no update
    path). Holds 0 ETH; the oracle''s senders have sent nothing since January 2022, which the card says. Stays a
    candidate (bytecode only, with its questions). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode has the constant 3,000-gas CALL to precompile 0x01 (60006001610bb8f1); no proxy slot, no upgradeTo; callback and update selectors present; sender nonces match."
  claims: "756d381a4873f49a0061bc0a90ae70e0a873ed5ab20756c9a836aafe48d6c3cf"
related: []
---

## What happens

It asks the Oraclize (Provable) oracle for data and accepts the answer with a proof by callback. Its proof check gives signature recovery a fixed 3,000 gas, which fails under EIP-8151, and the code cannot change. The oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0xbe87aff8814d4a465ad04c47ec2570ca9ef15b36#code) calls the recovery precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

Unverified bytecode with three entry points: __callback(bytes32,string), __callback(bytes32,string,bytes) and update(). The proof path reaches a CALL to precompile 0x01 with value 0 and constant gas 0x0bb8 (bytes 60006001610bb8f1), the Oraclize safer_ecrecover helper. Under EIP-8151 a recovery costs 3,200 to 6,100 gas, so the call fails and every proof fails verification. No proxy slot, no DELEGATECALL, no upgrade or owner function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: no EIP-1967 slot, no upgradeTo selector, and the code exposes only the two callbacks and update()
- Ruled out: a second recovery with enough gas: the only 0x0bb8 push in the code is this call

### Questions

- Who relies on this contract and what its update() feeds: it holds nothing and the dossier shows no calls; that needs logs or history.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
