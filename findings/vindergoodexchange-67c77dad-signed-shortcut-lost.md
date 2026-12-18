---
id: vindergoodexchange-67c77dad-signed-shortcut-lost
format: 2
title: Vindergood Exchange makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Only makers who move to real code lose signed orders; on-chain approval and matching their own orders
  remain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67c77dadce3f5c074c9436052a6f21641084d892'
  name: VindergoodExchange
  code: verified
  code_url: https://etherscan.io/address/0xcdb33cd7479cfa9de696f96b162b0d01dfce7801#code
  proxy_of: '0xcdb33cd7479cfa9de696f96b162b0d01dfce7801'
  copies: 2
  family: 81f815bbed8e06ee2e361a62cf37b0f4
  upgradeable: 'yes'
  admin: '0xb65240b898ecd307db1d3dc1a98c4ff77183d482'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell makers to approve orders on chain with approveOrder_ once their accounts take real code, instead of
  signing them.
evidence_level: source
checks:
- id: ecdsa
  source: '0xcdb33cd7479cfa9de696f96b162b0d01dfce7801'
  file: contracts/exchange/ExchangeMain.sol
  line: 408
  has: if (ecrecover(hash, sig.v, sig.r, sig.s) == order.maker) {
  says: an order counts when its ECDSA signature recovers the maker
  for:
  - evidence-1
  - justification
  - what
- id: approved
  source: '0xcdb33cd7479cfa9de696f96b162b0d01dfce7801'
  file: contracts/exchange/ExchangeMain.sol
  line: 403
  has: if (approvedOrders[hash]) {
  says: an order approved on chain counts without a signature
  for:
  - evidence-1
  - what
- id: approve
  source: '0xcdb33cd7479cfa9de696f96b162b0d01dfce7801'
  file: contracts/exchange/ExchangeMain.sol
  lines:
  - 426
  - 437
  has: require(msg.sender == order.maker);
  says: approveOrder requires the maker as caller and marks the order approved
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  source: '0xcdb33cd7479cfa9de696f96b162b0d01dfce7801'
  file: contracts/exchange/Exchange.sol
  lines:
  - 208
  - 243
  has: return approveOrder(order, orderbookInclusionDesired);
  says: approveOrder_ is a public entry to approveOrder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sel
  selector: '0xcdb33cd7479cfa9de696f96b162b0d01dfce7801'
  fn: approveOrder_(address[7],uint256[7],uint8,uint8,uint8,uint8,bytes,bytes,bytes,bool)
  says: the implementation code has approveOrder_
  for:
  - action
  - evidence-2
- id: self-maker
  source: '0xcdb33cd7479cfa9de696f96b162b0d01dfce7801'
  file: contracts/exchange/ExchangeMain.sol
  lines:
  - 913
  - 924
  has: if (sell.maker == msg.sender) {
  says: atomicMatch skips the signature for an order whose maker sends the match
  for:
  - justification
  - what
- id: init
  call: '0x67c77dadce3f5c074c9436052a6f21641084d892'
  fn: registry()(address)
  is: '0x275677BcaD33CbfFC5b01A65505346cbFa13055a'
  says: 'the proxy is initialized: its registry is set'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-67c77dad, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: VinderGood exchange orders pass by on-chain approveOrder_, self-match or ECDSA;
    a maker with real code loses only the ECDSA path and can cancel with cancelOrder_. LOW -> INFORMATIONAL. Refuter
    agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vindergoodexchange-67c77dad-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "705a99d0d1b1dcc82d4c2f989261d3121bd9e1a460567a56103f5857d05bade1"
related: []
---

## What happens

Vindergood Exchange fills an order when its maker approved it on chain, sends the match itself, or signed it with ECDSA. A maker whose account takes real code loses the signed path only; on-chain approval and direct matching still work, and an EIP-7702 delegation keeps signing.

## Evidence

- [validateOrder](https://etherscan.io/address/0xcdb33cd7479cfa9de696f96b162b0d01dfce7801#code) accepts an order approved on chain, or one whose ECDSA signature recovers the maker.
- [approveOrder_](https://etherscan.io/address/0xcdb33cd7479cfa9de696f96b162b0d01dfce7801#code) lets the maker approve an order by its own call, with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to VindergoodExchange (a Wyvern-style exchange, initialized: registry() is set). atomicMatch_ (Exchange.sol) builds both orders and calls atomicMatch (ExchangeMain.sol 903-): an order whose maker is msg.sender is only checked by validateOrderParameters (913-924); any other order goes through requireValidOrder -> validateOrder (384-415): parameters valid, not cancelledOrFinalized, then approvedOrders[hash] (403) or ecrecover(hash, v, r, s) == order.maker (408). approveOrder_ (Exchange.sol 208-) calls approveOrder (420-), which requires msg.sender == order.maker (426) and sets approvedOrders[hash] = true (437). So a maker whose account takes real code loses only the ECDSA path; it can still approve its order on chain or match it itself. cancelOrder_ requires msg.sender == maker and a valid order (approved or signed), so the maker can still cancel orders it approved. Guards on the signed path: validateOrderParameters (exchange == this, sale kind/expiry), cancelledOrFinalized, nonReentrant; no pause flag, no owner role, no deadline beyond the order's own expiry.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for makers with code: validateOrder has none, and isValidSignature(bytes32,bytes) 0x1626ba7e is absent from the implementation code.
- Ruled out: a pause or owner gate on matching: the owner functions in ExchangeMain are all commented out and pause() 0x8456cb59 is absent from the implementation code.
- Ruled out: a rated signature-rechecked issue: a matcher holding a signed order cannot rely on it, since the maker can already cancel it with cancelOrder_ without migrating.
- Ruled out: an uninitialized address: registry() returns 0x275677bcad33cbffc5b01a65505346cbfa13055a at the block.
- Ruled out: a fixed gas amount for the recovery: validateOrder uses the Solidity ecrecover builtin, which forwards all available gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
