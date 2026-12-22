---
id: zeedexexchange-1412bee3-entry-by-own-signature-only
format: 2
title: Zeedex traders can vouch as their own relayer after taking real code
status: confirmed
severity: INFORMATIONAL
justification: The trader signs the relayer address, so it can call matchOrders itself and vouch; the amended text
  covers it.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  name: ZeedexExchange
  code: verified
  code_url: https://etherscan.io/address/0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7a71e63c0cc5a4f5631215845028ca19ae927a38'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell traders whose accounts take real code to sign orders naming their own account as relayer and call matchOrders
  themselves.
evidence_level: source
checks:
- id: matchfn
  source: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  file: ZeedexExchange.sol
  line: 774
  has: function matchOrders(
  says: matchOrders is the entry point that matches signed orders
  for:
  - evidence-1
  - what
- id: gate
  source: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  file: ZeedexExchange.sol
  line: 780
  has: require(canMatchOrdersFrom(orderAddressSet.relayer), INVALID_SENDER);
  says: only the relayer or its delegate may call matchOrders
  for:
  - evidence-1
  - what
- id: delegate
  source: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  file: ZeedexExchange.sol
  line: 424
  has: return msg.sender == relayer || relayerDelegates[relayer][msg.sender] == true;
  says: the caller must be the relayer or its approved delegate
  for:
  - notes
- id: rec
  source: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  file: ZeedexExchange.sol
  line: 156
  has: recovered = ecrecover(hash, v, signature.r, signature.s);
  says: EIP712 signature recovery uses ecrecover
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  file: ZeedexExchange.sol
  line: 161
  has: return signerAddress == recovered;
  says: the recovered address must equal the named signer
  for:
  - evidence-1
  - what
- id: validate
  source: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  file: ZeedexExchange.sol
  line: 868
  has: isValidSignature(orderInfo.orderHash, orderParam.trader, orderParam.signature),
  says: the order signature must recover to orderParam.trader
  for:
  - what
- id: cancel
  source: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  file: ZeedexExchange.sol
  line: 828
  has: require(order.trader == msg.sender, INVALID_TRADER);
  says: cancelOrder is the trader's own call and only cancels
  for:
  - notes
- id: status
  source: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  file: ZeedexExchange.sol
  line: 866
  has: require(status == uint8(OrderStatus.FILLABLE), ORDER_IS_NOT_FILLABLE);
  says: an order is accepted only while it is fillable
  for:
  - notes
- id: relayer-field
  source: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  file: ZeedexExchange.sol
  line: 894
  has: order.relayer = orderAddressSet.relayer;
  says: the relayer comes from the order address set into the hashed order
  for:
  - action
  - evidence-2
  - justification
  - what
- id: hash-order
  source: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  file: ZeedexExchange.sol
  line: 326
  has: result := keccak256(start, 288)
  says: hashOrder hashes the order type and the eight-word order struct, relayer included
  for:
  - evidence-2
  - what
- id: relayer-cmp
  source: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  file: ZeedexExchange.sol
  line: 424
  has: return msg.sender == relayer || relayerDelegates[relayer][msg.sender] == true;
  says: the relayer itself can call matchOrders
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1412bee3, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: no-vouch is wrong; the relayer is the order''s signed relayer field (ZeedexExchange.sol
    894, 852, 326) and canMatchOrdersFrom admits msg.sender == relayer (424), so the trader''s own account can call
    matchOrders with its code running first and vouch; the loser is the one whose account vouches, so the amended
    text covers the card and it belongs in fixed/ with no unfixed.; what-3: ''cannot vouch'' is false for the same
    reason; the trader''s account can vouch in the matchOrders transaction (as  (the card was edited after this
    answer)'
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ZeedexExchange: matchOrders requires canMatchOrdersFrom(orderAddressSet.relayer) and validates each
    order with isValidSignature, which recovers with ecrecover and compares with orderParam.trader. The relayer
    is part of the signed EIP-712 order (getOrderFromOrderParam sets order.relayer, hashOrder hashes the eight-word
    Order struct), so a trader can name its own account as relayer and call matchOrders itself; its account code
    runs first and can vouch under the amended text. PQ-21 INFORMATIONAL migration notice, covered: no unfixed,
    for fixed/ by the sweep. Reader correction after refuter r-1412bee3 disagreed: removed unfixed no-vouch and
    rewrote title, What happens, justification, action, evidence and mechanism to show the self-relayer path; added
    relayer-field, hash-order and relayer-cmp checks. Draft written by the reader session.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: matchOrders requires the caller to be the signed relayer; relayer is in the order hash, so a trader can name itself and vouch after taking real code."
  claims: "ea1520dbd78771f477fde5c32af1ec3ac7fcb7a0c809059e43e526cd942e6c52"
related: []
---

## What happens

Traders sign off-chain orders that a relayer matches through matchOrders. The relayer is part of the signed order, so a trader can name its own account as relayer and call matchOrders itself. An account with real code then runs its code first and can vouch, so the amended text covers the card.

## Evidence

- [matchOrders](https://etherscan.io/address/0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233#code) recovers each order's trader with ecrecover and requires the caller to be the signed relayer.
- [getOrderFromOrderParam](https://etherscan.io/address/0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233#code) sets order.relayer from the order address set, and hashOrder hashes the relayer inside the order hash.
- [canMatchOrdersFrom](https://etherscan.io/address/0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233#code) returns true when msg.sender is the relayer, so the trader can send matchOrders itself.

## Reviewer notes

### Mechanism

matchOrders requires canMatchOrdersFrom(orderAddressSet.relayer), which holds for the relayer itself or its approved delegate. getOrderInfo builds the Order from OrderParam and OrderAddressSet (order.relayer = orderAddressSet.relayer), hashes the EIP-712 order over the 8-word Order struct including relayer, and requires isValidSignature(orderHash, orderParam.trader, signature), which recovers with ecrecover and returns signerAddress == recovered. Because the relayer is signed, a trader can name its own account as relayer and call matchOrders itself; its account's code runs first, so under the amended text it can vouch and the recovery passes. A trader that names another relayer cannot vouch in that relayer's transaction, but the act stays open by naming itself. cancelOrder requires msg.sender to be the trader and only cancels.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: isValidSignature calls ecrecover directly; the trader can vouch instead by naming itself as relayer.
- Ruled out: A direct call without a signature: none; orders are signed off-chain.
- Ruled out: The trader cannot vouch in a third party's matchOrders call, but nothing forces a third-party relayer: the relayer address is in the order the trader signs.
- Ruled out: State at the block: getOrderInfo rejects filled, expired and cancelled orders; a fresh order with a future expiry is fillable.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
