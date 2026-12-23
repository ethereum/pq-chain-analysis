---
id: contract-5fbce55c-fixed-gas-recovery
format: 2
title: Coin-flip game checks an Oraclize proof with a fixed 3,000 gas to the precompile
status: candidate
severity: CRITICAL
justification: A fixed 3,000-gas call recovers the proof signer; the code has no upgrade path, so every proof fails
  for good.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5fbce55cb14b2c99e611a26a9066e77e6d3ae55f'
  code: bytecode
  code_url: https://etherscan.io/address/0x5fbce55cb14b2c99e611a26a9066e77e6d3ae55f#code
  copies: 6
  family: b7b87df5355d43eee49107111bc0f29b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: fixedgas
  bytecode: '0x5fbce55cb14b2c99e611a26a9066e77e6d3ae55f'
  has: 60006001610bb8f1
  says: a CALL to address 1 with value 0 and a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0x5fbce55cb14b2c99e611a26a9066e77e6d3ae55f'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes the Oraclize callback that carries a proof
  for:
  - justification
  - what
- id: deposit
  selector: '0x5fbce55cb14b2c99e611a26a9066e77e6d3ae55f'
  fn: deposit()
  says: the contract takes deposits
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5fbce55cb14b2c99e611a26a9066e77e6d3ae55f'
  is: '0'
  says: the game holds no ETH at the block
  for:
  - what
- id: oar1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: first known callback sender's count in 2021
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
  says: second known callback sender's count in August 2021
  for:
  - what
- id: oar2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: oar2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged since January 2022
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
- who: r-5fbce55c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Unverified Oraclize coin-flip: its randomDS proof check calls the recovery precompile with a constant
    3,000 gas (60006001610bb8f1), so every proof fails under EIP-8151; not a proxy, no upgrade selector. Kept CRITICAL
    PQ-14 (fixed gas, no update path, whatever it holds; holds no ETH; Oraclize''s known senders silent since January
    2022, stated on the card). Refuter agreed. Action stays empty: the code offers no fix. Filed as a candidate
    under the lead''s ruling (option A): it waits for a reader of another model family (#662), listed on #209.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fixedgas: the only CALL to address 1 (PUSH1 0 at 13,159) has a literal PUSH2 0x0bb8 gas; __callback(bytes32,string,bytes) present, no DELEGATECALL or proxy; no other card"
  claims: "443eac53ba9ac2bf8488799036fac25c75ec66ee02a4e539e0190e1fc28300f3"
related: []
---

## What happens

This unverified game takes deposits and settles through an Oraclize callback that carries a proof. It recovers the proof's signer with a fixed 3,000 gas, so after the change every proof check fails. It holds no ETH, and the oracle's known callback senders have sent nothing since January 2022.

## Evidence

- The [runtime code](https://etherscan.io/address/0x5fbce55cb14b2c99e611a26a9066e77e6d3ae55f#code) calls the recovery precompile (address 1) with a constant 3,000 gas.

## Reviewer notes

### Mechanism

Unverified bytecode, no DELEGATECALL and no upgrade selector. The dispatcher has deposit() (0xd0e30db0) and both Oraclize callbacks, __callback(bytes32,string) and __callback(bytes32,string,bytes) (0x38bbfa50). At offset 13,159 the code pushes 0 value, address 1 and gas 0x0bb8 and CALLs: the oraclizeAPI safer_ecrecover helper with call(3000, 1, ...), which the API uses to check the signatures of a random-number proof. Under EIP-8151 a recovery costs up to 6,100 gas, so that call runs out of gas and the proof check fails for every proof. The amount is a constant with no setter and the code cannot be replaced.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: a proxy or upgrade path: the tool found no DELEGATECALL, no proxy slot and no upgrade selector.
- Ruled out: a second recovery call with forwarded gas: the 3,000-gas CALL to address 1 is the only constant-gas call to the precompile in the code.

### Questions

- What the callback does when the proof check fails (the study's note says it refunds both players) is read from unverified bytecode only and is not stated on the card.
- Rated CRITICAL by a Claude author, refuter and reader: it waits for confirmation by a reader of another model family (#662), so it stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
