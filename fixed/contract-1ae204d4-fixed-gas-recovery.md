---
id: contract-1ae204d4-fixed-gas-recovery
format: 2
title: Oraclize consumer's signature check fails for everyone under EIP-8151
status: candidate
severity: CRITICAL
justification: The 3,000 gas is fixed in code with no proxy and no upgrade function; the check dies for good.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ae204d4e7e2d39dd93c3fcf7cb43b5389688106'
  code: bytecode
  code_url: https://etherscan.io/address/0x1ae204d4e7e2d39dd93c3fcf7cb43b5389688106#code
  copies: 2
  family: 84ff6843d70b8ad5f6b9b273cea3e8f0
  upgradeable: 'no'
  admin: '0x67decb8b210254841fa74b51a0367cbcaf168589'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Retire this contract and deploy a version that forwards enough gas to the recovery; this code cannot be
  changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x1ae204d4e7e2d39dd93c3fcf7cb43b5389688106'
  has: 60006001610bb8f1
  says: the code calls address 0x01 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-proxy
  storage: '0x1ae204d4e7e2d39dd93c3fcf7cb43b5389688106'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0x1ae204d4e7e2d39dd93c3fcf7cb43b5389688106'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
  - what
- id: callback
  selector: '0x1ae204d4e7e2d39dd93c3fcf7cb43b5389688106'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Oraclize callbacks with a proof
  for:
  - what
- id: oraclize-a-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize sender A's count at block 12,000,000
  for:
  - what
- id: oraclize-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: sender A has sent nothing since
  for:
  - what
- id: oraclize-b-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: Oraclize sender B's count in August 2021
  for:
  - what
- id: oraclize-b-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: sender B's count in January 2022
  for:
  - what
- id: oraclize-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: sender B has sent nothing since January 2022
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
- who: r-1ae204d4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Unverified Oraclize consumer: its randomDS proof check calls the ecrecover precompile with a constant
    3,000 gas (6001610bb8-style CALL), which fails for every signature under EIP-8151; no proxy slot, no upgrade
    selector. Kept CRITICAL PQ-14 (AGENTS.md: a fixed gas amount with no update path is CRITICAL whatever it holds;
    it holds 0 ETH; Oraclize''s known senders silent since January 2022, stated on the card). Refuter agreed. Filed
    as a candidate under the lead''s ruling (option A): a CRITICAL lane row waits for a reader of another model
    family (#662); the reader added that as a question and lists it on #209.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode has one CALL to 0x01, gas a constant PUSH2 0x0bb8 (6001610bb8f1), beside both Oraclize __callback selectors and 'random'; no EIP-1967 slot, no upgradeTo"
  claims: "da1a5c29faf313aa1632143f92f743a2b6812764a9e1f5ae174bc8666b012ed6"
related: []
---

## What happens

The contract checks a signature by calling the recovery precompile with a constant 3,000 gas. Under EIP-8151 a recovery costs more, so this check fails for every signature, and the code cannot change. It takes Oraclize callbacks, whose known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0x1ae204d4e7e2d39dd93c3fcf7cb43b5389688106#code) calls address 0x01 with 3,000 gas (PUSH1 0x01 PUSH2 0x0bb8 CALL).

## Reviewer notes

### Mechanism

Unverified bytecode. A routine ending at pc 0x3ca3 stores hash, v, r, s in memory and runs CALL(gas 0x0bb8, to 0x01, value 0), then returns the success flag with the output word; the sequence matches Oraclize's safer_ecrecover helper. It is the only call to address 0x01 in the code. The code holds the Oraclize __callback(bytes32,string,bytes) selector and the string 'random', a randomness (randomDS) query, whose proof check uses that helper. A recovery under EIP-8151 needs more than 3,000 gas, so the call always fails and the proof check rejects. No EIP-1967 slot, no DELEGATECALL, no upgradeTo: the gas cannot be changed. owner() is an account with 501 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an update path: the EIP-1967 implementation slot is empty and the code has no upgradeTo selector or DELEGATECALL.
- Ruled out: another recovery with enough gas: every other CALL in the code goes to a computed address with GAS-based amounts, not to 0x01.

### Questions

- Which functions (bet resolution, refunds) depend on the proof check, and whether any ETH could still arrive; the bytecode is unverified and was not decompiled. It holds 0 ETH at the block.
- Rated CRITICAL by a Claude author, refuter and reader: it waits for confirmation by a reader of another model family (#662), so it stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
