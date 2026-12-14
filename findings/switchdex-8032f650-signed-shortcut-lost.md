---
id: switchdex-8032f650-signed-shortcut-lost
format: 2
title: SwitchDex makers whose accounts take real code lose signed off-chain orders
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves to real code; posting the order on chain with order() still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8032f6504e5035be92fe0af5540d541fc216e746'
  name: SwitchDex
  code: verified
  code_url: https://etherscan.io/address/0x8032f6504e5035be92fe0af5540d541fc216e746#code
  copies: 1
  upgradeable: 'no'
  admin: '0x081286b5edc489010322f1b87cdd07b3915c03d5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to post orders on chain with order() instead of signing them once their accounts take real code.
evidence_level: source
checks:
- id: trade-check
  source: '0x8032f6504e5035be92fe0af5540d541fc216e746'
  file: SwitchDex.sol
  line: 255
  has: orders[user][hash] || ecrecover(
  says: trade() accepts an order posted on chain or one whose ECDSA signature recovers the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trade-guards
  source: '0x8032f6504e5035be92fe0af5540d541fc216e746'
  file: SwitchDex.sol
  lines:
  - 254
  - 258
  has: block.number <= expires
  says: besides the signature, trade() checks only the order's expiry and its fill limit
  for:
  - what
- id: order-fn
  source: '0x8032f6504e5035be92fe0af5540d541fc216e746'
  file: SwitchDex.sol
  lines:
  - 245
  - 249
  has: orders[msg.sender][hash] = true;
  says: order() records an order for its caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-fns
  source: '0x8032f6504e5035be92fe0af5540d541fc216e746'
  file: SwitchDex.sol
  lines:
  - 180
  - 211
  has: function changeFeeRebate(uint feeRebate_)
  says: the admin functions change the admin, fee account, fee-free accounts and fees only
  for:
  - what
- id: no-pause
  selector: '0x8032f6504e5035be92fe0af5540d541fc216e746'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-1271
  selector: '0x8032f6504e5035be92fe0af5540d541fc216e746'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check
  for:
  - evidence-1
  - what
- id: gas-forward
  bytecode: '0x8032f6504e5035be92fe0af5540d541fc216e746'
  has: 6000865af1
  says: the code passes the remaining gas (GAS) directly to CALL
  for:
  - notes
- id: withdraw
  source: '0x8032f6504e5035be92fe0af5540d541fc216e746'
  file: SwitchDex.sol
  lines:
  - 218
  - 223
  has: msg.sender.call.value(amount)()
  says: withdraw() pays the caller its own ETH balance with no signature
  for:
  - notes
- id: balances
  source: '0x8032f6504e5035be92fe0af5540d541fc216e746'
  file: SwitchDex.sol
  lines:
  - 264
  - 276
  has: tokens[tokenGive][user] = safeSub(tokens[tokenGive][user]
  says: tradeBalances moves the maker's and taker's deposited balances
  for:
  - notes
- id: cancel
  source: '0x8032f6504e5035be92fe0af5540d541fc216e746'
  file: SwitchDex.sol
  line: 305
  has: orders[msg.sender][hash] || ecrecover(
  says: cancelOrder uses the same posted-or-signed test with the caller
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8032f650, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SwitchDex: trade fills an order the maker posted on chain or signed with ECDSA, no ERC-1271; a maker
    whose account takes real code loses signed orders and keeps order(). INFORMATIONAL PQ-19; live (no pause). Refuter
    agreed; no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade() fills posted-or-ECDSA orders (SwitchDex.sol:255) and order() posts them by direct call (245-249); only expiry and fill guard trade, no pause, so the path is live"
  claims: "0278474d16fc0e4c724900b96b41aca4ba5ada1817e89d0ebe1832468d411f84"
related: []
---

## What happens

SwitchDex fills an order that its maker posted on chain or signed with ECDSA. A maker whose account takes real code loses signed orders but can still post them with order(); an EIP-7702 delegation keeps working. No pause or admin switch guards trading, so the signed path is live.

## Evidence

- [trade()](https://etherscan.io/address/0x8032f6504e5035be92fe0af5540d541fc216e746#code) accepts an order if the maker posted it on chain or if ECDSA recovers the maker; there is no ERC-1271 path.
- [order()](https://etherscan.io/address/0x8032f6504e5035be92fe0af5540d541fc216e746#code) lets a maker post the same order on chain from its own account, with no signature.

## Reviewer notes

### Mechanism

trade() (lines 251-262) hashes the order with sha256(this, ...) and fills it when orders[user][hash] is set or ecrecover of the prefixed hash equals user, the block is not past the order's expiry and the fill stays within amountGet; tradeBalances then moves deposited balances. order() (lines 245-249) sets orders[msg.sender][hash] for the caller with no signature, so a maker with real code can still offer the same order. cancelOrder (line 305) uses the same test with msg.sender. The only guards on trade() are the order's own expiry and fill limit; the admin functions (lines 180-211) change the admin, the fee account, fee-free accounts and fees, and none stops trading.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with real code: the code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a pause that closes the path: the code has no pause() selector, and the admin functions do not touch trade().
- Ruled out: a fixed gas amount for the recovery: the code passes the remaining gas (GAS) straight to its calls (bytes 6000865af1).
- Ruled out: a lock on deposits: withdraw() pays the caller its own ETH balance with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
