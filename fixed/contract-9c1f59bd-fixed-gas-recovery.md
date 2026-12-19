---
id: contract-9c1f59bd-fixed-gas-recovery
format: 2
title: Provable random-number consumer fails every proof on a fixed 3,000 gas
status: candidate
severity: CRITICAL
justification: Every random-number proof fails under the new price, and the code has no proxy or upgrade function
  to change it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c1f59bdddc90d65d3b47adb1069a1b257818493'
  code: bytecode
  code_url: https://etherscan.io/address/0x9c1f59bdddc90d65d3b47adb1069a1b257818493#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Stop requesting random numbers from this contract before EIP-8151 activates; its code cannot be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x9c1f59bdddc90d65d3b47adb1069a1b257818493'
  has: 60006001610bb8f1
  says: the code calls address 1 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-proxy
  storage: '0x9c1f59bdddc90d65d3b47adb1069a1b257818493'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x9c1f59bdddc90d65d3b47adb1069a1b257818493'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: upd
  selector: '0x9c1f59bdddc90d65d3b47adb1069a1b257818493'
  fn: update()
  says: the code has update(), which sends the query
  for:
  - what
- id: cb
  selector: '0x9c1f59bdddc90d65d3b47adb1069a1b257818493'
  fn: __callback(bytes32,string,bytes)
  says: the code takes Provable callbacks with a proof
  for:
  - evidence-1
  - what
- id: random
  bytecode: '0x9c1f59bdddc90d65d3b47adb1069a1b257818493'
  has: 72616e646f6d
  says: the code holds the query type 'random'
  for:
  - what
- id: conn
  storage: '0x9c1f59bdddc90d65d3b47adb1069a1b257818493'
  slot: '0x1'
  is: '0x0000000000000000000000006f28b146804dba2d6f944c03528a8fdbc673df2c'
  says: the stored Provable connector is 0x6f28...df2c
  for:
  - notes
- id: cbreg
  call: '0x6f28b146804dba2d6f944c03528a8fdbc673df2c'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  says: that connector still registers Provable's first known sender
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9c1f59bdddc90d65d3b47adb1069a1b257818493'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's count at the block
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: unchanged since block 14,000,000 (2022-01-13)
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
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
- who: r-9c1f59bd, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Unverified Provable (Oraclize) random-number consumer: its proof check calls the recovery precompile
    with a constant 3,000 gas (60006001610bb8f1), so every proof fails under EIP-8151; empty EIP-1967 slot, no upgradeTo.
    Kept CRITICAL PQ-14 (fixed gas, no update path, whatever it holds; holds no ETH; its stored connector still
    lists Provable''s first known sender, silent since early 2022: dormant, not closed). Refuter agreed (the two-argument
    callback routes into the same proof body). Filed as a candidate under the lead''s ruling (option A): it waits
    for a reader of another model family (#662), listed on #209.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fixed-gas: PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL at 0x154f is the only recovery call; proof __callback and update() present, no proxy or upgrade; no other card"
  claims: "81e550704789412cf92af6ec6aa803ccdd3b3bd853acf9f5a656e0ddbf0030c7"
related: []
---

## What happens

This contract asks Provable for random numbers and checks each answer's proof by calling ecrecover with a fixed 3,000 gas. Under EIP-8151 that call fails, so no proof passes. It holds no ETH; Provable's known senders have sent nothing since early 2022.

## Evidence

- The [runtime code](https://etherscan.io/address/0x9c1f59bdddc90d65d3b47adb1069a1b257818493#code) calls address 1 with a constant 3,000 gas inside its Provable proof check.

## Reviewer notes

### Mechanism

Unverified code, judged from bytecode. Four entry points: update() (0xa2e62045), which sends a Provable random query paid by the caller (the code holds the query string 'random'), and the two __callback selectors (0x27dc297e, 0x38bbfa50). The proof check calls the ecrecover precompile with literal gas: bytecode at 0x154f is PUSH1 0x00 PUSH1 0x01 PUSH2 0x0bb8 CALL, the Oraclize library's safer_ecrecover. EIP-8151 prices a recovery at 3,200 or 6,100 gas, so the call fails and the proof cannot pass. Slot 1 names connector 0x6f28...df2c, where Provable's first known sender 0x2658...2d51 is still a registered callback address; slot 2 holds eth_mainnet. No EIP-1967 slot, no upgrade or DELEGATECALL, so nothing can change the gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: the EIP-1967 slot is empty and the code has no upgradeTo function.
- Ruled out: path closed for good: the stored connector still registers Provable's first known sender as callback address, so a callback could still arrive.
- Ruled out: funds at stake: the contract holds 0 ETH; the dossier shows no transactions in the last 90 days.

### Questions

- Rated CRITICAL by a Claude author, refuter and reader: it waits for confirmation by a reader of another model family (#662), so it stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
