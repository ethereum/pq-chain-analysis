---
id: wyvernexchange-7f616367-signed-shortcut-lost
format: 2
title: Order makers whose accounts take real code lose signed orders here
status: confirmed
severity: INFORMATIONAL
justification: Signed orders stop for makers with real code; on-chain approval stays, so it is a notice.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  name: WyvernExchange
  code: verified
  code_url: https://etherscan.io/address/0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7d879ba2440d426c68f5af49e420981b3592df96'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers with real-code accounts to list orders with approveOrder_ instead of signing them.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  file: contracts/exchange/ExchangeCore.sol
  line: 412
  has: if (ecrecover(hash, sig.v, sig.r, sig.s) == order.maker) {
  says: validateOrder accepts an order whose ECDSA signature recovers the maker
  for:
  - evidence-1
  - justification
  - what
- id: approved
  source: '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  file: contracts/exchange/ExchangeCore.sol
  line: 407
  has: if (approvedOrders[hash]) {
  says: validateOrder accepts an order its maker approved on chain, before any signature is checked
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  file: contracts/exchange/ExchangeCore.sol
  line: 430
  has: require(msg.sender == order.maker);
  says: approveOrder takes the maker's own call, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-entry
  source: '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  file: contracts/exchange/Exchange.sol
  line: 115
  has: function approveOrder_ (
  says: approveOrder_ is the public entry that approves an order on chain
  for:
  - action
  - evidence-2
  - what
- id: self-match-buy
  source: '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  file: contracts/exchange/ExchangeCore.sol
  line: 709
  has: if (buy.maker == msg.sender) {
  says: a buy maker that sends the match is not asked for a signature
  for:
  - evidence-2
- id: self-match-sell
  source: '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  file: contracts/exchange/ExchangeCore.sol
  line: 717
  has: if (sell.maker == msg.sender) {
  says: a sell maker that sends the match is not asked for a signature
  for:
  - evidence-2
- id: pause-gate
  source: '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  file: contracts/exchange/Exchange.sol
  lines:
  - 221
  - 223
  has: whenNotPaused
  says: atomicMatch_, the signed path's entry, runs only while the exchange is not paused
  for:
  - what
- id: unpause
  source: '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  file: contracts/exchange/ExchangeCore.sol
  line: 158
  has: function unPause() public onlyOwner {
  says: the owner can unpause
  for:
  - notes
- id: proxy-call
  source: '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  file: contracts/exchange/ExchangeCore.sol
  line: 771
  has: require(proxy.proxy(sell.target, sell.howToCall, sell.callData), "Cannot call through proxy");
  says: a match moves the asset through the seller's proxy, which must accept the exchange
  for:
  - what
- id: registry-fixed
  source: '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  file: contracts/WyvernExchange.sol
  line: 30
  has: registry = registryAddress;
  says: the registry is set in the constructor; no other line assigns it
  for:
  - what
- id: paused
  call: '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  fn: paused()(bool)
  args: []
  is: false
  says: the exchange is not paused at the block
  for:
  - what
- id: registry
  call: '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  fn: registry()(address)
  args: []
  is: '0x0dc8de9e339f3075846ce577f45163dc3537c922'
  says: the registry whose proxies the exchange calls
  for:
  - what
- id: registry-auth
  call: '0x0dc8de9e339f3075846ce577f45163dc3537c922'
  fn: contracts(address)(bool)
  args:
  - '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  is: true
  says: the registry authorizes this exchange to call users' proxies
  for:
  - what
- id: ttp
  call: '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  fn: tokenTransferProxy()(address)
  args: []
  is: '0x12be8e700f536063efa193009e601b779214f1b9'
  says: the token transfer proxy that moves token payments
  for:
  - what
- id: ttp-registry
  call: '0x12be8e700f536063efa193009e601b779214f1b9'
  fn: registry()(address)
  args: []
  is: '0x0dc8de9e339f3075846ce577f45163dc3537c922'
  says: the token transfer proxy uses the same registry
  for:
  - what
- id: no-1271
  bytecode: '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-oz56
  bytecode: '0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8'
  has: 0b135d3f
  absent: true
  says: the runtime code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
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
- who: r-7f616367, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this Wyvern-style exchange accepts a maker''s
    order by ECDSA signature or by on-chain approval (approveOrder_); no ERC-1271 path. Live: not paused and its
    registry authorizes it. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateOrder (ExchangeCore.sol 407-412) takes approvedOrders or ecrecover==maker, no ERC-1271; approveOrder_ needs msg.sender==maker (430); path live: paused false, registry authorizes"
  claims: "c76e3b69dc3befc9c4754a41c75338bcc459de408077b03400aac2ac32c7ff7c"
related: []
---

## What happens

This exchange fills an order if its maker approved it on chain or signed it with ECDSA. A maker whose account takes real code can no longer sign orders; an EIP-7702 delegation keeps working. Approving on chain still works. At the block it is not paused and its registry authorizes it.

## Evidence

- [validateOrder](https://etherscan.io/address/0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8#code) accepts an order approved on chain or one whose ECDSA signature recovers its maker; no ERC-1271.
- [approveOrder_](https://etherscan.io/address/0x7f6163674b6fd9c3d7238f2c5f958ac5c9a40af8#code) lets a maker approve its own order by a direct call; atomicMatch_ skips the signature for the sender.

## Reviewer notes

### Mechanism

atomicMatch_ (Exchange.sol 209-233, whenNotPaused) calls atomicMatch (ExchangeCore.sol 701-787). For each side whose maker is not msg.sender, requireValidOrder calls validateOrder (388-417): parameters valid (exchange == this, sale kind, split-fee minimums), not in cancelledOrFinalized, then approvedOrders[hash] or ecrecover(hash, v, r, s) == order.maker. There is no ERC-1271 branch. A maker that sends the match itself skips the signature (709, 717). approveOrder_ (Exchange.sol 115-131, whenNotPaused) sets approvedOrders[hash] when msg.sender == order.maker (ExchangeCore.sol 430, 441). The match then moves assets through the seller's proxy from registry.proxies (744-771), which accepts calls from contracts the registry authorizes; the registry and token transfer proxy are set only in the constructor (WyvernExchange.sol 30-31). The owner can pause and unpause (ExchangeCore.sol 150-160).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: validateOrder has none (lines 405-416) and the runtime code has no ERC-1271 selector in either form.
- Ruled out: a signature others already acted on (PQ-15): a signed order is checked in the same call that fills it; a migrated maker's old signed orders simply stop filling.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas (line 412).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
