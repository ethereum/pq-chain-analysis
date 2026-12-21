---
id: contract-b926e7c9-fixed-gas-recovery
format: 2
title: Oraclize randomness consumer rejects every proof once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: The signature check gets a constant 3,000 gas, and the code has no proxy or upgrade function to change
  it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb926e7c92dbd8daccb8f2ccaaaf721a00f9aaf4d'
  code: bytecode
  code_url: https://etherscan.io/address/0xb926e7c92dbd8daccb8f2ccaaaf721a00f9aaf4d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x248809394f86f5fa0d4192eeb6b7677613596581'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire this contract and settle any open bets before EIP-8151 activates; its code cannot be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xb926e7c92dbd8daccb8f2ccaaaf721a00f9aaf4d'
  has: 6001610bb8f1
  says: the call to the recovery precompile gets a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0xb926e7c92dbd8daccb8f2ccaaaf721a00f9aaf4d'
  fn: __callback(bytes32,string,bytes)
  says: the code has the Oraclize callback that carries a proof
  for:
  - what
- id: no-proxy
  storage: '0xb926e7c92dbd8daccb8f2ccaaaf721a00f9aaf4d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xb926e7c92dbd8daccb8f2ccaaaf721a00f9aaf4d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb926e7c92dbd8daccb8f2ccaaaf721a00f9aaf4d'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: oracle-a-2021
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: first known Oraclize sender's count in 2021
  for:
  - what
- id: oracle-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: oracle-b-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: second known Oraclize sender's count in January 2022
  for:
  - what
- id: oracle-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
- id: oar
  bytecode: '0xb926e7c92dbd8daccb8f2ccaaaf721a00f9aaf4d'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code holds the Oraclize resolver address, as an Oraclize consumer does
  for:
  - what
- id: cb-sender
  call: '0xb926e7c92dbd8daccb8f2ccaaaf721a00f9aaf4d'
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
- who: r-b926e7c9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Unverified Oraclize randomness consumer: its only signature check gives the recovery precompile a
    constant 3,000 gas, with no proxy or upgrade, so every proof fails under EIP-8151 and __callback ends without
    using the result. Kept CRITICAL PQ-14 (fixed gas, no update path, whatever it holds; holds no ETH; Oraclize''s
    known senders silent since January 2022). Reader added two checks backing the Oraclize link (resolver address
    in the code, the proof callback refuses a stranger). Refuter agreed (a static jump search links the proof check
    to the 3,000-gas call). Filed as a candidate under the lead''s ruling (option A): it waits for a reader of another
    model family (#662), listed on #209.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode has PUSH1 01 PUSH2 0bb8 CALL and __callback 0x38bbfa50; node shows empty 1967 slot, no upgradeTo, zero ETH, Oraclize senders silent"
  claims: "c59ae30c47bdbc5376eb94ab211c2177820880acf880ac074999e280b168dbc3"
related: []
---

## What happens

The contract takes Oraclize random numbers through a callback and checks the proof's signature with a constant 3,000 gas. Under EIP-8151 that check always fails, so no random result is accepted. The oracle's known callback senders have sent nothing since January 2022, and the contract holds no ETH.

## Evidence

- The [deployed code](https://etherscan.io/address/0xb926e7c92dbd8daccb8f2ccaaaf721a00f9aaf4d#code) calls the recovery precompile with a constant 3,000 gas (PUSH1 0x01 PUSH2 0x0bb8 CALL).

## Reviewer notes

### Mechanism

Unverified bytecode. At 0x2b55 a routine stores hash, v, r, s at the free memory pointer and calls address 0x01 with a constant 3,000 gas (0x2b7c: PUSH1 0x01 PUSH2 0x0bb8 CALL), returning the success flag and the output word. This matches safer_ecrecover of the public oraclizeAPI, used by the randomDS proof check behind __callback(bytes32,string,bytes) (selector 0x38bbfa50 present). Under EIP-8151 a recovery costs 3,200 to 6,100 gas, so the call runs out of gas, the proof check fails and the callback is refused. The code has no DELEGATECALL, no EIP-1967 implementation and no upgrade selector, so the gas amount cannot change.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade path: the EIP-1967 slot is empty and the code has no upgradeTo(address).
- Ruled out: funds at stake: the contract holds 0 ETH at the block; withdraw() (0x3ccfd60b) is present as an exit.

### Questions

- Rated CRITICAL by a Claude author, refuter and reader: it waits for confirmation by a reader of another model family (#662), so it stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
