---
id: eraxexchange-30a62b07-signed-shortcut-lost
format: 2
title: Order makers whose accounts take real code lose signed orders here
status: confirmed
severity: INFORMATIONAL
justification: Signed orders stop for makers with real code; sending the match oneself stays, so it is a notice.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  name: EraxExchange
  code: verified
  code_url: https://etherscan.io/address/0x30a62b07169e19bb24da82b777d7baf64c95bc81#code
  copies: 1
  upgradeable: 'no'
  admin: '0x24b56e3543b411dbed4379beba5d6e127e564835'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers with real code to send atomicMatch_ themselves; in an Ether sale the sender pays, so the buyer
  sends it.
evidence_level: source
checks:
- id: ecdsa
  source: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  file: EraxExchange.sol
  line: 1740
  has: if (ecrecover(hash, sig.v, sig.r, sig.s) == order.maker) {
  says: validateOrder accepts an order whose ECDSA signature recovers the maker
  for:
  - evidence-1
  - justification
  - what
- id: approved
  source: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  file: EraxExchange.sol
  line: 1735
  has: if (approvedOrders[hash]) {
  says: validateOrder also accepts an order marked approved on chain
  for:
  - notes
- id: approve-internal
  source: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  file: EraxExchange.sol
  lines:
  - 1752
  - 1753
  has: internal
  says: approveOrder, the only writer of approvedOrders, is internal
  for:
  - evidence-2
  - what
- id: no-approve-entry
  selector: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  fn: approveOrder_(address[7],uint256[9],uint8,uint8,uint8,uint8,bytes,bytes,bool)
  absent: true
  says: the runtime code has no Wyvern approveOrder_ entry
  for:
  - evidence-2
  - what
- id: no-approve-entry-10
  selector: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  fn: approveOrder_(address[7],uint256[10],uint8,uint8,uint8,uint8,bytes,bytes,bool)
  absent: true
  says: the runtime code has no approveOrder_ entry in this order layout either
  for:
  - what
- id: match-entry
  selector: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  fn: atomicMatch_(address[14],uint256[20],uint8[8],bytes,bytes,bytes,bytes,uint8[2],bytes32[5])
  says: atomicMatch_ is a public entry of the runtime code
  for:
  - action
  - what
- id: self-buy
  source: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  file: EraxExchange.sol
  line: 2037
  has: if (buy.maker == msg.sender) {
  says: a buy maker that sends the match is not asked for a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: self-sell
  source: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  file: EraxExchange.sol
  line: 2045
  has: if (sell.maker == msg.sender) {
  says: a sell maker that sends the match is not asked for a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: proxy-call
  source: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  file: EraxExchange.sol
  line: 2099
  has: require(proxy.proxy(sell.target, sell.howToCall, sell.callData),"25");
  says: a match moves the asset through the seller's proxy
  for:
  - notes
- id: registry-fixed
  source: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  file: EraxExchange.sol
  line: 2240
  has: registry = registryAddress;
  says: the registry is set in the constructor
  for:
  - notes
- id: registry
  call: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  fn: registry()(address)
  args: []
  is: '0xd5b9e02fbc12fe0c5f67205545deece6ee3d0352'
  says: the registry whose proxies the exchange calls
  for:
  - what
- id: registry-auth
  call: '0xd5b9e02fbc12fe0c5f67205545deece6ee3d0352'
  fn: contracts(address)(bool)
  args:
  - '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  is: true
  says: the registry authorizes this exchange to call users' proxies
  for:
  - what
- id: no-1271
  bytecode: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: owner
  call: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  fn: owner()(address)
  args: []
  is: '0x24b56e3543b411dbed4379beba5d6e127e564835'
  says: the owner, who can change fees only, is set
  for:
  - notes
- id: approve-call-reverts
  call: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  data: '0x074553b60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e00000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: an on-chain approveOrder_ call, as in Wyvern, reverts at the block
  for:
  - evidence-2
  - what
- id: eth-sender-pays
  source: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  file: EraxExchange.sol
  lines:
  - 1972
  - 1975
  has: require(msg.value >= requiredAmount,"17");
  says: in an Ether sale the match sender pays the price with msg.value, and the seller is paid
  for:
  - action
- id: cancel-valid
  source: '0x30a62b07169e19bb24da82b777d7baf64c95bc81'
  file: EraxExchange.sol
  line: 1791
  has: bytes32 hash = requireValidOrder(order, sig);
  says: cancelling an order first requires a valid order and signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-30a62b071, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: sending atomicMatch_ oneself does not let a seller with code sell for Ether (Ether comes
    only from the match sender''s msg.value, lines 1974-1975); the action should say a seller with code can still
    take ERC-20 bids by sending the match, while Ether listings need a signed sell order and are lost to it (the
    card was edited after this answer)'
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled again after the card check rejected it as unproven: the reader had the flagged sentences
    backed by new checks (attempted calls that revert, storage, selector and source reads at block 26438999) or
    dropped them; the finding, pattern and rating are unchanged. The earlier settle note still describes the contract.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateOrder ecrecover (EraxExchange.sol:1740), no 1271, self-match skip (2037, 2045), approveOrder_ call reverts; registry authorizes the exchange at the block: live"
  claims: "50aebde6f49cf8039b9a198a6853a3b09bbbeb0a7c290e5f2137b81ddac886f8"
related: []
---

## What happens

This exchange fills an order its maker signed with ECDSA, or one its maker matches by sending the call. A maker whose account takes real code can no longer sign orders; an EIP-7702 delegation keeps working. No public function approves an order on chain. At the block its registry authorizes it.

## Evidence

- [validateOrder](https://etherscan.io/address/0x30a62b07169e19bb24da82b777d7baf64c95bc81#code) accepts an order whose ECDSA signature recovers its maker; no ERC-1271.
- [atomicMatch](https://etherscan.io/address/0x30a62b07169e19bb24da82b777d7baf64c95bc81#code) skips the signature for a maker that sends the match; approveOrder is internal and never reached.

## Reviewer notes

### Mechanism

atomicMatch_ (public, lines 2192-2213) calls atomicMatch (2029-2105). For each side whose maker is not msg.sender, requireValidOrder (1673-1680) calls validateOrder (1716-1746): parameters valid, not in cancelledOrFinalized, then approvedOrders[hash] (1735) or ecrecover(hash, v, r, s) == order.maker (1740). No ERC-1271 branch. A maker that sends the match itself skips the signature (2037, 2045). approveOrder (1752) is internal; the runtime code holds no approveOrder_ selector, and a call of approveOrder_ reverts at the block. The match moves assets through the seller's proxy from registry.proxies (2072-2099), which accepts calls from contracts the registry authorizes; the registry is written in the constructor (2240). The owner functions in the source set fees and the fee recipient (1538-1566). cancelOrder needs a valid signature (1791), but a migrated maker's old signed orders stop filling anyway. In an Ether sale the match sender pays the price with msg.value to the seller (1972-1975), so the buyer sends that match.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for makers with real code: validateOrder has none (lines 1733-1745) and the runtime code holds neither ERC-1271 selector.
- Ruled out: An on-chain approval path as in Wyvern: approveOrder is internal (line 1753), the runtime code has no approveOrder_ selector in the 9- or 10-uint form, and a call of approveOrder_ reverts at the block.
- Ruled out: A signature others already acted on (PQ-15): a signed order is checked in the same call that fills it; a migrated maker's old orders simply stop filling.
- Ruled out: A fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas (line 1740).
- Ruled out: Other addresses running this code: the review's copies and runs tables name none, and the address is not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
