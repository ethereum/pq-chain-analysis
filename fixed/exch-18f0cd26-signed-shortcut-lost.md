---
id: exch-18f0cd26-signed-shortcut-lost
format: 2
title: Exch makers whose accounts take real code lose off-chain signed orders
status: confirmed
severity: INFORMATIONAL
justification: Only signed orders stop for makers with real code; placing and cancelling orders on chain keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18f0cd26c06449d967ca6aef8b5f9d8ee9fd7992'
  name: Exch
  code: verified
  code_url: https://etherscan.io/address/0x18f0cd26c06449d967ca6aef8b5f9d8ee9fd7992#code
  copies: 1
  admin: '0x077dcec7c8cc7a723de9612c965a71c5eafdb8f3'
value:
  usd: 136
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Place and cancel orders on chain with order and cancelOrder before a maker's account moves to real code.
evidence_level: source
checks:
- id: trade
  source: '0x18f0cd26c06449d967ca6aef8b5f9d8ee9fd7992'
  file: Exch.sol
  line: 193
  has: (orders[user][hash] || ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user) &&
  says: trade accepts an order stored on chain or signed by the maker
  for:
  - evidence-1
  - justification
  - what
- id: order
  source: '0x18f0cd26c06449d967ca6aef8b5f9d8ee9fd7992'
  file: Exch.sol
  lines:
  - 181
  - 183
  has: orders[msg.sender][hash] = true;
  says: order stores the caller's order on chain without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0x18f0cd26c06449d967ca6aef8b5f9d8ee9fd7992'
  file: Exch.sol
  line: 247
  has: orders[msg.sender][hash] ||
  says: cancelOrder accepts the caller's own stored order
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-18f0cd26-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: trade (lines 187-200) hashes the order and accepts it when orders[user][hash] is set or ecrecover
    over the signed-message hash returns user. order (lines 181-185) sets orders[msg.sender][hash] with a direct
    call. cancelOrder (lines 245-249) accepts the caller''s stored order or its signature. availableVolume (line
    231) repeats the test in a view. Recovery gets all gas (Solidity ecrecover). INFORMATIONAL PQ-19 (was LOW),
    as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The source checks show trade and cancelOrder accept an on-chain stored order (order()) or an ECDSA signature by the maker, so a maker with real code loses only the signed path: a PQ-19 migration notice, INFORMATIONAL, liveness, with an action that matches the code."
  claims: "411b4c5c305975dbba13c1aaba204e125ce4d798479bb1ce0274c1d0ec301352"
related: []
---

## What happens

This exchange fills a maker's order when the maker placed it on chain or signed it with ECDSA. A maker whose account moves to real code can no longer sign orders off chain; placing them on chain still works, and an EIP-7702 delegation keeps signing.

## Evidence

- [trade](https://etherscan.io/address/0x18f0cd26c06449d967ca6aef8b5f9d8ee9fd7992#code) accepts an order stored by order() or an ECDSA signature recovering to the maker.

## Reviewer notes

### Mechanism

trade (lines 187-200) hashes the order and accepts it when orders[user][hash] is set or ecrecover over the signed-message hash returns user. order (lines 181-185) sets orders[msg.sender][hash] with a direct call. cancelOrder (lines 245-249) accepts the caller's stored order or its signature. availableVolume (line 231) repeats the test in a view. Recovery gets all gas (Solidity ecrecover).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: trade has none (lines 192-196), but the stored-order path needs no signature.
- Ruled out: a fixed gas amount: the recovery is the Solidity builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
