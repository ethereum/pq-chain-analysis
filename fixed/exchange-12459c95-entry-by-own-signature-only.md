---
id: exchange-12459c95-entry-by-own-signature-only
format: 2
title: Exchange makers whose accounts take real code can no longer sign orders
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves to real code; its tokens stay in its own wallet, and taking orders stays
  open.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12459c951127e0c374ff9105dda097662a027093'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x12459c951127e0c374ff9105dda097662a027093#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Tell makers that once their accounts take real code their signed orders stop filling; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: sig-maker
  source: '0x12459c951127e0c374ff9105dda097662a027093'
  file: Exchange.sol
  lines:
  - 324
  - 330
  has: order.maker,
  says: fillOrder requires the order's signature to be valid for the maker named in the order
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x12459c951127e0c374ff9105dda097662a027093'
  file: Exchange.sol
  line: 655
  has: return signer == ecrecover(
  says: isValidSignature compares a bare ecrecover result with the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker-direct
  source: '0x12459c951127e0c374ff9105dda097662a027093'
  file: Exchange.sol
  line: 322
  has: require(order.taker == address(0) || order.taker == msg.sender);
  says: the taker is whoever sends fillOrder; no taker signature is checked
  for:
  - evidence-2
  - justification
  - what
- id: maker-pays
  source: '0x12459c951127e0c374ff9105dda097662a027093'
  file: Exchange.sol
  lines:
  - 358
  - 369
  has: order.maker,
  says: a fill pulls tokens from the maker's wallet to the sender and from the sender to the maker
  for:
  - evidence-2
  - justification
  - what
- id: cancel-direct
  source: '0x12459c951127e0c374ff9105dda097662a027093'
  file: Exchange.sol
  line: 433
  has: require(order.maker == msg.sender);
  says: cancelOrder needs only the maker's own call
  for:
  - evidence-2
  - what
- id: no-owner
  source: '0x12459c951127e0c374ff9105dda097662a027093'
  file: Exchange.sol
  line: 218
  has: contract Exchange is SafeMath {
  says: the exchange inherits no owner or pause
  for:
  - notes
- id: ttp-set
  source: '0x12459c951127e0c374ff9105dda097662a027093'
  file: Exchange.sol
  line: 281
  has: TOKEN_TRANSFER_PROXY_CONTRACT = _tokenTransferProxy;
  says: the token transfer proxy is set only in the constructor
  for:
  - notes
- id: no-1271
  bytecode: '0x12459c951127e0c374ff9105dda097662a027093'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x12459c951127e0c374ff9105dda097662a027093'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: ttp-addr
  call: '0x12459c951127e0c374ff9105dda097662a027093'
  fn: TOKEN_TRANSFER_PROXY_CONTRACT()(address)
  is: '0x8da0d80f5007ef1e431dd2127178d224e32c2ef4'
  says: the exchange moves tokens through this token transfer proxy
  for:
  - evidence-3
  - what
- id: ttp-auth
  call: '0x8da0d80f5007ef1e431dd2127178d224e32c2ef4'
  fn: authorized(address)(bool)
  args:
  - '0x12459c951127e0c374ff9105dda097662a027093'
  is: 'true'
  says: the proxy still authorizes this exchange to move approved tokens
  for:
  - evidence-3
  - what
- id: ttp-owner
  call: '0x8da0d80f5007ef1e431dd2127178d224e32c2ef4'
  fn: owner()(address)
  is: '0x01d9f4d104668cdc0b6d13c45dff5e15d58d8f28'
  says: the proxy's owner, who can remove or add authorized exchanges
  for:
  - notes
- id: owner-code
  code: '0x01d9f4d104668cdc0b6d13c45dff5e15d58d8f28'
  is: contract
  bytes: 10166
  says: the proxy's owner is a contract, not an account key
  for:
  - notes
- id: ttp-src-remove
  source: '0x12459c951127e0c374ff9105dda097662a027093'
  file: Exchange.sol
  lines:
  - 127
  - 129
  has: onlyOwner
  says: the proxy's code in this file lets only its owner remove an authorized address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-12459c95, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost (LOW) to entry-by-own-signature-only, INFORMATIONAL PQ-21 (confirmed):
    Exchange makers whose accounts take real code can no longer sign orders. A maker has no direct way to place
    an order. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fillOrder needs a bare ecrecover to the maker (Exchange.sol:324-330, 655), no 1271 selector; cancel/take are direct (433, 322); proxy authorizes it at the block"
  claims: "4d80fcf8a67d5c087b6b46e9dd4b38318ae0a4bcec9b87edb7585f58179af150"
related: []
---

## What happens

This exchange fills an order only if its maker signed it with ECDSA; a maker cannot place one any other way. A maker whose account takes real code loses this, but can still take and cancel orders by direct call; an EIP-7702 delegation keeps working. The path is live at the block.

## Evidence

- [fillOrder](https://etherscan.io/address/0x12459c951127e0c374ff9105dda097662a027093#code) requires the order's ECDSA signature to recover to its maker (lines 324-330, 655), with no ERC-1271 check.
- [cancelOrder](https://etherscan.io/address/0x12459c951127e0c374ff9105dda097662a027093#code) needs only the maker's call (line 433); fillOrder asks no signature of the taker, its sender (line 322).
- At the block the [token transfer proxy](https://etherscan.io/address/0x8da0d80f5007ef1e431dd2127178d224e32c2ef4#readContract) still authorizes this exchange, so signed orders can fill.

## Reviewer notes

### Mechanism

fillOrder (lines 297-405) builds the order from its arguments, requires the taker to be unset or the sender (line 322), and requires isValidSignature(order.maker, orderHash, v, r, s) (lines 324-330), a bare ecrecover over the eth_sign prefix compared with the maker named in the order (lines 645-661). It then pulls the maker's tokens to the sender and the sender's tokens to the maker through the token transfer proxy (lines 358-369, 726). fillOrKillOrder, batchFillOrders, batchFillOrKillOrders and fillOrdersUpTo all go through fillOrder. No function lets a maker post an order on chain, so a maker acts only by signing. cancelOrder (lines 412-461) needs only the maker's own call. The Exchange contract has no owner, no pause and no setter (line 218; its two addresses are set only in the constructor, lines 279-282). The guards on the path are per order (expiry, filled and cancelled amounts) and the token transfer proxy's authorization of this exchange, true at the block. The proxy's source in this file lets only its owner remove or add an authorized address (lines 115-141); that owner is a contract, 0x01d9...8f28.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signed-shortcut-lost (the row's old issue): no function lets a maker place an order by direct call; cancelling (line 433) and taking (line 322) are other acts, so the loss is entry by its own signature only.
- Ruled out: an ERC-1271 path for a maker with code: isValidSignature (lines 645-661) is a bare ecrecover; the code holds neither 1626ba7e nor 20c13b0b.
- Ruled out: signature-rechecked: a fill is checked and settled in the same call, so no taker has acted on a signed order before it is checked.
- Ruled out: breaks-by-itself: ecrecover gets all gas (line 655); no fixed gas on the path; the dossier lists no replay.
- Ruled out: closed path: the token transfer proxy still authorizes this exchange at the block.
- Ruled out: funds at stake: makers' and takers' tokens stay in their own wallets until a fill (lines 358-369); the exchange keeps no balances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
