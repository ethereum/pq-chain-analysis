---
id: contract-a8956a6c-fixed-gas-recovery
format: 2
title: Token game's random-number proof check fails for everyone under EIP-8151
status: candidate
severity: CRITICAL
justification: The proof's signature check gets a fixed 3,000 gas, so it always fails once it costs more; the code
  cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8956a6ca605f16aec8e72848655fae24cf032d9'
  code: bytecode
  code_url: https://etherscan.io/address/0xa8956a6ca605f16aec8e72848655fae24cf032d9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x67decb8b210254841fa74b51a0367cbcaf168589'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire this game and deploy a new one that gives the signature check all the gas it needs.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xa8956a6ca605f16aec8e72848655fae24cf032d9'
  has: 60006001610bb8f192508051
  says: the call to precompile 0x01 gets a constant 3,000 gas and its output is read whatever the result
  for:
  - action
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0xa8956a6ca605f16aec8e72848655fae24cf032d9'
  fn: __callback(bytes32,string,bytes)
  says: the code has the oracle's callback that carries a proof
  for:
  - what
- id: session-key
  bytecode: '0xa8956a6ca605f16aec8e72848655fae24cf032d9'
  has: abaa5f3e
  says: the code asks the oracle for its randomDS session key hash, used for Ledger random-number proofs
  for:
  - what
- id: oar
  bytecode: '0xa8956a6ca605f16aec8e72848655fae24cf032d9'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code names the mainnet Oraclize address resolver
  for:
  - what
- id: ledger-failed
  bytecode: '0xa8956a6ca605f16aec8e72848655fae24cf032d9'
  has: 52657175657374696e67206e6577
  says: the code has a failure branch that re-requests the random number
  for:
  - what
- id: no-proxy
  storage: '0xa8956a6ca605f16aec8e72848655fae24cf032d9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - evidence-2
  - justification
- id: no-upgrade
  selector: '0xa8956a6ca605f16aec8e72848655fae24cf032d9'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xa8956a6ca605f16aec8e72848655fae24cf032d9'
  fn: owner()(address)
  is: '0x67decb8b210254841fa74b51a0367cbcaf168589'
  says: the game's owner at the block
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa8956a6ca605f16aec8e72848655fae24cf032d9'
  is: '0'
  says: the game holds no ETH
  for:
  - what
- id: oraclize-a-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: an oracle sender's count at block 12,000,000
  for:
  - what
- id: oraclize-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: oraclize-b-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the other oracle sender's count in August 2021
  for:
  - what
- id: oraclize-b-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: oraclize-b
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
- who: r-a8956a6c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified token game (BULLSHITTOKEN) whose Oraclize proof check gives ecrecover a fixed 3,000
    gas; under EIP-8151 every proof fails and no roll settles. Not a proxy, no upgrade; addGame, forceRoll and takeAll
    cannot settle a roll without the proof: PQ-14, CRITICAL from MEDIUM by the fixed-gas rule. Holds 0 ETH, so a
    roll reverts today, but anyone can fund it and the connector is live. Refuter agrees. Candidate at bytecode
    level.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the only 0x01 call gets a fixed 3,000 gas inside the Oraclize proof check; not a proxy, no upgrade; owner functions cannot settle a roll"
  claims: "cdbe801997011cea426d3349d5ab6933252acdd0ffeee2f502cf6cf110f5c88a"
related: []
---

## What happens

This token's betting game asks the Oraclize oracle for random numbers and checks the Ledger proof sent back. Its signature check gets a fixed 3,000 gas, so under EIP-8151 every proof fails and no roll resolves. It holds no ETH, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0xa8956a6ca605f16aec8e72848655fae24cf032d9#code) calls the signature check with a constant 3,000 gas and reads its output whether or not it succeeded.
- The [code](https://etherscan.io/address/0xa8956a6ca605f16aec8e72848655fae24cf032d9#code) is not a proxy and has no upgrade function, so the gas amount cannot change.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompiler's output. The callback __callback(bytes32,string,bytes) (selector 0x38bbfa50) checks the 'LP' proof prefix and verifies the Oraclize randomDS proof; the code also calls randomDS_getSessionPubKeyHash on the connector. The proof's signature routine at offset 0x480b (reached from 0x3c11 and 0x3cc9) stores hash, v, r, s and calls precompile 0x01 with a constant 3,000 gas (PUSH1 0x01 PUSH2 0x0bb8 CALL), keeps the success flag apart and reads the output word, which on failure still holds the hash. Under EIP-8151 a recovery costs 3,200 or 6,100 gas, so the call fails, the read address never matches the Ledger key, and the proof is rejected; the game then takes its failure branch (events with 'Stopping' and 'Requesting new') and never pays a winner. There is no proxy slot, no DELEGATECALL and no upgrade function, so nobody can change the gas amount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade path: the EIP-1967 slot is empty and upgradeTo is absent.
- Ruled out: failure handled by a second path: the routine reads the output buffer regardless of the call's success flag; no other recovery site exists in the code (one 3,000-gas call to 0x01).
- Ruled out: path closed for good: the connector's owner could register a callback sender again, so the callback path is not shown closed; it is dormant (oracle senders silent since January 2022, contract holds 0 ETH).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
