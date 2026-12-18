---
id: secondliveexchange-33be2fb2-signed-shortcut-lost
format: 2
title: Order signatures stop for makers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: validateOrder accepts an order approved on chain (719) or signed by its maker (724); a maker can
  approve instead.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33be2fb2f6d0476105ec155d0a2319e8074b54e9'
  name: SecondLiveExchange
  code: verified
  code_url: https://etherscan.io/address/0x33be2fb2f6d0476105ec155d0a2319e8074b54e9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2e637162072877a28d33a4f155b8a5e5e1ac0293'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve orders on chain with approveOrder_ before the maker account takes code.
evidence_level: source
checks:
- id: name
  source: '0x33be2fb2f6d0476105ec155d0a2319e8074b54e9'
  file: SecondLiveExchange.sol
  line: 1432
  has: contract SecondLiveExchange is Exchange {
  says: the contract is declared SecondLiveExchange
  for:
  - name
- id: sig-hdr
  source: '0x33be2fb2f6d0476105ec155d0a2319e8074b54e9'
  file: SecondLiveExchange.sol
  line: 700
  has: function validateOrder(bytes32 hash, Order memory order, Sig memory sig)
  says: header of validateOrder
  for:
  - justification
  - what
- id: sig-body
  source: '0x33be2fb2f6d0476105ec155d0a2319e8074b54e9'
  file: SecondLiveExchange.sol
  lines:
  - 700
  - 729
  has: ecrecover(hash, sig.v, sig.r, sig.s)
  says: the whole validateOrder body recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sig-cmp
  source: '0x33be2fb2f6d0476105ec155d0a2319e8074b54e9'
  file: SecondLiveExchange.sol
  line: 724
  has: if (ecrecover(hash, sig.v, sig.r, sig.s) == order.maker) {
  says: the recovered address is compared with order.maker
  for:
  - evidence-1
  - justification
  - what
- id: approve-hdr
  source: '0x33be2fb2f6d0476105ec155d0a2319e8074b54e9'
  file: SecondLiveExchange.sol
  line: 1266
  has: function approveOrder_ (
  says: header of approveOrder_
  for:
  - action
  - justification
  - what
- id: approve-act
  source: '0x33be2fb2f6d0476105ec155d0a2319e8074b54e9'
  file: SecondLiveExchange.sol
  line: 742
  has: require(msg.sender == order.maker
  says: approveOrder requires the caller to be the order's maker
  for:
  - action
  - evidence-2
  - justification
  - what
- id: match-hdr
  source: '0x33be2fb2f6d0476105ec155d0a2319e8074b54e9'
  file: SecondLiveExchange.sol
  line: 1013
  has: function atomicMatch(
  says: header of atomicMatch
  for:
  - notes
- id: match-skip
  source: '0x33be2fb2f6d0476105ec155d0a2319e8074b54e9'
  file: SecondLiveExchange.sol
  lines:
  - 1021
  - 1025
  has: if (buy.maker == msg.sender) {
  says: for a buy maker who is the caller atomicMatch runs validateOrderParameters; requireValidOrder is in the
    else branch
  for:
  - notes
- id: no1271
  bytecode: '0x33be2fb2f6d0476105ec155d0a2319e8074b54e9'
  has: 1626ba7e
  absent: true
  says: selector 1626ba7e is absent from the runtime code
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x33be2fb2f6d0476105ec155d0a2319e8074b54e9'
  is: '0'
  says: the ETH balance reads 0
  for:
  - notes
- id: approve-call
  source: '0x33be2fb2f6d0476105ec155d0a2319e8074b54e9'
  file: SecondLiveExchange.sol
  line: 1280
  has: return approveOrder(order, orderbookInclusionDesired);
  says: approveOrder_ calls approveOrder
  for:
  - action
  - justification
  - what
- id: matchu-hdr
  source: '0x33be2fb2f6d0476105ec155d0a2319e8074b54e9'
  file: SecondLiveExchange.sol
  line: 1405
  has: function atomicMatch_(
  says: header of atomicMatch_
  for:
  - notes
- id: match-call
  source: '0x33be2fb2f6d0476105ec155d0a2319e8074b54e9'
  file: SecondLiveExchange.sol
  line: 1421
  has: return atomicMatch(
  says: atomicMatch_ calls atomicMatch
  for:
  - notes
- id: approved-line
  source: '0x33be2fb2f6d0476105ec155d0a2319e8074b54e9'
  file: SecondLiveExchange.sol
  line: 719
  has: if (approvedOrders[hash]) {
  says: validateOrder returns true for an order marked in approvedOrders
  for:
  - justification
  - what
- id: approve-int-hdr
  source: '0x33be2fb2f6d0476105ec155d0a2319e8074b54e9'
  file: SecondLiveExchange.sol
  line: 736
  has: function approveOrder(Order memory order, bool orderbookInclusionDesired)
  says: header of approveOrder
  for:
  - action
  - justification
  - what
- id: approve-set
  source: '0x33be2fb2f6d0476105ec155d0a2319e8074b54e9'
  file: SecondLiveExchange.sol
  line: 753
  has: approvedOrders[hash] = true;
  says: approveOrder marks the order hash approved
  for:
  - action
  - justification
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
- who: r-0x33be2fb2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: validateOrder accepts an order approved on chain (719) or signed by its
    maker (724); a maker can approve instead. (candidate); the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateOrder (700-729) recovers with ecrecover and compares it with order.maker (724); approveOrder_ (1266, 1280) reaches approveOrder, which requires msg.sender == order.maker (742); selector 1626ba7e absent."
  claims: "62b018d2c272f5cd8b162fdb4a277eee18b0edf7d847eeef780b687475c03628"
related: []
---

## What happens

validateOrder accepts an order approved on chain (line 719) or one whose ecrecover result is its maker (724). Selector 1626ba7e is absent from the code. A maker's call to approveOrder_ (1280) reaches approveOrder, which requires msg.sender equal to the maker (742).

## Evidence

- [validateOrder](https://etherscan.io/address/0x33be2fb2f6d0476105ec155d0a2319e8074b54e9#code) compares the ecrecover result with order.maker.
- [approveOrder](https://etherscan.io/address/0x33be2fb2f6d0476105ec155d0a2319e8074b54e9#code) requires msg.sender to be the order's maker.

## Reviewer notes

### Mechanism

sig-hdr, sig-body and sig-cmp show the signed path: ecrecover of the order hash is compared with order.maker. approve-hdr and approve-act show approveOrder_ calling approveOrder (approve-call), whose header approve-int-hdr shows (line 736); it requires msg.sender to be the maker (approve-act) and marks the order hash approved (approve-set, line 753). match-hdr and match-skip show atomicMatch_ (matchu-hdr) calling atomicMatch (match-call), which takes a maker who is msg.sender without requireValidOrder. no1271 shows the selector absent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no1271 reads selector 1626ba7e absent from the runtime code.

### Questions

- The registry, token transfer proxy and fee settings that atomicMatch also uses were not read; whether a match can complete is not stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
