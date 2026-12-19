---
id: contract-da21ac8e-fixed-gas-recovery
format: 2
title: Oracle-randomness game can never accept a proof once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: The signature check gets a fixed 3,000 gas, under the new price, and the code has no upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda21ac8e03c18b0da527f08ed04dbe86f5f95e63'
  code: bytecode
  code_url: https://etherscan.io/address/0xda21ac8e03c18b0da527f08ed04dbe86f5f95e63#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5e3d1e0029d5ad23659257b7cc4399e8289479fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xda21ac8e03c18b0da527f08ed04dbe86f5f95e63'
  has: 6001610bb8f1
  says: the call to the recovery precompile gets a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: oar
  bytecode: '0xda21ac8e03c18b0da527f08ed04dbe86f5f95e63'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code embeds the Oraclize address resolver
  for:
  - what
- id: cb1
  selector: '0xda21ac8e03c18b0da527f08ed04dbe86f5f95e63'
  fn: __callback(bytes32,string)
  says: the code takes Oraclize callbacks
  for:
  - what
- id: cb2
  selector: '0xda21ac8e03c18b0da527f08ed04dbe86f5f95e63'
  fn: __callback(bytes32,string,bytes)
  says: the code takes Oraclize callbacks with a proof
  for:
  - what
- id: no-proxy
  storage: '0xda21ac8e03c18b0da527f08ed04dbe86f5f95e63'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xda21ac8e03c18b0da527f08ed04dbe86f5f95e63'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xda21ac8e03c18b0da527f08ed04dbe86f5f95e63'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: o1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: first known Oraclize sender's count in 2021
  for:
  - what
- id: o1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: o2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: second known sender's count in August 2021
  for:
  - what
- id: o2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: its count in January 2022
  for:
  - what
- id: o2c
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
- who: r-da21ac8e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize/Provable game: its single ecrecover call is a hardcoded 3,000-gas CALL and
    the proof callback reverts on any failed check; the owner-only 0xd582d666 sets only the callback gas, 0x7cf06fed
    resets a round, and the only value exit is the owner''s sweep, so nothing settles without the oracle; no proxy
    or upgrade: re-rated from MEDIUM to CRITICAL PQ-14. Holds 0 ETH. The refuter answered the author''s question
    (both selectors) and agreed. Stays a candidate (bytecode only).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Runtime code calls precompile 0x01 with constant 3,000 gas (PUSH1 1, PUSH2 0x0bb8, CALL), below EIP-8151's 3,200/6,100; no proxy or upgradeTo; all checks pass at the block."
  claims: "71aa3d7eef6ff496e54b15b8364852ef76fbf4ac19339074404e7685a056921e"
related: []
---

## What happens

This unverified game takes Oraclize (Provable) callbacks and checks their proof signature with a fixed 3,000 gas. Under EIP-8151 that check costs more and always fails. The oracle's known senders have sent nothing since January 2022. It holds no ETH at the block.

## Evidence

- The [deployed code](https://etherscan.io/address/0xda21ac8e03c18b0da527f08ed04dbe86f5f95e63#code) calls the signature precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

The runtime code builds the ecrecover input (hash, v, r, s) and calls address 0x01 with PUSH2 0x0bb8 (3,000) gas via CALL (bytes 6001610bb8f1), the Oraclize safer_ecrecover shape used by the randomDS proof check. It embeds the Oraclize address resolver 0x1d3b2638... and has both __callback selectors. Under EIP-8151 a recovery needs up to 6,100 gas, so the call runs out of gas and the proof is rejected. The address is not a proxy (EIP-1967 slot empty) and has no upgradeTo.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: proxy or upgrade: EIP-1967 slot empty, no upgradeTo selector.
- Ruled out: the gas comes from storage: the amount is a PUSH2 constant right before CALL.

### Questions

- Unverified code: can the owner (0x5e3d1e0029d5ad23659257b7cc4399e8289479fd, an account with nonce 9) settle bets or refund without the oracle proof (e.g. via selector 0x7cf06fed or 0xd582d666)? If so, the rating is LOW.
- Whose money the bets are (users or operator) is not shown, and the contract has had no calls in the last 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
