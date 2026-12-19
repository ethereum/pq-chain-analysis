---
id: contract-7c2dc5ec-fixed-gas-recovery
format: 2
title: Oraclize random-number consumer can never verify a proof once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Its signature check uses a constant 3,000 gas, and no proxy or upgrade can change it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c2dc5eceb8e4a277d99cd6e7631a050c1513f13'
  code: bytecode
  code_url: https://etherscan.io/address/0x7c2dc5eceb8e4a277d99cd6e7631a050c1513f13#code
  copies: 2
  family: 07ca3dcc7061edfbfbf90c8ca3fa5d97
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x7c2dc5eceb8e4a277d99cd6e7631a050c1513f13'
  has: 60808360006001610bb8f1
  says: the code calls the recovery precompile 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback-proof
  selector: '0x7c2dc5eceb8e4a277d99cd6e7631a050c1513f13'
  fn: __callback(bytes32,string,bytes)
  says: the code has the Oraclize callback that carries a proof
  for:
  - what
- id: oraclize-net
  bytecode: '0x7c2dc5eceb8e4a277d99cd6e7631a050c1513f13'
  has: 6574685f6d61696e6e6574
  says: the code holds the Oraclize API's network name eth_mainnet
  for:
  - what
- id: no-proxy
  storage: '0x7c2dc5eceb8e4a277d99cd6e7631a050c1513f13'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x7c2dc5eceb8e4a277d99cd6e7631a050c1513f13'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: oraclize-a-old
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: the first known Oraclize sender's count at block 12,000,000
  for:
  - what
- id: oraclize-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known Oraclize sender sent nothing since block 12,000,000
  for:
  - what
- id: oraclize-b-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the second known Oraclize sender's count in August 2021
  for:
  - what
- id: oraclize-b-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: the second known Oraclize sender's count in January 2022
  for:
  - what
- id: oraclize-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known Oraclize sender sent nothing since January 2022
  for:
  - what
- id: oar
  bytecode: '0x7c2dc5eceb8e4a277d99cd6e7631a050c1513f13'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code holds the Oraclize resolver address, as an Oraclize consumer does
  for:
  - what
- id: cb-sender
  call: '0x7c2dc5eceb8e4a277d99cd6e7631a050c1513f13'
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
- who: r-7c2dc5ec, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: the offset is wrong; the card should say the call run starts at 0x3b54, with CALL
    at 0x3b5e; direct-path: could not check whether __callback(bytes32,string) accepts a result without a proof
    (the card was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Unverified Oraclize consumer: a safer_ecrecover-shaped routine calls the precompile with a constant
    3,000 gas (the CALL at 0x3b5e), used by its randomDS proof check; no proxy, no upgrade. Kept CRITICAL PQ-14
    (fixed gas, no update path, whatever it holds; holds no ETH; Oraclize''s known senders silent since January
    2022). Reader added two checks backing the Oraclize link (the resolver address is in the code, and the proof
    callback refuses a stranger). Reader corrections from the refuter: the CALL''s offset in evidence-1 (0x3b5e,
    not 0x3b5a); its could-not-check on the proof-less __callback(bytes32,string) is now a question. Filed as a
    candidate under the lead''s ruling (option A): it waits for a reader of another model family (#662), listed
    on #209.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fixed-gas: the only recovery CALL (0x3b5e) has a literal 0x0bb8 gas; proof __callback present, EIP-1967 slot empty, no upgradeTo; no other card for this address"
  claims: "387193e7421eed7ab0b198e5479967b0099ebcb1d2ca932e2db6b67c78b2a50c"
related: []
---

## What happens

This unverified contract waits on Oraclize callbacks that carry a proof. Its signature check calls the recovery with a constant 3,000 gas, so under EIP-8151 every check fails for everyone. The oracle's known senders have sent nothing since January 2022.

## Evidence

- The [bytecode](https://etherscan.io/address/0x7c2dc5eceb8e4a277d99cd6e7631a050c1513f13#code) calls address 0x01 with a constant 3,000 gas (PUSH1 0x01 PUSH2 0x0bb8 CALL, the CALL at 0x3b5e).

## Reviewer notes

### Mechanism

At 0x3b33 the code writes hash, v, r, s to memory and runs CALL(gas 0x0bb8 = 3,000, to 0x01, value 0, in 0x80 bytes, out 0x20 bytes), returning the success flag and the address read back: the shape of the Oraclize API's safer_ecrecover, used by its randomDS proof verification. EIP-8151 prices a successful recovery at 3,200 or 6,100 gas, so this call runs out of gas and returns failure for every signature. The code has __callback(bytes32,string,bytes) (0x38bbfa50), the callback that carries an Oraclize proof, and the Oraclize network strings (eth_mainnet, eth_ropsten3, ...). No EIP-1967 slot, no DELEGATECALL, no upgradeTo: the constant cannot change. The contract holds 0 ETH at the block and had no transactions in the last 90 days.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: gas: the constant is 3,000, below both new prices, and the target is the precompile 0x01 (bytecode at 0x3b58-0x3b5f); a failed call only makes the check return false, so the proof check still fails.
- Ruled out: an update path: the EIP-1967 implementation slot is empty and the code has no upgradeTo selector or DELEGATECALL.
- Ruled out: whose and action left empty: the code is unverified and holds 0 ETH, so whose bets or funds rely on it and who runs it cannot be shown; which functions still move ETH out (0x2e1a7d4d withdraw(uint256) is present) was not traced through the bytecode.

### Questions

- Whether __callback(bytes32,string) (0x27dc297e) lets a result in without a proof; in the Oraclize API it forwards to the proof callback with an empty proof, but the code is unverified and was not decompiled.
- Which function reaches the 3,000-gas recovery: the bytecode was not traced from __callback(bytes32,string,bytes) to the call site, only the call's shape matches the Oraclize API's safer_ecrecover.
- Rated CRITICAL by a Claude author, refuter and reader: it waits for confirmation by a reader of another model family (#662), so it stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
