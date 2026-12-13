---
id: contract-325a9747-fixed-gas-recovery
format: 2
title: Oraclize proof check gives signature recovery a fixed 3,000 gas
status: candidate
severity: CRITICAL
justification: The 3,000 gas is a constant in code that cannot be upgraded, so every proof check fails.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x325a974773be98a4291f67547a292decc43b3a02'
  code: bytecode
  code_url: https://etherscan.io/address/0x325a974773be98a4291f67547a292decc43b3a02#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa0cb1378459c42c9765c53038d0d619991d56fd4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a replacement contract whose proof check forwards enough gas to signature recovery, and move users
  to it.
evidence_level: bytecode
checks:
- id: gas3000
  bytecode: '0x325a974773be98a4291f67547a292decc43b3a02'
  has: 60006001610bb8f1
  says: the code calls precompile 0x01 with a fixed 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: oar
  bytecode: '0x325a974773be98a4291f67547a292decc43b3a02'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code holds the Oraclize resolver address
  for:
  - evidence-1
  - what
- id: cb-sel
  selector: '0x325a974773be98a4291f67547a292decc43b3a02'
  fn: __callback(bytes32,string,bytes)
  says: the code has the Oraclize callback with a proof
  for:
  - what
- id: cb-only
  call: '0x325a974773be98a4291f67547a292decc43b3a02'
  fn: __callback(bytes32,string,bytes)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - x
  - '0x00'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: only the oracle's callback sender may call the callback
  for:
  - what
- id: noproxy
  bytecode: '0x325a974773be98a4291f67547a292decc43b3a02'
  has: 3659cfe6
  absent: true
  says: the code has no upgradeTo selector
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x325a974773be98a4291f67547a292decc43b3a02'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: sender1
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: an oracle sender's nonce at block 12,000,000
  for:
  - what
- id: sender1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the same nonce at the block
  for:
  - what
- id: sender2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: the other oracle sender's nonce in January 2022
  for:
  - what
- id: sender2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the same nonce at the block
  for:
  - what
- id: implslot
  storage: '0x325a974773be98a4291f67547a292decc43b3a02'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - notes

- id: adminslot
  storage: '0x325a974773be98a4291f67547a292decc43b3a02'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-325a9747, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize consumer: the proof''s recovery is a CALL to precompile 0x01 with a constant
    3,000 gas, the only recovery; no proxy or upgrade. Re-rated MEDIUM -> CRITICAL PQ-14 (fixed gas, no update path;
    holds 0 ETH). The callback is shut today (the connector accepts neither known sender) but can reopen, since
    the connector''s admin can add a sender back. Candidate: bytecode evidence and the #662 family question. Refuter
    agreed; reader added only the family question.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Oraclize proof check calls precompile 1 with literal 3,000 gas (60006001610bb8f1); callback is oracle-only and upgradeTo is absent, so no update path"
  claims: "1378cd7a68e14b2afa93678e8e8e75865df4bd55316d04dbbd8a3dc613640498"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gas3000 re-run: one literal-3,000 CALL to precompile 1 (60006001610bb8f1); upgradeTo absent (noproxy) and the callback reverts for a non-oracle sender, so the constant cannot change"
  claims: "d268a62f6eb9066317f9946ffd2bd1b66d33164d63bd8f4d821acd30c5ef227a"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: candidate: every stated claim holds; value.whose could not be established from the code and the chain, so it is empty and the open question records what is missing."
  claims: "7f30756e22b18e07159552eebaa404ff5953147c14ab06cf94dedb8bb9d2caf8"
related: []
---

## What happens

This unverified contract takes Oraclize (Provable) callbacks and checks their proofs by recovering signatures with exactly 3,000 gas. Under the change a recovery needs more, so every proof check fails; the oracle's known senders have sent nothing since January 2022, and the contract holds no ETH.

## Evidence

- [Bytecode](https://etherscan.io/address/0x325a974773be98a4291f67547a292decc43b3a02#code) calls the recovery precompile with 3,000 gas and holds the Oraclize resolver address.

## Reviewer notes

### Mechanism

The bytecode holds the standard Oraclize API: the resolver address constant 0x1d3b2638... and the three-argument __callback(bytes32,string,bytes), which reverts with 'Sender must be Oraclize' for any other caller. Its random-number proof verification recovers signatures through a CALL to precompile 0x01 with the literal gas 0x0bb8 (PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL). The code has no DELEGATECALL and no upgrade selector, so the literal cannot change. Once a recovery costs up to 6,100 gas the call runs out of gas, the recovery returns nothing, and every proof fails.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade path: the code has no DELEGATECALL and no upgrade selector, and the proxy slots are empty.
- Ruled out: an inverted proof require: not readable without verified source; the callback does reach the oracle check (it reverts for a non-oracle sender).
- Ruled out: whose money is at stake: the contract holds 0 ETH at the block and its users cannot be read from bytecode, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: confirmed at block 26,438,999 for #884: one literal-3,000 CALL to precompile 1 (60006001610bb8f1), no DELEGATECALL, the EIP-1967 implementation and admin slots are zero and upgradeTo is absent, so the constant cannot change; PQ-14 with no update path is CRITICAL whatever it holds.

### Questions

- Whose money is at stake? The code is unverified bytecode and holds nothing at the block; no call or source shows who sends the random-number requests or who owns the balance.
