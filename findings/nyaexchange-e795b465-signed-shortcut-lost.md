---
id: nyaexchange-e795b465-signed-shortcut-lost
format: 2
title: Order signature check recovers the maker with ECDSA
status: candidate
severity: INFORMATIONAL
justification: Order signatures are recovered with ECDSA and compared with the maker; a maker can also call atomicMatch
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe795b4652fce4bd613d52a5f7e7c415ad8ddd4e4'
  name: NyaExchange
  code: verified
  code_url: https://etherscan.io/address/0xb989effb7940a7abd3dd59b587e19951e5128ed9#code
  proxy_of: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: impl
  storage: '0xe795b4652fce4bd613d52a5f7e7c415ad8ddd4e4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b989effb7940a7abd3dd59b587e19951e5128ed9'
  says: the address holds the implementation in its EIP-1967 implementation slot
  for:
  - proxy_of
- id: name
  source: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  file: contracts/marketplace/NyaExchange.sol
  has: contract NyaExchange is
  says: the implementation declares contract NyaExchange
  line: 9
  for:
  - name
- id: upg
  source: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  file: contracts/marketplace/NyaExchange.sol
  has: function _authorizeUpgrade(
  says: the implementation declares an upgrade authorization function
  line: 127
  for:
  - notes
- id: val-head
  source: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  file: contracts/marketplace/exchange/ExchangeCore.sol
  has: function validateOrder(
  says: validateOrder is declared here
  line: 222
  for:
  - what
- id: val-body
  source: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  file: contracts/marketplace/exchange/ExchangeCore.sol
  has: ECDSA.recover(hash, sig.v, sig.r, sig.s)
  says: the whole validateOrder function recovers the signature with ECDSA
  lines:
  - 222
  - 246
  for:
  - evidence-1
  - justification
  - what
- id: val-cmp
  source: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  file: contracts/marketplace/exchange/ExchangeCore.sol
  has: if (ECDSA.recover(hash, sig.v, sig.r, sig.s) == order.maker) {
  says: the recovered address is compared with the order's maker
  line: 240
  for:
  - evidence-1
  - justification
  - what
- id: req-line
  source: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  file: contracts/marketplace/exchange/ExchangeCore.sol
  has: bytes32 hash = requireValidOrder(order, sig);
  says: cancelOrder calls requireValidOrder
  line: 257
  for:
  - notes
- id: match-head
  source: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  file: contracts/marketplace/exchange/ExchangeCore.sol
  has: function atomicMatch(
  says: atomicMatch is declared here
  line: 514
  for:
  - what
- id: buy-direct
  source: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  file: contracts/marketplace/exchange/ExchangeCore.sol
  has: if (buy.maker == msg.sender) {
  says: atomicMatch takes a different branch when the buy order's maker is the caller
  line: 523
  for:
  - justification
  - what
- id: buy-sig
  source: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  file: contracts/marketplace/exchange/ExchangeCore.sol
  has: buyHash = requireValidOrder(buy, buySig);
  says: the other branch validates the buy order's signature
  line: 529
  for:
  - notes
- id: sell-direct
  source: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  file: contracts/marketplace/exchange/ExchangeCore.sol
  has: if (sell.maker == msg.sender) {
  says: atomicMatch takes a different branch when the sell order's maker is the caller
  line: 533
  for:
  - notes
- id: sell-sig
  source: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  file: contracts/marketplace/exchange/ExchangeCore.sol
  has: sellHash = requireValidOrder(sell, sellSig);
  says: the other branch validates the sell order's signature
  line: 539
  for:
  - notes
- id: exch-param
  source: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  file: contracts/marketplace/exchange/ExchangeCore.sol
  has: if (order.exchange != address(this)) {
  says: validateOrderParameters compares the order's exchange with this contract
  line: 199
  for:
  - notes
- id: cancelled
  source: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  file: contracts/marketplace/exchange/ExchangeCore.sol
  has: if (cancelledOrFinalized[hash]) {
  says: validateOrder rejects an order whose hash is cancelledOrFinalized
  line: 235
  for:
  - notes
- id: entry-head
  source: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  file: contracts/marketplace/exchange/Exchange.sol
  has: function atomicMatch_(
  says: atomicMatch_ is declared here
  line: 36
  for:
  - notes
- id: cancel-head
  source: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  file: contracts/marketplace/exchange/Exchange.sol
  has: function cancelOrder_(
  says: cancelOrder_ is declared here
  line: 103
  for:
  - notes
- id: cancel-sender
  source: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  file: contracts/marketplace/exchange/ExchangeCore.sol
  has: require(msg.sender == order.maker);
  says: cancelOrder requires the caller to be the order's maker
  line: 260
  for:
  - notes
- id: no-1271
  bytecode: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  absent: true
  says: the implementation's runtime code does not contain the selector 1626ba7e
  has: 1626ba7e
  for:
  - what
- id: fee
  call: '0xe795b4652fce4bd613d52a5f7e7c415ad8ddd4e4'
  fn: MAKER_RELAYER_FEE()(uint256)
  args: []
  is: 500
  says: the exchange reads a maker fee of 500
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe795b4652fce4bd613d52a5f7e7c415ad8ddd4e4'
  is: 0
  says: the exchange's ETH balance reads 0
  for:
  - what
- id: buy-params
  source: '0xb989effb7940a7abd3dd59b587e19951e5128ed9'
  file: contracts/marketplace/exchange/ExchangeCore.sol
  lines:
  - 523
  - 527
  has: validateOrderParameters(buy),
  says: the branch for a buy order whose maker is the caller requires validateOrderParameters(buy)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xe795b465, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Order signatures are recovered with ECDSA and compared with the maker; a
    maker can also call atomicMatch itself. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both PQ-19 halves are backed: validateOrder (lines 222-246) recovers with ECDSA and compares with order.maker (val-body, val-cmp), and atomicMatch skips requireValidOrder when the maker is msg.sender (buy-direct, sell-direct, buy-params) with no 1271 selector (no-1271). Liveness is stated as not read, an open question of a candidate; fee, balance, proxy and name checks pass."
  claims: "2f5e5d41f7c9026c86787846096a8433761e4da915df1f1c41c05b5f57e49463"
related: []
---

## What happens

The exchange recovers an order's signature with ECDSA and compares the result with the order's maker. A maker that is the caller of atomicMatch takes a branch that checks the order parameters. The maker fee reads 500; the ETH balance reads 0. Whether it accepts orders now is not read.

## Evidence

- [validateOrder](https://etherscan.io/address/0xb989effb7940a7abd3dd59b587e19951e5128ed9#code) recovers the signature with ECDSA and compares it with the maker.

## Reviewer notes

### Mechanism

val-body and val-cmp show the maker comparison; buy-direct, buy-sig, sell-direct and sell-sig show the caller branches; no-1271 reads the selector absent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: cancelOrder_ (cancel-head) calls requireValidOrder (req-line) and requires the caller to be the maker (cancel-sender): not judged as a direct twin here.

### Questions

- Order inputs (expiration time, sale kind, exchange field) are caller inputs and were not read, so whether any given order can match is not read here.
- cancelOrder_ has the signature check and the caller check together; whether that is a PQ-19 act was not judged.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
