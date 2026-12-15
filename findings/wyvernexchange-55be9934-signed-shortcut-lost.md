---
id: wyvernexchange-55be9934-signed-shortcut-lost
format: 2
title: Makers whose accounts take real code lose signed orders on this exchange
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves its account to real code; the maker can still approve the same order
  on chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55be9934df21997930a7885d3109ff133c2f9176'
  name: WyvernExchange
  code: verified
  code_url: https://etherscan.io/address/0x55be9934df21997930a7885d3109ff133c2f9176#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0084a81668b9a978416abeb88bc1572816cc7cac'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to approve orders on chain with approveOrder_ instead of signing once their accounts take real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x55be9934df21997930a7885d3109ff133c2f9176'
  file: WyvernExchange.sol
  line: 678
  has: if (ecrecover(hash, sig.v, sig.r, sig.s) == order.maker) {
  says: an order counts if its ECDSA signature recovers the maker named in it
  for:
  - evidence-1
  - justification
  - what
- id: approved
  source: '0x55be9934df21997930a7885d3109ff133c2f9176'
  file: WyvernExchange.sol
  line: 673
  has: if (approvedOrders[hash]) {
  says: an order approved on chain counts before any recovery
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-public
  source: '0x55be9934df21997930a7885d3109ff133c2f9176'
  file: WyvernExchange.sol
  lines:
  - 1220
  - 1235
  has: return approveOrder(order, orderbookInclusionDesired);
  says: approveOrder_ is a public entry to approveOrder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sender
  source: '0x55be9934df21997930a7885d3109ff133c2f9176'
  file: WyvernExchange.sol
  lines:
  - 696
  - 707
  has: approvedOrders[hash] = true;
  says: approveOrder requires the maker as sender and marks the order approved, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: self-maker
  source: '0x55be9934df21997930a7885d3109ff133c2f9176'
  file: WyvernExchange.sol
  line: 975
  has: if (buy.maker == msg.sender) {
  says: a maker that sends the match is not asked for a signature
  for:
  - what
- id: version
  source: '0x55be9934df21997930a7885d3109ff133c2f9176'
  file: WyvernExchange.sol
  line: 1388
  has: string public constant name = "Project Wyvern Exchange";
  says: the contract names itself a Wyvern exchange in code
  for:
  - what
- id: proxy-call
  source: '0x55be9934df21997930a7885d3109ff133c2f9176'
  file: WyvernExchange.sol
  line: 1037
  has: require(proxy.proxy(sell.target, sell.howToCall, sell.calldata));
  says: every fill calls the sell maker's proxy and requires it to succeed
  for:
  - evidence-3
  - what
- id: proxy-impl
  source: '0x55be9934df21997930a7885d3109ff133c2f9176'
  file: WyvernExchange.sol
  line: 1016
  has: require(delegateProxy.implementation() == registry.delegateProxyImplementation());
  says: the maker's proxy must run the registry's own proxy implementation
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0x55be9934df21997930a7885d3109ff133c2f9176'
  has: 1626ba7e
  absent: true
  says: the code never asks a maker through ERC-1271
  for:
  - evidence-1
  - what
- id: no-pause
  selector: '0x55be9934df21997930a7885d3109ff133c2f9176'
  fn: pause()
  absent: true
  says: the exchange has no pause function
  for:
  - notes
- id: code
  code: '0x55be9934df21997930a7885d3109ff133c2f9176'
  is: contract
  says: the exchange code is in place at the block
  for:
  - notes
- id: registry-addr
  call: '0x55be9934df21997930a7885d3109ff133c2f9176'
  fn: registry()(address)
  args: []
  is: '0x7fac518583390d8546c69bad5f73a44904be75a1'
  says: the exchange's proxy registry
  for:
  - evidence-3
  - what
- id: reg-auth
  call: '0x7fac518583390d8546c69bad5f73a44904be75a1'
  fn: contracts(address)(bool)
  args:
  - '0x55be9934df21997930a7885d3109ff133c2f9176'
  is: true
  says: the registry authorizes this exchange at the block
  for:
  - evidence-3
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
- who: r-55be9934, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this Wyvern exchange fills an order its
    maker signed with ECDSA, approved on chain or sends itself; approveOrder_ keeps the direct way. Live: its proxy
    registry still authorizes it at the block. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateOrder accepts approvedOrders (673) or ecrecover==maker (678), no 1271; approveOrder_ (1220-1235, 696-707) is the direct path; registry contracts(exchange) is true at the block"
  claims: "c3f5827d17453261647021998b85524e7f019b305af71946af1a51d213566121"
related: []
---

## What happens

This Wyvern exchange fills an order its maker signed with ECDSA, approved on chain, or sends itself. A maker whose account takes real code loses only the signed path; an EIP-7702 delegation keeps signing. Its proxy registry still authorizes it at the block.

## Evidence

- [validateOrder](https://etherscan.io/address/0x55be9934df21997930a7885d3109ff133c2f9176#code) accepts an order approved on chain or one whose ECDSA signature recovers its maker; no ERC-1271 path.
- [approveOrder_](https://etherscan.io/address/0x55be9934df21997930a7885d3109ff133c2f9176#code) lets the maker approve the same order by a direct call, with no signature.
- Its [proxy registry](https://etherscan.io/address/0x7fac518583390d8546c69bad5f73a44904be75a1#code) lists this exchange as authorized at the block; each fill calls the maker's proxy from that registry.

## Reviewer notes

### Mechanism

atomicMatch_ (lines 1359-1382) calls atomicMatch (967-1053). For each side whose maker is not the sender, requireValidOrder (611-619) runs validateOrder (654-683): parameters (630-643), not cancelled or filled (667), then true if approvedOrders[hash] (673) or if ecrecover of the prefixed order hash equals order.maker (678). approveOrder_ (1220-1235) lets the maker set approvedOrders by a direct call (696, 707), and a maker that sends the match is not checked (975-976, 983-984). Every fill then calls the sell maker's proxy (1037), which must run the registry's proxy implementation (1016); at the block the registry lists this exchange in contracts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: validateOrder has none (lines 654-683), and the code holds no 0x1626ba7e.
- Ruled out: PQ-16 or PQ-17: the recovered address is the maker named in the order, and approveOrder_ does the same act by a direct call.
- Ruled out: a pause or global window: the code has no pause() and no contract-wide flag on the path; listing and expiry times are per order (1449).
- Ruled out: an implementation not in use: the constructor (1399-1405) sets registry, transfer proxy and owner at this address; there is no initializer.
- Ruled out: a lost cancel: a migrated maker cannot cancel an order it only signed (729, 732), but nobody can fill that order either.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
