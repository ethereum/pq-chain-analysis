---
id: contract-a543d0ec-fixed-gas-recovery
format: 2
title: Oraclize callback contract gives ecrecover a fixed 3,000 gas
status: candidate
severity: CRITICAL
justification: The recovery gets a constant 3,000 gas, below the 6,100 EIP-8151 needs, and the code has no upgrade
  path to change it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa543d0ec7f52996684daed1552a70e0e84c962a3'
  code: bytecode
  code_url: https://etherscan.io/address/0xa543d0ec7f52996684daed1552a70e0e84c962a3#code
  copies: 2
  family: fa18275320eedbaa38945525b96f7f66
  upgradeable: 'no'
  admin: '0x6a1e11e8877228dd8013faf433cce1900bff9e4c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: fixed3000
  bytecode: '0xa543d0ec7f52996684daed1552a70e0e84c962a3'
  has: 60006001610bb8f1
  says: the code calls precompile 1 (ecrecover) with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: nodelegate
  storage: '0xa543d0ec7f52996684daed1552a70e0e84c962a3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no EIP-1967 implementation is set
  for:
  - justification
  - what
- id: callback
  selector: '0xa543d0ec7f52996684daed1552a70e0e84c962a3'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Oraclize callbacks that carry a proof
  for:
  - justification
  - what
- id: callback2
  selector: '0xa543d0ec7f52996684daed1552a70e0e84c962a3'
  fn: __callback(bytes32,string)
  says: the contract takes plain Oraclize callbacks
  for:
  - what
- id: oar1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize sender 1 count at block 12,000,000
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
  says: Oraclize sender 2 count in August 2021
  for:
  - what
- id: oar2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: Oraclize sender 2 count in January 2022
  for:
  - what
- id: oar2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block since January 2022
  for:
  - what
- id: noupgrade
  selector: '0xa543d0ec7f52996684daed1552a70e0e84c962a3'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - justification
  - what
- id: oar
  bytecode: '0xa543d0ec7f52996684daed1552a70e0e84c962a3'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code holds the Oraclize resolver address, as an Oraclize consumer does
  for:
  - what
- id: cb-sender
  call: '0xa543d0ec7f52996684daed1552a70e0e84c962a3'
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
- who: r-a543d0ec, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Unverified Oraclize callback contract: its only call to the recovery precompile passes a constant
    3,000 gas (60006001610bb8f1), so every recovery fails under EIP-8151; no DELEGATECALL, empty EIP-1967 slot,
    no upgradeTo. Kept CRITICAL PQ-14 (fixed gas, no update path, whatever it holds; holds no ETH; Oraclize''s known
    senders silent since January 2022). Reader added two checks backing the Oraclize link (resolver address in the
    code, the proof callback refuses a stranger). Refuter agreed. Filed as a candidate under the lead''s ruling
    (option A): it waits for a reader of another model family (#662), listed on #209.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fixed3000: the only constant-gas CALL (0x4538, to precompile 1) uses 0x0bb8; the proof __callback is present, no DELEGATECALL, EIP-1967 slot or upgradeTo; no other card"
  claims: "f41e3ea1cf946911f8a4d5c01bfdbd89e4124b317124456ab9a598c6cb333f1a"
related: []
---

## What happens

This contract takes Oraclize callbacks, one form carrying a proof. Its signature recovery gives the precompile a fixed 3,000 gas, so under EIP-8151 every recovery fails. The code cannot be upgraded. Oraclize's known callback senders have sent nothing since January 2022.

## Evidence

- The [runtime code](https://etherscan.io/address/0xa543d0ec7f52996684daed1552a70e0e84c962a3#code) holds PUSH2 0x0bb8 (3,000 gas), PUSH1 0x01 (ecrecover), then CALL.

## Reviewer notes

### Mechanism

Unverified code. The dispatcher has __callback(bytes32,string) and __callback(bytes32,string,bytes), the Oraclize API callbacks; the second carries an authenticity proof. Every external call in the code passes GAS as its gas amount except one: bytes 60006001610bb8f1 (PUSH1 0, PUSH1 1, PUSH2 0x0bb8, CALL) call precompile 1 (ecrecover) with a constant 3,000 gas. This is the shape of the Oraclize library's safer_ecrecover, which the proof check uses. Under EIP-8151 a recovery costs up to 6,100 gas, so that call fails for every signature and the proof check cannot pass. The code has no DELEGATECALL, so the gas amount cannot be changed. At block 26,438,999 the contract holds no ETH, owner() is an EOA, and Oraclize's two known callback senders have not sent since January 2022.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: another recovery with gas forwarded: every other CALL/STATICCALL in the code passes GAS; only the precompile call uses a constant.
- Ruled out: an upgrade path: no DELEGATECALL opcode in the runtime code.

### Questions

- Which callback paths reach the 3,000-gas recovery could not be traced exactly from unverified bytecode. The shape matches the Oraclize proof check.
- Rated CRITICAL by a Claude author, refuter and reader: it waits for confirmation by a reader of another model family (#662), so it stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
