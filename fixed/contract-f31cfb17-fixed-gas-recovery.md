---
id: contract-f31cfb17-fixed-gas-recovery
format: 2
title: Oracle proof check fails for good under the new signature recovery price
status: candidate
severity: CRITICAL
justification: The recovery gets a fixed 3,000 gas in code with no upgrade path, so every proof check fails.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf31cfb17f14cc8ef33fb4a0717d87f5a37c0ee69'
  code: bytecode
  code_url: https://etherscan.io/address/0xf31cfb17f14cc8ef33fb4a0717d87f5a37c0ee69#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6a1e11e8877228dd8013faf433cce1900bff9e4c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0xf31cfb17f14cc8ef33fb4a0717d87f5a37c0ee69'
  has: 60006001610bb8f1
  says: the code CALLs address 1 (ecrecover) with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: cbproof
  selector: '0xf31cfb17f14cc8ef33fb4a0717d87f5a37c0ee69'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Oraclize callbacks that carry a proof
  for:
  - what
- id: cbplain
  selector: '0xf31cfb17f14cc8ef33fb4a0717d87f5a37c0ee69'
  fn: __callback(bytes32,string)
  says: the contract takes plain Oraclize callbacks
  for:
  - what
- id: noupgrade
  selector: '0xf31cfb17f14cc8ef33fb4a0717d87f5a37c0ee69'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo function
  for:
  - justification
  - what
- id: noupgrade2
  selector: '0xf31cfb17f14cc8ef33fb4a0717d87f5a37c0ee69'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: no upgradeToAndCall function
  for:
  - justification
  - what
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize callback sender nonce in March 2021
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the same sender has sent nothing since
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: second callback sender nonce in August 2021
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its last transactions were before January 2022
  for:
  - what
- id: n2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: it has sent nothing since January 2022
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
- who: r-f31cfb17, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize/Provable consumer: its own code calls address 1 with a constant 3,000 gas
    for the callback proof, the proof result is required unconditionally, and no owner function (11-selector dispatch)
    turns it off; no proxy or upgrade: re-rated from MEDIUM to CRITICAL PQ-14. Holds 0 ETH; the oracle has sent
    nothing since January 2022. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode has PUSH 3000 gas, address 1, CALL (60006001610bb8f1); proof callback selector present, no upgrade selectors or proxy, nonces match on the node"
  claims: "c0940cfba096f6144c636b959a9ccedb53ecf496510d4ffb444ad5457ddb350f"
related: []
---

## What happens

This contract takes Oraclize (Provable) callbacks carrying a proof and checks it by recovering a signature. It gives that recovery a fixed 3,000 gas, so the change makes every proof check fail, and its code cannot be upgraded. The oracle's known callback senders have sent nothing since January 2022.

## Evidence

- The [contract code](https://etherscan.io/address/0xf31cfb17f14cc8ef33fb4a0717d87f5a37c0ee69#code) calls the recovery precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

Unverified code (18,834 bytes). At offset 0x43a9 the code pushes gas 0x0bb8 (3,000) and address 0x01 and CALLs the ecrecover precompile: the safer_ecrecover helper of the Oraclize API, used by its random-data proof verification. The dispatcher has __callback(bytes32,string,bytes) (0x38bbfa50) and __callback(bytes32,string) (0x27dc297e); the decompiler shows both gated on the oracle's callback address. Solidity drops internal functions nothing references, so the helper's presence means a path reaches it. Under EIP-8151 a recovery costs more than 3,000 gas, so the call fails and the proof check rejects every proof. owner() is an account with no code; the owner-only functions seen in the decompiled code start queries and transfer ownership, and none changes the gas or settles without the oracle.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade path: no upgradeTo or upgradeToAndCall selector, no proxy slots (tool facts).
- Ruled out: an owner path that settles without the oracle: none found in the decompiled code (lead only, unverified source).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
