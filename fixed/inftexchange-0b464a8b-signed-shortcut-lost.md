---
id: inftexchange-0b464a8b-signed-shortcut-lost
format: 2
title: iNFT Exchange makers with real code lose signed orders; approval stays
status: candidate
severity: INFORMATIONAL
justification: Only a maker moving to real code loses signed orders; on-chain approval and matching it itself still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b464a8bb39ca34e96cfd3f02ff61010d3a6643f'
  name: iNFTExchange
  code: verified
  code_url: https://etherscan.io/address/0x0b464a8bb39ca34e96cfd3f02ff61010d3a6643f#code
  copies: 1
  admin: '0xd9553762d6a9f3741169ed22123a8d81be656712'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers whose accounts will take real code to approve orders with approveOrder_ or match them themselves.
evidence_level: source
checks:
- id: name
  source: '0x0b464a8bb39ca34e96cfd3f02ff61010d3a6643f'
  file: iNFTExchange.sol
  line: 1389
  has: string public constant name = "Project iNFT Exchange";
  says: the contract names itself Project iNFT Exchange
  for:
  - what
- id: ecdsa
  source: '0x0b464a8bb39ca34e96cfd3f02ff61010d3a6643f'
  file: iNFTExchange.sol
  line: 679
  has: if (ecrecover(hash, sig.v, sig.r, sig.s) == order.maker) {
  says: an order counts if its ECDSA signer is the maker
  for:
  - evidence-1
  - justification
  - what
- id: approved
  source: '0x0b464a8bb39ca34e96cfd3f02ff61010d3a6643f'
  file: iNFTExchange.sol
  line: 674
  has: if (approvedOrders[hash]) {
  says: an order approved on chain counts without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-sender
  source: '0x0b464a8bb39ca34e96cfd3f02ff61010d3a6643f'
  file: iNFTExchange.sol
  line: 697
  has: require(msg.sender == order.maker);
  says: approveOrder is called by the maker itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-set
  source: '0x0b464a8bb39ca34e96cfd3f02ff61010d3a6643f'
  file: iNFTExchange.sol
  line: 708
  has: approvedOrders[hash] = true;
  says: approveOrder marks the order approved
  for:
  - action
  - evidence-2
  - what
- id: match-buy
  source: '0x0b464a8bb39ca34e96cfd3f02ff61010d3a6643f'
  file: iNFTExchange.sol
  line: 976
  has: if (buy.maker == msg.sender) {
  says: a buyer calling atomicMatch itself needs no signature for its order
  for:
  - action
  - justification
  - what
- id: match-sell
  source: '0x0b464a8bb39ca34e96cfd3f02ff61010d3a6643f'
  file: iNFTExchange.sol
  line: 984
  has: if (sell.maker == msg.sender) {
  says: a seller calling atomicMatch itself needs no signature for its order
  for:
  - action
  - justification
  - what
- id: ttp-guard
  source: '0x0b464a8bb39ca34e96cfd3f02ff61010d3a6643f'
  file: iNFTExchange.sol
  line: 1583
  has: require(registry.contracts(msg.sender));
  says: the token transfer proxy moves tokens only for contracts the registry authorises
  for:
  - what
- id: registry
  call: '0x0b464a8bb39ca34e96cfd3f02ff61010d3a6643f'
  fn: registry()(address)
  args: []
  is: '0xce328d8ec5f8b624ef13ade11b85938e28cd3234'
  says: the exchange uses registry 0xce32…3234
  for:
  - what
- id: authorised
  call: '0xce328d8ec5f8b624ef13ade11b85938e28cd3234'
  fn: contracts(address)(bool)
  args:
  - '0x0b464a8bb39ca34e96cfd3f02ff61010d3a6643f'
  is: true
  says: the registry authorises this exchange at the block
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
- who: r-0b464a8b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: iNFTExchange: validateOrder accepts an order approved on chain or ECDSA-signed by the maker, with
    no ERC-1271 path; approveOrder_ and self-matching need no signature: PQ-19, INFORMATIONAL. The registry still
    authorises the exchange at the block; whether anyone trades here is open. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateOrder accepts approvedOrders or ecrecover==maker (lines 674, 679); approveOrder and atomicMatch let the maker act directly (697, 976, 984); registry authorises it"
  claims: "2627d061ab7b5f37f34d50a331368742054e77b36108ae9270f1cd401fe17407"
related: []
---

## What happens

The iNFT Exchange, a Wyvern-style NFT exchange, fills an order its maker signed with ECDSA or approved on chain. A maker whose account takes real code loses signed orders and keeps approval and direct matching; an EIP-7702 delegation keeps working. Its registry still authorises it.

## Evidence

- [validateOrder](https://etherscan.io/address/0x0b464a8bb39ca34e96cfd3f02ff61010d3a6643f#code) accepts an order approved on chain or one whose ECDSA signer is the maker.
- [approveOrder](https://etherscan.io/address/0x0b464a8bb39ca34e96cfd3f02ff61010d3a6643f#code) lets the maker approve an order by its own call, with no signature.

## Reviewer notes

### Mechanism

atomicMatch_ (lines 1360-1384) calls atomicMatch (lines 968 on). For each side, if the caller is the maker only the parameters are checked (lines 976, 984); otherwise requireValidOrder calls validateOrder (lines 655-685), which returns true if approvedOrders[hash] is set (line 674) or if ecrecover(hash, v, r, s) equals order.maker (line 679). approveOrder_ (lines 1221-1236) calls approveOrder, which requires msg.sender == order.maker (line 697) and sets approvedOrders[hash] (line 708). Under EIP-8151 a maker whose account has real code no longer recovers, so its signed orders stop filling; on-chain approval and calling atomicMatch_ itself still work. Assets move through the registry's user proxies and the TokenTransferProxy, which require registry.contracts(exchange) (lines 1583, 1691); at the block the registry 0xce32…3234 returns true for this exchange. No ERC-1271 path exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: validateOrder has none (lines 655-685), so makers with real code use approval or a direct match.
- Ruled out: a signature that another party acted on and that is checked later: the signed order is checked in the same atomicMatch call that fills it, so this is not a rated finding.
- Ruled out: a maker that cannot cancel a signed order after migrating: cancelOrder needs the order to validate (line 730), but such an order cannot be filled by anyone else either; the maker can approve it on chain and then cancel it.
- Ruled out: a dormant path: registry.contracts(this exchange) is true at the block, so the transfer proxy accepts its calls.

### Questions

- Whether anyone still trades on this exchange: the row's lead says 0 transactions in 90 days, which no check here reads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
