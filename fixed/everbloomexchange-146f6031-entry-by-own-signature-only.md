---
id: everbloomexchange-146f6031-entry-by-own-signature-only
format: 2
title: Everbloom makers lose order fills if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a maker with real code; the taker sends and loses the fill, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x146f603102d322c1aebf3d7be8b2d54e64e33327'
  name: EverbloomExchange
  code: verified
  code_url: https://etherscan.io/address/0x146f603102d322c1aebf3d7be8b2d54e64e33327#code
  copies: 1
  admin: '0x36779c4613471a4227f4020365f39bcb9970f10d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell makers to have their orders filled or cancel them before their account takes real code; a taker sends
  fillOrder.
evidence_level: source
checks:
- id: sig
  source: '0x146f603102d322c1aebf3d7be8b2d54e64e33327'
  file: EverbloomExchange.sol
  line: 1280
  has: if (!isValidSignature(orderInfo.orderHash, order.maker, order.signature)) {
  says: getOrderInfo checks the order signature against order.maker
  for:
  - evidence-1
  - what
- id: rec
  source: '0x146f603102d322c1aebf3d7be8b2d54e64e33327'
  file: EverbloomExchange.sol
  lines:
  - 1477
  - 1485
  has: return signer == ecrecover(
  says: isValidSignature compares the signer with ecrecover
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: fill
  source: '0x146f603102d322c1aebf3d7be8b2d54e64e33327'
  file: EverbloomExchange.sol
  lines:
  - 1053
  - 1060
  has: nonReentrant
  says: fillOrder is public and the taker sends it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cancel
  source: '0x146f603102d322c1aebf3d7be8b2d54e64e33327'
  file: EverbloomExchange.sol
  line: 1350
  has: require(order.maker == msg.sender, "INVALID_MAKER");
  says: cancelOrder is the maker's own call and only cancels
  for:
  - action
  - evidence-3
- id: expiry
  source: '0x146f603102d322c1aebf3d7be8b2d54e64e33327'
  file: EverbloomExchange.sol
  line: 1298
  has: if (block.timestamp >= order.expires) {
  says: an order is accepted only before its expiry
  for:
  - notes
- id: taker-caller
  source: '0x146f603102d322c1aebf3d7be8b2d54e64e33327'
  file: EverbloomExchange.sol
  line: 1412
  has: msg.sender,
  says: emitFillOrderEvent records the caller (msg.sender) as the taker of the fill
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-146f6031, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EverbloomExchange, verified source: makers sign orders; getOrderInfo recovers the maker with ecrecover
    and requires it to equal order.maker; fillOrder is public and the taker (msg.sender) sends it; cancel requires
    order.maker == msg.sender. PQ-21 INFORMATIONAL, impact liveness, unfixed no-vouch: the taker sends the fill,
    so a maker whose account takes real code cannot vouch and loses fills; its bank balance stays withdrawable.
    Sender check taker-caller added; refuter agreed.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getOrderInfo recovers the maker with ecrecover and requires order.maker; the taker sends fillOrder; checks pass."
  claims: "54b16bf91df2fe02105ee7a4bf34f5a2af7070f0b7cf5f601ff3791088adf187"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the taker sends the call and loses the fill when the maker's signature fails, so it calls the maker's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The taker sends the call and loses the fill if the maker's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "bacf2d5fda64ffcc1f7175327a9d3f171ae7a299ffda8ef798b46cc0af8a4e35"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fill and taker-caller show the taker sends fillOrder and loses the fill when the maker's signature fails, so it calls that wallet first: covered"
  claims: "bacf2d5fda64ffcc1f7175327a9d3f171ae7a299ffda8ef798b46cc0af8a4e35"
related: []
---

## What happens

Makers sign orders that a taker fills through fillOrder; ecrecover must return the order's maker. The maker's bank balance stays withdrawable. The taker sends the call and loses the fill if that signature fails, so it can call the maker's wallet first, which vouches.

## Evidence

- [getOrderInfo](https://etherscan.io/address/0x146f603102d322c1aebf3d7be8b2d54e64e33327#code) marks an order INVALID_SIGNATURE unless isValidSignature recovers order.maker.
- [isValidSignature](https://etherscan.io/address/0x146f603102d322c1aebf3d7be8b2d54e64e33327#code) returns signer == ecrecover of the eth-signed order hash.
- [fillOrder](https://etherscan.io/address/0x146f603102d322c1aebf3d7be8b2d54e64e33327#code) is public and the taker sends it; cancelOrder requires the maker as caller.

## Reviewer notes

### Mechanism

getOrderInfo computes the order hash and calls isValidSignature(orderHash, order.maker, signature); if it returns false the order status is INVALID_SIGNATURE. isValidSignature reads v, r and s and returns signer == ecrecover(keccak256(eth-signed prefix, hash), v, r, s). fillOrder is public nonReentrant and calls fillOrderInternal with msg.sender as the taker; matchOrders is public too. An order stays open until it expires, is fully filled or cancelled. The maker's tokens sit in the order's bank and are withdrawn from the bank, not here. The taker sends the call and loses the fill when the maker's signature fails, so it can call the maker's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: isValidSignature calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct fill by the maker: none; fillOrder and matchOrders are sent by the taker and cancelOrder only cancels.
- Ruled out: Maker funds locked: the order's tokens sit in its bank, which pays them out; this contract holds none of the maker's funds.
- Ruled out: State at the block: an order that is not filled, expired or cancelled is fillable.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
