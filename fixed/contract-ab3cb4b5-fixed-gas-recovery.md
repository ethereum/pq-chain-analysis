---
id: contract-ab3cb4b5-fixed-gas-recovery
format: 2
title: Oracle callback contract's fixed-gas signature check fails under EIP-8151
status: candidate
severity: CRITICAL
justification: Gives the signature check a constant 3,000 gas and is not a proxy, so the code cannot be changed.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab3cb4b53f2c77efd6d3c0c0b002317b1825dc3a'
  code: bytecode
  code_url: https://etherscan.io/address/0xab3cb4b53f2c77efd6d3c0c0b002317b1825dc3a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5d51c0c611084c77097a9fc22e58f2acf4b0688d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move any use to a new contract whose proof check gives the signature precompile all its gas; this one cannot
  change.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0xab3cb4b53f2c77efd6d3c0c0b002317b1825dc3a'
  has: 60208160808360006001610bb8f1
  says: the runtime code calls 0x01 with constant gas 0x0bb8 (3,000)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cbsel
  selector: '0xab3cb4b53f2c77efd6d3c0c0b002317b1825dc3a'
  fn: __callback(bytes32,string,bytes)
  says: the code has the proof-carrying Provable callback
  for:
  - what
- id: noproxy
  storage: '0xab3cb4b53f2c77efd6d3c0c0b002317b1825dc3a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: noupgrade
  selector: '0xab3cb4b53f2c77efd6d3c0c0b002317b1825dc3a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xab3cb4b53f2c77efd6d3c0c0b002317b1825dc3a'
  is: 0
  says: no ETH held at the block
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: first known sender's count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: second known sender's count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: unchanged since block 14,000,000 (2022-01-13)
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
- who: r-ab3cb4b5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Provable proof consumer: constant 3,000-gas recovery in its code; the live owner can
    only transfer ownership; no proxy and no upgrade or setter for that call, so CRITICAL PQ-14 (fixed gas, no update
    path, whatever it holds); the oracle''s known senders have sent nothing since January 2022, which the card says.
    Re-rated from MEDIUM; holds 0 ETH. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode check shows CALL to precompile 0x01 with constant 0x0bb8 gas; callback selector present, no proxy slot or upgradeTo; balance and sender nonces match."
  claims: "dedec68b6e7b3180330cca4b67eb524c9e426a7c5d1f2c65589f34892ba7a674"
related: []
---

## What happens

This contract takes Provable (Oraclize) callbacks and checks their signatures with a constant 3,000 gas. Under EIP-8151 that check fails for every signature. It holds no ETH, and Provable's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0xab3cb4b53f2c77efd6d3c0c0b002317b1825dc3a#code) calls precompile 0x01 with a constant 3,000 gas (0x0bb8).

## Reviewer notes

### Mechanism

Unverified code (13,946 bytes). At offset 0x31d9 the code runs PUSH1 0x01 PUSH2 0x0bb8 CALL: a call to the ecrecover precompile with a constant 3,000 gas, then reads the output buffer as the recovered address (Oraclize's safer_ecrecover shape). The code has the selector of __callback(bytes32,string,bytes), the proof-carrying Provable callback, and of __callback(bytes32,string). Under EIP-8151 a recovery costs more than 3,000 gas, so the call fails and the recovered address is not the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: the EIP-1967 slot is empty, the code has no DELEGATECALL and no upgradeTo selector.
- Ruled out: user funds at stake: the address holds 0 ETH and no priced token at the block.

### Questions

- Unverified code: what the contract does when the proof check fails (revert, or a refund path) is not read here; no decompile was available.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
