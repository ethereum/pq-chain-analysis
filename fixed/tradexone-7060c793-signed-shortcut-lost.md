---
id: tradexone-7060c793-signed-shortcut-lost
format: 2
title: TradexOne traders whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: A trader that moves to real code loses only signed orders; posting the order on chain still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7060c793300a9fffe5ba6d2403bb3c229c13ea9c'
  name: TradexOne
  code: verified
  code_url: https://etherscan.io/address/0x7060c793300a9fffe5ba6d2403bb3c229c13ea9c#code
  copies: 3
  family: b534fa8388355f564a564957caace3d4
  upgradeable: 'no'
  admin: '0x59a2fe695011542c1a2c2ab546a279c739f60337'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Post orders on chain with order() instead of signing them before moving a trader's account to real code.
evidence_level: source
checks:
- id: signed-trade
  source: '0x7060c793300a9fffe5ba6d2403bb3c229c13ea9c'
  file: TradexOne.sol
  line: 211
  has: (orders[user][hash] || ecrecover(
  says: trade accepts an order posted on chain or signed by its maker with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order
  source: '0x7060c793300a9fffe5ba6d2403bb3c229c13ea9c'
  file: TradexOne.sol
  lines:
  - 197
  - 202
  has: orders[msg.sender][hash] = true;
  says: order posts an order on chain for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7060c793300a9fffe5ba6d2403bb3c229c13ea9c'
  is: '0'
  says: the address holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7060c793, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TradexOne (verified): a maker''s order fills from an order posted on chain or from an ECDSA signature
    recovering the maker; order() posts the same order directly, so a maker with real code loses only the signed
    shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees. Two other addresses
    run this code; they are not rows of this lane.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The source confirms trade accepts an order posted on chain or signed by its maker with ECDSA (line 211), order() posts it without a signature, and withdraw uses call.value, so nothing is locked; PQ-19 INFORMATIONAL with liveness impact follows the rules."
  claims: "b4b7f45bd6ab0de7d24eb1800ef25d29640c8636abb6e59c83a649acb99b1dd8"
related: []
---

## What happens

TradexOne fills an order when its maker posted it on chain or signed it with ECDSA. A maker whose account takes real code no longer has signed orders accepted; an EIP-7702 delegation keeps working, and orders posted on chain still fill. The contract holds no ETH at the block.

## Evidence

- [trade](https://etherscan.io/address/0x7060c793300a9fffe5ba6d2403bb3c229c13ea9c#code) accepts an order posted by its maker or one whose ECDSA signature recovers the maker.
- [order](https://etherscan.io/address/0x7060c793300a9fffe5ba6d2403bb3c229c13ea9c#code) lets a maker post the same order on chain without a signature.

## Reviewer notes

### Mechanism

trade (lines 206-218) hashes the order and accepts it if orders[user][hash] is set or ecrecover over the signed-message hash equals user. order (lines 197-204) sets orders[msg.sender][hash] directly. cancelOrder (256-260) likewise accepts the posted order or a signature by msg.sender, so the caller can cancel its posted orders directly. availableVolume and testTrade are views using the same test. ecrecover gets all gas (Solidity built-in, no fixed amount).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: trade has none (line 211).
- Ruled out: a fixed gas amount: ecrecover is the Solidity built-in with all gas.
- Ruled out: a locked exit: withdraw needs no signature (line 160).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
