---
id: zeedexexchange-1412bee3-entry-by-own-signature-only
format: 2
title: Zeedex traders can't trade through a relayer once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for traders with real code; the relayer sends each match and earns its fees, so calls their wallets first.'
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
action: Tell traders to trade from an account without real code; one with an EIP-7702 delegation can still sign orders here.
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
- id: taker-set
  source: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  file: ZeedexExchange.sol
  line: 785
  has: OrderInfo memory takerOrderInfo = getOrderInfo(takerOrderParam, orderAddressSet);
  says: the taker's order is checked with the match's one address set
  for:
  - evidence-2
  - what
  - justification
- id: maker-set
  source: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  file: ZeedexExchange.sol
  line: 795
  has: OrderInfo memory makerOrderInfo = getOrderInfo(makerOrderParams[i], orderAddressSet);
  says: every maker's order is checked with that same address set
  for:
  - evidence-2
  - what
  - justification
- id: relayer-field
  source: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  file: ZeedexExchange.sol
  line: 894
  has: order.relayer = orderAddressSet.relayer;
  says: the relayer in each hashed order is the address set's relayer
  for:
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
- id: run-relayer
  call: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  data: '0x884dad2e0000000000000000000000002315df904996f61dbb7d2d2f7da447ddcd9aff5a0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000006c6b935b8bbd400000000000000000000000000000000000000000000000000000000000000000000002010000ee6b28000000000000000000000000000001000000000000000000001c01000000000000000000000000000000000000000000000000000000000000bd7694d7fa9e27ac76329133dd3c5be569a9b9ba7ef4152e59ffed3dd1b1ce6b35d1d8ab4ec62057a477d540ae2d0656224c1b7b37b8437da6888d39b00dfbf900000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000bf4f53fbd5874048f9df9e7ded5fb30a3796167c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006d613ec17a97a89928f73a41e90a8d43c0ecf8500000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000006c6b935b8bbd400000000000000000000000000000000000000000000000000000000000000000000002000000ee6b28000000000000000000000000000002000000000000000000001b010000000000000000000000000000000000000000000000000000000000009c3933bdc75eb3d84caa46d965f5b5c135c888c9abb79d88fd72763ff55dde545863540d543f7f1304803b96059a9ae7588d5e0c7d194e6f75a6f357bd38e38300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0xbf4f53fbd5874048f9df9e7ded5fb30a3796167c'
  override:
    '0xa6780e55fb644e0d0225eef7dce4f5f9cc126f17':
      code: '0x00'
  is: '0x'
  says: 'the relayer sends a match of two test orders that both name it: it passes (the token proxy is replaced by code that accepts every transfer)'
  for:
  - evidence-3
  - what
- id: run-trader
  call: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  data: '0x884dad2e0000000000000000000000002315df904996f61dbb7d2d2f7da447ddcd9aff5a0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000006c6b935b8bbd400000000000000000000000000000000000000000000000000000000000000000000002010000ee6b28000000000000000000000000000001000000000000000000001c01000000000000000000000000000000000000000000000000000000000000bd7694d7fa9e27ac76329133dd3c5be569a9b9ba7ef4152e59ffed3dd1b1ce6b35d1d8ab4ec62057a477d540ae2d0656224c1b7b37b8437da6888d39b00dfbf900000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000bf4f53fbd5874048f9df9e7ded5fb30a3796167c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006d613ec17a97a89928f73a41e90a8d43c0ecf8500000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000006c6b935b8bbd400000000000000000000000000000000000000000000000000000000000000000000002000000ee6b28000000000000000000000000000002000000000000000000001b010000000000000000000000000000000000000000000000000000000000009c3933bdc75eb3d84caa46d965f5b5c135c888c9abb79d88fd72763ff55dde545863540d543f7f1304803b96059a9ae7588d5e0c7d194e6f75a6f357bd38e38300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x2315df904996f61dbb7d2d2f7da447ddcd9aff5a'
  override:
    '0xa6780e55fb644e0d0225eef7dce4f5f9cc126f17':
      code: '0x00'
  reverts_with: INVALID_SENDER
  says: 'a trader sends the same match: refused, because it is not the relayer'
  for:
  - evidence-3
  - justification
  - what
