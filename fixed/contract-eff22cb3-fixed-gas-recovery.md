---
id: contract-eff22cb3-fixed-gas-recovery
format: 2
title: Oraclize consumer's fixed 3,000-gas ecrecover fails for every proof
status: candidate
severity: CRITICAL
justification: The 3,000 gas is a constant in the code, and the contract is not a proxy, so no update can change
  it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeff22cb35a0fa3b1d00370b5d529d4541e231717'
  code: bytecode
  code_url: https://etherscan.io/address/0xeff22cb35a0fa3b1d00370b5d529d4541e231717#code
  copies: 2
  family: 716b0b5366f06adecbb0dc933136abb2
  upgradeable: 'no'
  admin: '0xcfe47bb8f1c6cde04e4ba73a89747e7f62f98b36'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0xeff22cb35a0fa3b1d00370b5d529d4541e231717'
  has: 60006001610bb8f1
  says: a CALL to the ecrecover precompile with value 0 and a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: one
  code: '0xeff22cb35a0fa3b1d00370b5d529d4541e231717'
  is: contract
  bytes: 18120
  says: the runtime code that holds the constant
  for:
  - justification
- id: cb
  selector: '0xeff22cb35a0fa3b1d00370b5d529d4541e231717'
  fn: __callback(bytes32,string,bytes)
  says: the Oraclize callback that carries a proof
  for:
  - what
- id: cb2
  selector: '0xeff22cb35a0fa3b1d00370b5d529d4541e231717'
  fn: __callback(bytes32,string)
  says: the plain Oraclize callback
  for:
  - what
- id: oar
  bytecode: '0xeff22cb35a0fa3b1d00370b5d529d4541e231717'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the Oraclize address resolver constant
  for:
  - what
- id: paused
  call: '0xeff22cb35a0fa3b1d00370b5d529d4541e231717'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeff22cb35a0fa3b1d00370b5d529d4541e231717'
  is: 0
  says: it holds no ETH
  for:
  - what
- id: s1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: first sender's count in 2021
  for:
  - what
- id: s1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: s2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: second sender's count in August 2021
  for:
  - what
- id: s2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: its count in January 2022
  for:
  - what
- id: s2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
- id: cb-sender
  call: '0xeff22cb35a0fa3b1d00370b5d529d4541e231717'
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
- who: r-eff22cb3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Unverified Oraclize consumer (18,120 bytes, not a proxy, no DELEGATECALL): its only ecrecover call
    gets a constant 3,000 gas, so every proof checked through it fails under EIP-8151. Kept CRITICAL PQ-14 (fixed
    gas, no update path, whatever it holds; holds no ETH, not paused; Oraclize''s known senders silent since January
    2022). Reader corrections before the refuter: removed the unbacked ''two jumps reach it'' from the mechanism,
    added a check that the proof callback refuses a stranger. Refuter agreed. Filed as a candidate under the lead''s
    ruling (option A): it waits for a reader of another model family (#662), listed on #209.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode holds 60006001610bb8f1 (ecrecover CALL with constant 3,000 gas), no proxy or DELEGATECALL; proof __callback, OAR constant, unpaused, zero balance all re-read ok"
  claims: "8ae316e5f3eca2bdc9dcea4e976155f8552bb28e5fc943be4e81262c86cbd8ff"
related: []
---

## What happens

The contract takes Oraclize callbacks with proofs and calls ecrecover with a fixed 3,000 gas; under EIP-8151 that call fails for every signature. It holds no ETH and is not paused. Oraclize's two known callback senders have sent nothing since January 2022.

## Evidence

- [Bytecode](https://etherscan.io/address/0xeff22cb35a0fa3b1d00370b5d529d4541e231717#code) holds CALL(3000, 0x01, 0), the ecrecover precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

Unverified code, 18,120 bytes. The routine at offset 0x419f stores hash, v, r, s in memory and runs PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL: a call to the ecrecover precompile with a constant 3,000 gas, the shape of Oraclize's safer_ecrecover. The code holds the Oraclize address resolver constant and both __callback selectors, including __callback(bytes32,string,bytes), which carries a proof. Under EIP-8151 a recovery costs up to 6,100 gas, so the call runs out of gas and returns no signer; any proof checked through it fails. There is no DELEGATECALL, so no upgrade can change the constant.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an update path: no DELEGATECALL opcode and no proxy slots (tool facts); the gas is a PUSH2 literal in the only call to address 1.
- Ruled out: that a second call to the precompile forwards more gas: the bytecode holds one call to address 1, the 3,000-gas one.

### Questions

- Which functions reach the 3,000-gas recovery, and does a failed proof refund, lock or simply drop a bet? The code is unverified; this rests on the bytecode only.
- Who uses this contract and whose money a failed callback would touch: the dossier shows no transactions in the last 90 days.
- Rated CRITICAL by a Claude author, refuter and reader: it waits for confirmation by a reader of another model family (#662), so it stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
