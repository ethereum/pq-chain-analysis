---
id: contract-5a15b2d3-fixed-gas-recovery
format: 2
title: Oraclize game gives recovery a fixed 3,000 gas; fails under EIP-8151
status: candidate
severity: CRITICAL
justification: The 3,000 gas is a constant in code that cannot be upgraded, so no setting can raise it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a15b2d328723e400776cc502ea41cd58ae771e0'
  code: bytecode
  code_url: https://etherscan.io/address/0x5a15b2d328723e400776cc502ea41cd58ae771e0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5306cfeb65e097a37cc10424d8a9588f1073f088'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: gas3000
  bytecode: '0x5a15b2d328723e400776cc502ea41cd58ae771e0'
  has: 60006001610bb8f1
  says: the code calls the ecrecover precompile (address 1) with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0x5a15b2d328723e400776cc502ea41cd58ae771e0'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Oraclize callbacks with a proof
  for:
  - what
- id: nodelegate
  selector: '0x5a15b2d328723e400776cc502ea41cd58ae771e0'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5a15b2d328723e400776cc502ea41cd58ae771e0'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: oar1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize sender nonce at block 12,000,000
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
  says: Oraclize sender nonce at block 13,000,000
  for:
  - what
- id: oar2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: nonce in January 2022
  for:
  - what
- id: oar2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged since January 2022
  for:
  - what
- id: oar
  bytecode: '0x5a15b2d328723e400776cc502ea41cd58ae771e0'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code holds the Oraclize resolver address, as an Oraclize consumer does
  for:
  - what
- id: cb-sender
  call: '0x5a15b2d328723e400776cc502ea41cd58ae771e0'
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
reviews:
- who: r-5a15b2d3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Unverified Oraclize consumer: its recovery routine calls the precompile with a constant 3,000 gas,
    so every proof signature fails under EIP-8151; no proxy, no upgrade. Kept CRITICAL PQ-14 (fixed gas, no update
    path, whatever it holds; it holds no ETH; Oraclize''s known senders silent since January 2022, stated on the
    card). Refuter agreed but noted it had not traced the callback to the recovery; the reader added two checks
    backing the Oraclize link (the code holds the Oraclize resolver address, and __callback refuses a stranger).
    Filed as a candidate under the lead''s ruling (option A): it waits for a reader of another model family (#662),
    listed on #209.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the one CALL to 0x01 gets constant PUSH2 0x0bb8 (60006001610bb8f1) beside the Oraclize resolver and __callback 0x38bbfa50 (oracle-only); no upgradeTo, no proxy"
  claims: "23920d8a63821ae98b3ec79c2b9e71e5aac3efb983a85f50709aa4c191e42902"
related: []
---

## What happens

This contract takes Oraclize callbacks and checks signatures by calling the recovery precompile with a fixed 3,000 gas. Under EIP-8151 recovery costs more, so that check fails for every signature. It holds no ETH, and Oraclize's known callback senders have sent nothing since January 2022.

## Evidence

- [Runtime code](https://etherscan.io/address/0x5a15b2d328723e400776cc502ea41cd58ae771e0#code) calls address 1 with a constant 3,000 gas (PUSH2 0x0bb8, CALL).

## Reviewer notes

### Mechanism

Unverified bytecode. At offset 23113 the code pushes value 0, address 1 (ecrecover) and gas 0x0bb8 (3,000), then CALL: the oraclizeAPI safer_ecrecover pattern used by the randomDS proof check. The code also has the Oraclize __callback(bytes32,string,bytes) selector 0x38bbfa50 and __callback(bytes32,string) 0x27dc297e. Solidity drops unused internal functions, so the recovery is part of a reachable path. There is no DELEGATECALL and no upgrade function, so the gas cannot be changed. Under EIP-8151 a recovery needs up to 6,100 gas; with 3,000 the call runs out of gas and returns no address, so the proof fails.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade path that could raise the gas: none (no DELEGATECALL, no upgrade selector, EIP-1967 slots empty).

### Questions

- Which call path reaches the 3,000-gas recovery (randomDS proof in __callback) is inferred from the oraclizeAPI layout, not traced through the bytecode jumps.
- When the contract was last used needs transaction history, which this review cannot read.
- Rated CRITICAL by a Claude author, refuter and reader: it waits for confirmation by a reader of another model family (#662), so it stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
