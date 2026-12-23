---
id: contract-c6b330df-entry-by-own-signature-only
format: 2
title: Exchange makers whose accounts take real code can no longer have orders filled
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a maker moves its own account to real code; funds still leave by withdrawal.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6b330df38d6ef288c953f1f2835723531073ce2'
  code: decompiled
  code_url: code/0x3a26fe92df7726ea77e975a4a2c067bce9e032e6e2d3708e0ae284c500699da9.sol
  copies: 15
  family: 66e9a90643cc05b4f1ba2f1da19e0f71
  upgradeable: 'no'
value:
  usd: 30383
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers that orders signed by an account with real code will not fill; an EIP-7702 delegation keeps
  working.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0xc6b330df38d6ef288c953f1f2835723531073ce2'
  has: 1561000257505060405151600160a060020a03161480156103c1575089431115
  says: a CALL's return value is masked as an address, EQ-compared, then block.number is checked against an expiry
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ethout
  bytecode: '0xc6b330df38d6ef288c953f1f2835723531073ce2'
  has: 60205260408082208054859003905551839181818185876185025a03f1
  says: withdraw debits the caller's balance and pays it with a call forwarding gas minus a fixed constant, not
    a 2,300-gas stipend
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: sel-trade
  selector: '0xc6b330df38d6ef288c953f1f2835723531073ce2'
  fn: trade(address,uint256,address,uint256,uint256,uint256,address,uint8,bytes32,bytes32,uint256)
  says: the code has the real EtherDelta trade function selector
  for:
  - action
  - evidence-1
- id: sel-order
  selector: '0xc6b330df38d6ef288c953f1f2835723531073ce2'
  fn: order(address,uint256,address,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an order function taking a signature
  for:
  - evidence-2
  - what
- id: sel-deposit
  selector: '0xc6b330df38d6ef288c953f1f2835723531073ce2'
  fn: deposit()
  says: the ETH held comes from traders' deposits
  for:
  - whose
- id: order-body
  bytecode: '0xc6b330df38d6ef288c953f1f2835723531073ce2'
  has: 5b60408051600160a060020a038b81168252602082018b905289811682840152606082018990526080820188905260a08201879052331660c082015260ff851660e08201526101008101849052610120810183905290517f91daf02b6d1454acd74c097a67e389a9d9371da3ff51366947022dc36748ce4d918190036101400190a1505050505050505050565b
  says: order()'s body logs the order with CALLER and returns, with no SSTORE
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c6b330df, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified EtherDelta-style exchange (15 copies; the card is this address): trade recovers and compares
    to the maker, order() only logs, withdraw forwards full gas: liveness. Moved to entry-by-own-signature-only,
    PQ-21, INFORMATIONAL. Refuter agreed.'
related: []
---

## What happens

This exchange fills an order only when a recovered address matches the maker and the order has not expired. order() only logs and stores nothing, so a maker with real code has no other way to place one. Withdrawals forward nearly all gas, so funds still leave.

## Evidence

- The [runtime code](https://etherscan.io/address/0xc6b330df38d6ef288c953f1f2835723531073ce2#code) masks a call's return value as an address, compares it with EQ, then checks the order's expiry, the recover-and-match shape of EtherDelta's trade.
- [order()](https://etherscan.io/address/0xc6b330df38d6ef288c953f1f2835723531073ce2#code) (selector 0x93f0bb51) emits an Order event built from the caller and stores nothing.
- [withdraw](https://etherscan.io/address/0xc6b330df38d6ef288c953f1f2835723531073ce2#code) (selector 0x2e1a7d4d) debits the caller's balance and forwards gas minus a fixed 0x8502, not a 2,300-gas stipend.

## Reviewer notes

### Mechanism

This 3,273-byte unverified contract's 12 selectors (0a19b14a trade, 2e1a7d4d withdraw, 338b5dea depositToken, 57786394 feeMake, 65e17c9d feeAccount, 6c86888b testTrade, 93f0bb51 order, 9e281a98 withdrawToken, c281309e feeTake, d0e30db0 deposit, f7888aec balanceOf, fb6e155f availableVolume) match the real, audited EtherDelta ABI selector for selector. At bytecode offset 0x3a0 (and again near 0x352/0x46b/0x4ba for its other order-checking branches), the code performs a CALL, then loads the return data, masks it as a 160-bit address (`600160a060020a0316`) and compares it with EQ to a stack value, then checks block.number against an expiry with NUMBER/GT/ISZERO (`89431115...`), exactly the shape of `(ecrecover(...) == user) && block.number <= expires` and matching the dossier's own static scan, which counts 2 ecrecover-like call sites in this code (scan.codes[0].n_ec). The decompiler's reconstruction of this as `ecrecover(...)` at the same sites corroborates this, though its hash argument is not fully resolved (used_decompiled; evidence_level stays bytecode). order() (0x93f0bb51, offset 0x1a0) only builds and emits an Order log (CALLER included) with no SSTORE in its body, so it creates no on-chain order a maker with real code could rely on instead. withdraw (0x2e1a7d4d) debits storage then CALLs the caller forwarding gas minus a fixed 0x8502 (not a 2,300-gas stipend), so ETH deposits remain withdrawable.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: a direct order path (signed-shortcut-lost): order() stores nothing (no SSTORE in its body, offset 0x1a0-0x1cc), so trade/availableVolume accept only the recovered-address check.
- Ruled out: funds locked: withdraw forwards gas minus a fixed constant, not a 2,300-gas stipend (offset 0x8e7-0x8ec).
- Ruled out: an admin function over user funds: the 12 selectors are trade, testTrade, availableVolume, order, deposit, depositToken, withdraw, withdrawToken, balanceOf and three fee getters, none admin-gated.

### Questions

- This row is one of 15 addresses sharing this code (dossier family 66e9a90643cc05b4f1ba2f1da19e0f71); this card covers only this address's own $30.4k.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
