---
id: bitox-b5adb233-signed-shortcut-lost
format: 2
title: Bitox exchange makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: A maker whose account takes real code loses signed orders; placing the order on chain still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5adb233f28c86cef693451b67e1f2d41da97d21'
  name: BITOX
  label: Bitox.io
  code: verified
  code_url: https://etherscan.io/address/0xb5adb233f28c86cef693451b67e1f2d41da97d21#code
  copies: 3
  family: 7ed0c82f13faf18f6074da7e49069d14
  upgradeable: 'no'
  admin: '0xc33ffac8030c7c50d8994015c88d502a3240dec7'
value:
  usd: 3936
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell makers to place orders on chain with order() before moving their accounts to real code.
evidence_level: source
checks:
- id: sigtrade
  source: '0xb5adb233f28c86cef693451b67e1f2d41da97d21'
  file: BITOX.sol
  line: 263
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user)
  says: trade accepts an on-chain order or an ECDSA signature by the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order
  source: '0xb5adb233f28c86cef693451b67e1f2d41da97d21'
  file: BITOX.sol
  line: 255
  has: orders[msg.sender][hash] = true;
  says: order() lets the maker place the order on chain by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigcancel
  source: '0xb5adb233f28c86cef693451b67e1f2d41da97d21'
  file: BITOX.sol
  line: 320
  has: orders[msg.sender][hash] || ecrecover(
  says: cancelOrder accepts the on-chain order or an ECDSA signature by the caller
  for:
  - justification
  - what
- id: deposit
  source: '0xb5adb233f28c86cef693451b67e1f2d41da97d21'
  file: BITOX.sol
  line: 222
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: deposits are credited to each user's own balance
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5adb233, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BITOX (EtherDelta copy, verified): a maker whose account takes real code loses signed orders
    and cancels, but order() places an order on chain, and ETH and token withdrawals are direct calls (withdraw
    with full-gas call.value, line 229; withdrawToken, line 245), so impact stays liveness. Re-rated from LOW to
    INFORMATIONAL PQ-19. No ERC-1271, no migrate path, no proxy. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The source checks at lines 255, 263 and 320 back the claims: trade and cancelOrder accept an on-chain order or a maker's ECDSA signature, and order() is a direct alternative. Withdrawals are direct calls with all gas, so it fits PQ-19, INFORMATIONAL, with liveness impact."
  claims: "99587475ae9cfc056f1ae0ba113db8d2eef1525787c954696cfa74ec751e910a"
related: []
---

## What happens

This exchange fills a maker's order when the maker placed it on chain or signed it with ECDSA. A maker whose account takes real code loses the signed orders and cancels; orders placed on chain still trade, and an EIP-7702 delegation keeps working.

## Evidence

- [trade](https://etherscan.io/address/0xb5adb233f28c86cef693451b67e1f2d41da97d21#code) accepts an order stored by order() or one whose ECDSA signature recovers to the maker.

## Reviewer notes

### Mechanism

trade (BITOX.sol line 263) accepts the order when orders[user][hash] is set or ecrecover of the signed hash equals user. order (lines 253-256) sets orders[msg.sender][hash] by a direct call. cancelOrder (line 320) accepts the same two forms for msg.sender. Deposits and withdrawals (lines 221-247) are direct calls by the user; no signature is involved.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: trade, availableVolume and cancelOrder compare ecrecover with the user and ask no contract (lines 263, 304, 320).
- Ruled out: funds locked: withdraw and withdrawToken are direct calls by the depositor (lines 226-247).
- Ruled out: fixed gas: ecrecover is called with all gas in Solidity source; no constant gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