- id: run-self-one
  call: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  data: '0x884dad2e0000000000000000000000002315df904996f61dbb7d2d2f7da447ddcd9aff5a0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000006c6b935b8bbd400000000000000000000000000000000000000000000000000000000000000000000002010000ee6b28000000000000000000000000000001000000000000000000001b010000000000000000000000000000000000000000000000000000000000004a438d6853681100e27c7db1edc5cd3af148cf8aea5798cd08fc44419b32c3ca76d7b173558f5e5d1de4ed22c4b5c6790a15e1c1a1a1847eae28c41e6f39482a00000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000002315df904996f61dbb7d2d2f7da447ddcd9aff5a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006d613ec17a97a89928f73a41e90a8d43c0ecf8500000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000006c6b935b8bbd400000000000000000000000000000000000000000000000000000000000000000000002000000ee6b28000000000000000000000000000002000000000000000000001b010000000000000000000000000000000000000000000000000000000000009c3933bdc75eb3d84caa46d965f5b5c135c888c9abb79d88fd72763ff55dde545863540d543f7f1304803b96059a9ae7588d5e0c7d194e6f75a6f357bd38e38300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x2315df904996f61dbb7d2d2f7da447ddcd9aff5a'
  override:
    '0xa6780e55fb644e0d0225eef7dce4f5f9cc126f17':
      code: '0x00'
  reverts_with: INVALID_ORDER_SIGNATURE
  says: 'a trader sends as its own relayer, but the other order names the usual one: refused, because that order no longer recovers to its trader'
  for:
  - evidence-3
  - justification
  - what
- id: run-self-both
  call: '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  data: '0x884dad2e0000000000000000000000002315df904996f61dbb7d2d2f7da447ddcd9aff5a0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000006c6b935b8bbd400000000000000000000000000000000000000000000000000000000000000000000002010000ee6b28000000000000000000000000000001000000000000000000001b010000000000000000000000000000000000000000000000000000000000004a438d6853681100e27c7db1edc5cd3af148cf8aea5798cd08fc44419b32c3ca76d7b173558f5e5d1de4ed22c4b5c6790a15e1c1a1a1847eae28c41e6f39482a00000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000002315df904996f61dbb7d2d2f7da447ddcd9aff5a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006d613ec17a97a89928f73a41e90a8d43c0ecf8500000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000006c6b935b8bbd400000000000000000000000000000000000000000000000000000000000000000000002000000ee6b28000000000000000000000000000002000000000000000000001b01000000000000000000000000000000000000000000000000000000000000ba14615925053279e046baf1fd3da412b471b9c17ca895337d1f2d171335ac0d3e7b618572fb4ba7b4cb75c02d8000887181912f70d69ed39886b815a9ce579d00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x2315df904996f61dbb7d2d2f7da447ddcd9aff5a'
  override:
    '0xa6780e55fb644e0d0225eef7dce4f5f9cc126f17':
      code: '0x00'
  is: '0x'
  says: 'it passes only when the other trader also signed the first trader as relayer'
  for:
  - justification
  - notes
  - what
- id: proxy-lists
  call: '0xa6780e55fb644e0d0225eef7dce4f5f9cc126f17'
  fn: whitelist(address)(bool)
  args:
  - '0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233'
  is: true
  says: the token proxy still accepts transfers from this exchange at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code that has not vouched, and still recovers one with an EIP-7702 delegation
  for:
  - action
  - what
- id: "fee-line"
  source: "0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233"
  file: "ZeedexExchange.sol"
  line: 1241
  has: "orderAddressSet.relayer,"
  says: "the taker pays the match's total fee to the relayer"
  for:
  - what
  - justification
