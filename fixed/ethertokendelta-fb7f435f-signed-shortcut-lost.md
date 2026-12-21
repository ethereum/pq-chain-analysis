---
id: ethertokendelta-fb7f435f-signed-shortcut-lost
format: 2
title: Ethertokendelta makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: A maker loses only off-chain signed orders, and only by moving its account to real code; the on-chain
  order still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb7f435fb300a3d66bb75ffb22b27c46407d9b12'
  name: Ethertokendelta
  code: verified
  code_url: https://etherscan.io/address/0xfb7f435fb300a3d66bb75ffb22b27c46407d9b12#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2892774c7d9ec77c881cd8829e4ed5c6a49c7e41'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers that signed orders stop once their account takes real code; placing the order on chain keeps
  it fillable.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xfb7f435fb300a3d66bb75ffb22b27c46407d9b12'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xfb7f435fb300a3d66bb75ffb22b27c46407d9b12'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - notes
- id: contract
  source: '0xfb7f435fb300a3d66bb75ffb22b27c46407d9b12'
  file: Ethertokendelta.sol
  line: 151
  has: contract Ethertokendelta is SafeMath {
  says: the contract is Ethertokendelta
  for:
  - what
- id: order-body
  source: '0xfb7f435fb300a3d66bb75ffb22b27c46407d9b12'
  file: Ethertokendelta.sol
  line: 246
  has: function order(address tokenGet, uint amountGet, address tokenGive, uint amountGive, uint expires, uint nonce)
    {
  says: order is a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: order-records
  source: '0xfb7f435fb300a3d66bb75ffb22b27c46407d9b12'
  file: Ethertokendelta.sol
  line: 248
  has: orders[msg.sender][hash] = true;
  says: order records the caller's order
  for:
  - action
  - evidence-2
  - justification
  - what
- id: trade-body
  source: '0xfb7f435fb300a3d66bb75ffb22b27c46407d9b12'
  file: Ethertokendelta.sol
  line: 252
  has: function trade(
  says: trade fills an order
  for:
  - evidence-1
  - what
- id: trade-check
  source: '0xfb7f435fb300a3d66bb75ffb22b27c46407d9b12'
  file: Ethertokendelta.sol
  line: 256
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user) &&
  says: trade accepts an on-chain order or the maker's signature
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xfb7f435fb300a3d66bb75ffb22b27c46407d9b12'
  file: Ethertokendelta.sol
  line: 256
  has: ecrecover(
  says: trade recovers the maker
  for:
  - evidence-1
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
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
- who: r-fb7f435f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ethertokendelta, used at its own address: trade (Ethertokendelta.sol 252) accepts a maker''s
    order when orders[user][hash] is set or ecrecover of the signed order hash equals the maker (256). order (246)
    sets orders[msg.sender][hash] = true (248), so a maker can put the same order on chain with its own transaction,
    and cancelOrder (306) accepts an order the caller placed on chain (308). A maker whose account takes real code
    loses only off-chain signed orders. No ERC-1271 selector in the runtime code; not a proxy; 0 ETH at block 26438999.
    INFORMATIONAL PQ-19 notice, not LOW. Draft written by the reader from the verified source; the refuter agreed
    with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade (Ethertokendelta.sol 252) accepts a maker order if orders[user][hash] is set or ecrecover equals the maker (256); order (246) records the caller's order (248), so a maker with real code loses only off-chain signed orders"
  claims: "95bb4369e0e848ffe4e66b765e4b83e8b4011c5eeb2c3a71baab29a06e3651e1"
related: []
---

## What happens

This Ethertokendelta exchange fills a maker's off-chain order in trade when the maker's signature recovers to the maker, or the order is on chain. A maker whose account takes real code loses signed orders, but can still place the same order with order; an EIP-7702 delegation keeps signed orders.

## Evidence

- [trade](https://etherscan.io/address/0xfb7f435fb300a3d66bb75ffb22b27c46407d9b12#code) accepts the order if orders[user][hash] is set or ecrecover of the signed hash equals the maker.
- [order](https://etherscan.io/address/0xfb7f435fb300a3d66bb75ffb22b27c46407d9b12#code) records orders[msg.sender][hash] as true, so the maker's own transaction makes the order fillable without a signature.

## Reviewer notes

### Mechanism

trade (Ethertokendelta.sol, line 252) accepts a maker's order when orders[user][hash] is set or ecrecover of the signed order hash equals user (256). order (246) sets orders[msg.sender][hash] = true (248), so a maker can put the order on chain with its own transaction. cancelOrder (306) accepts an order the caller placed on chain, or a signature that recovers to msg.sender (308). Neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so its signed orders are not filled; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: neither selector is in the code.
- Ruled out: makers must sign: order places the same order on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
