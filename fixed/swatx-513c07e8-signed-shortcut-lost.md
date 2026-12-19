---
id: swatx-513c07e8-signed-shortcut-lost
format: 2
title: SWATX makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Signed orders stop matching once a maker's account takes real code; an order placed on chain still
  trades.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x513c07e83237124e08672be4c8d481246d6f03f2'
  name: SWATX
  code: verified
  code_url: https://etherscan.io/address/0x513c07e83237124e08672be4c8d481246d6f03f2#code
  copies: 11
  family: a4087a6d62c403a6e1ffba8d2d7512a4
  upgradeable: 'no'
  admin: '0x48850f503412d8a6e3d63541f0e225f04b13a544'
value:
  usd: 70
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Place orders on chain with order() instead of signing them, once your account takes real code.
evidence_level: source
checks:
- id: sig
  source: '0x513c07e83237124e08672be4c8d481246d6f03f2'
  file: SWATX.sol
  line: 256
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user) &&
  says: trade accepts a stored order or an ECDSA signature recovered to the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onchain
  source: '0x513c07e83237124e08672be4c8d481246d6f03f2'
  file: SWATX.sol
  lines:
  - 246
  - 250
  has: orders[msg.sender][hash] = true;
  says: order lets a maker place the same order by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x513c07e83237124e08672be4c8d481246d6f03f2'
  file: SWATX.sol
  lines:
  - 214
  - 217
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: ETH held is credited to the depositing users
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-513c07e8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SWATX (verified, EtherDelta-style): trade fills orders placed on chain with order() or signed
    with ECDSA, so a maker with real code loses only signed orders; withdraw (line 222) pays by a full-gas call,
    so impact stays liveness; deposits are users'' own balances. Re-rated from LOW to INFORMATIONAL PQ-19. The refuter
    agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade (line 256) accepts a stored order or an ECDSA signature recovered to the maker, and order() (lines 246-250) lets a maker store the same order by a direct call, so a maker with real code keeps the act: this matches PQ-19, migration-notice, INFORMATIONAL, impact liveness. Withdrawals use msg.sender only and deposits are credited to users, as the card says."
  claims: "c5bc6954622a934e8eb3b443b06951d33d99a5f9e31da4e505a5bef594ae7d3d"
related: []
---

## What happens

SWATX is an order-book exchange: trade fills a maker's order if the maker placed it on chain or signed it with ECDSA. A maker whose account takes real code can no longer sign orders that trade; an EIP-7702 delegation keeps working, and orders placed on chain still trade.

## Evidence

- [trade](https://etherscan.io/address/0x513c07e83237124e08672be4c8d481246d6f03f2#code) accepts an order stored by order() or an ECDSA signature recovered to the maker.

## Reviewer notes

### Mechanism

trade (lines 252-263) hashes the order and accepts it when orders[user][hash] is set or ecrecover of the signed hash equals user. order (lines 246-250) sets orders[msg.sender][hash] by a direct call, so a maker with real code keeps the same act. cancelOrder (line 308) also accepts the caller's own stored order. Deposits and withdrawals use msg.sender only; withdraw forwards all gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path: trade has none (line 256).
- Ruled out: a fixed gas amount for the recovery: ecrecover is a plain Solidity call.
- Ruled out: loss of funds: withdraw and withdrawToken use msg.sender, with no signature (lines 219-240).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