- id: "fee-paid"
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000093ff4adcbee0ec342261d5ccdc0a0b8e7f110c36", "0x000000000000000000000000d6ccbf26b837a71da7bfc40dedfbc7945ff4a146"]
  from: 11796376
  to: 11796376
  count: 1
  says: "the last match paid its fee in USDT to the relayer that sent it"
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
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lines 780-795, 868 and 894 and the four test matches show relayer-sent orders need the trader's ecrecover, self-relay needs both orders to name it, and the proxy lists the exchange."
  claims: "194c04ee7946ae86c7c05d6daf0c14c4c8cbcd360ee8fc03818312f16ce32eee"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lines 780-795, 868 and 894 and the four test matches show relayer-sent orders need the trader's ecrecover, self-relay needs both orders to name it, and the proxy lists the exchange."
  claims: "f143ee5441cf749c31b859b43bc1f683ead77fde2f4855e3684031633b267637"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relayer sends each match and is paid its fees, so it loses by a failure and calls the trader's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. Only the orders' relayer or its delegate sends a match, and the taker pays it the fees (fee-line, fee-paid), so by the sender ruling the trader's wallet can vouch first."
  claims: "b7661a8a6e86fbca1b5cceda473d95293439aced2070b9acd2859101160d6cf0"
related: []
---

## What happens

Zeedex matches orders that traders sign, and only the relayer named in the orders, or its delegate, sends the match. The relayer is paid the trading fees, so it loses if a trader's signature fails and can call that trader's wallet first, which vouches.

## Evidence

- [matchOrders](https://etherscan.io/address/0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233#code) recovers each order's trader with ecrecover and takes calls only from the orders' relayer or its delegate.
- [One relayer address](https://etherscan.io/address/0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233#code) is hashed into the taker's order and every maker's order, so all of them must have signed the same relayer.
- In test calls at the block, a trader's own [match](https://etherscan.io/address/0x1412bee3eb1b39d9f2b4e67d801b09f19cd91233#code) is refused, even as its own relayer, when the other order names the usual one.

## Reviewer notes

### Mechanism

matchOrders requires canMatchOrdersFrom(orderAddressSet.relayer) (line 780): the caller is that relayer or a delegate it approved (424). It checks the taker's order (785) and every maker's order (795) with the same orderAddressSet; getOrderFromOrderParam copies its relayer into each order (894), hashOrder hashes it (326), and isValidSignature requires ecrecover to return the order's trader (156, 161, 868). A trader with real code recovers as nothing. The relayer is paid the match's fees (1238-1243), so it loses when that happens and can call the trader's wallet first, whose code vouches.

A trader could name itself as relayer, send the match and vouch, but only against an order whose trader also signed it as relayer; an order that names the usual relayer fails with INVALID_ORDER_SIGNATURE. cancelOrder is the trader's own call and only cancels.

### Checks

- Header facts: this address alone, at block 26,438,999.
- The four calls use orders signed by throwaway keys at the card's block. The token proxy is replaced by code that accepts every transfer, so they test the sender and signature checks, not the payment.
- Ruled out: an ERC-1271 path: isValidSignature calls ecrecover directly.
- Ruled out: a direct call that trades without a signature: none; orders are signed off-chain.
- Ruled out: a closed path: the token proxy 0xa6780e55 still lists this exchange, a fresh order with a future expiry is fillable, and getOrderInfo rejects only filled, expired and cancelled orders.
- Fees (XATU): the relayer 0xd6ccbf26 ended with more of the quote token in all 65 successful matchOrders calls.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: #4470: corrected after two readings on #4330 (casparschwa, parithosh). The card said a trader can always vouch as its own relayer; the other order has to name it too. Now `unfixed: no-vouch`.
- 2026-12-24: #5000: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/: the relayer sends each match and is paid its fees, so it loses by a failure and calls the trader's wallet first.
