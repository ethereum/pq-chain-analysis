---
id: bebop-0b907887-entry-by-own-signature-only
format: 2
title: Bebop takers lose swaps if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a taker with real code; the maker sends and loses the swap, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b9078874a97d608b7c0c81c2c6998ab5185f8af'
  name: Bebop
  code: verified
  code_url: https://etherscan.io/address/0x0b9078874a97d608b7c0c81c2c6998ab5185f8af#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell takers to finish their swaps before their account takes real code; the maker sends SettleOrder.
evidence_level: source
checks:
- id: rec
  source: '0x0b9078874a97d608b7c0c81c2c6998ab5185f8af'
  file: Bebop.sol
  line: 275
  has: address trader = ecrecover(h, v, r, s);
  says: assertValidOrder recovers the taker with ecrecover
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x0b9078874a97d608b7c0c81c2c6998ab5185f8af'
  file: Bebop.sol
  line: 277
  has: require(trader == order.taker_address, "Invalid signature");
  says: the recovered signer must equal order.taker_address
  for:
  - evidence-1
  - what
- id: neq
  source: '0x0b9078874a97d608b7c0c81c2c6998ab5185f8af'
  file: Bebop.sol
  line: 278
  has: require(msg.sender != trader, "Maker/taker must be different address");
  says: the taker must differ from the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: maker
  source: '0x0b9078874a97d608b7c0c81c2c6998ab5185f8af'
  file: Bebop.sol
  line: 279
  has: require(msg.sender == order.maker_address, "Maker address mismatch");
  says: the caller must be the order's maker
  for:
  - action
  - evidence-2
  - justification
  - what
- id: expiry
  source: '0x0b9078874a97d608b7c0c81c2c6998ab5185f8af'
  file: Bebop.sol
  line: 280
  has: require(order.expiry > block.timestamp, "Signature expired");
  says: an order is accepted only before its expiry
  for:
  - evidence-3
- id: reuse
  source: '0x0b9078874a97d608b7c0c81c2c6998ab5185f8af'
  file: Bebop.sol
  line: 285
  has: require(!Signatures[h], "Signature reuse");
  says: an order hash can be settled once
  for:
  - evidence-3
- id: settle
  source: '0x0b9078874a97d608b7c0c81c2c6998ab5185f8af'
  file: Bebop.sol
  line: 360
  has: function SettleOrder(Order memory order, bytes memory sig)
  says: SettleOrder is the entry point that settles an order
  for:
  - evidence-2
  - what
- id: pull
  source: '0x0b9078874a97d608b7c0c81c2c6998ab5185f8af'
  file: Bebop.sol
  lines:
  - 375
  - 381
  has: order.taker_address,
  says: SettleOrder pulls base tokens from the taker's wallet by transferFrom
  for:
  - evidence-2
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
- who: r-0b907887, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-181, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bebop, verified source: makers fill signed taker orders through SettleOrder; assertValidOrder recovers
    the taker with ecrecover and requires it to equal order.taker_address and to differ from the maker who sends
    (msg.sender == order.maker_address). PQ-21 INFORMATIONAL, impact liveness, unfixed no-vouch: the maker sends
    SettleOrder, so a taker whose account takes real code cannot vouch and loses the swap; its tokens stay in its
    wallet. Refuter agreed; draft written in this lane''s author session.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SettleOrder recovers the taker with ecrecover and requires it to equal order.taker_address and differ from the maker caller; the taker cannot vouch; checks pass."
  claims: "12828a9964ca1dd872324007c9c9f8995b9659ea27958a716002883aee900f4e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the maker sends the call and loses the swap when the taker's signature fails, so it calls the taker's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The maker sends the call and loses the swap if the taker's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "6a9072f986cc86b2d5694a3c3fd74e6fb15929830ec32b5589e368a05d30aa40"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rec and cmp show the maker sends SettleOrder and loses the swap when the taker's signature fails, so it calls that wallet first: covered"
  claims: "6a9072f986cc86b2d5694a3c3fd74e6fb15929830ec32b5589e368a05d30aa40"
related: []
---

## What happens

Makers fill signed taker orders through SettleOrder, which recovers the taker with ecrecover and requires it to equal order.taker_address. The maker sends and loses the swap if that fails, so it can call the taker's wallet first, which vouches.

## Evidence

- [assertValidOrder](https://etherscan.io/address/0x0b9078874a97d608b7c0c81c2c6998ab5185f8af#code) recovers the taker with ecrecover and requires it to equal order.taker_address and differ from msg.sender.
- [SettleOrder](https://etherscan.io/address/0x0b9078874a97d608b7c0c81c2c6998ab5185f8af#code) requires the caller to be the maker and pulls the taker's tokens with transferFrom.
- [SettleOrder](https://etherscan.io/address/0x0b9078874a97d608b7c0c81c2c6998ab5185f8af#code) accepts a fresh unexpired order, so the path is open at the block.

## Reviewer notes

### Mechanism

SettleOrder calls assertValidOrder, which parses the signature, hashes the order, and recovers trader = ecrecover(h, v, r, s). It requires trader == order.taker_address, msg.sender != trader, msg.sender == order.maker_address, order.expiry > block.timestamp, positive quantities and an unused signature hash. SettleOrder then marks the hash used, transfers the quote from msg.sender (the maker) to the receiver, and pulls the base tokens from order.taker_address to msg.sender by transferFrom. SettleOrder2 and SettleOrder3 repeat the same checks with their order shapes. The maker sends the call and loses the swap when the taker's signature fails, so it can call the taker's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: assertValidOrder calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct call by the taker: assertValidOrder requires msg.sender == maker_address and msg.sender != trader.
- Ruled out: Taker funds locked: tokens stay in the taker's wallet under allowance and move by transferFrom only when the swap settles.
- Ruled out: State at the block: an order with a future expiry and an unused signature hash is open.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
