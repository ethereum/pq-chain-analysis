---
id: genevexch-3b7cec8d-signed-shortcut-lost
format: 2
title: Signed trade orders stop for makers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A maker whose account takes real code loses signed orders; order() records an order on chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b7cec8d8bae6342e38b33616000a2600599bedd'
  name: GenevExch
  code: verified
  code_url: https://etherscan.io/address/0x3b7cec8d8bae6342e38b33616000a2600599bedd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2444c44548ed6e2e69ae963e58b4ca570f10870d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x3b7cec8d8bae6342e38b33616000a2600599bedd'
  file: GenevExch.sol
  line: 125
  has: contract GenevExch is SafeMath {
  says: the contract declaration
  for:
  - name
- id: trade-hdr
  source: '0x3b7cec8d8bae6342e38b33616000a2600599bedd'
  file: GenevExch.sol
  line: 265
  has: function trade(
  says: the trade function header
  for:
  - what
- id: trade-body
  source: '0x3b7cec8d8bae6342e38b33616000a2600599bedd'
  file: GenevExch.sol
  lines:
  - 265
  - 276
  has: ecrecover(
  says: trade recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: trade-cmp
  source: '0x3b7cec8d8bae6342e38b33616000a2600599bedd'
  file: GenevExch.sol
  line: 269
  has: (orders[user][hash] || ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user) &&
  says: the recovered address is compared with user, or a recorded order for user is accepted
  for:
  - evidence-1
  - what
- id: order-hdr
  source: '0x3b7cec8d8bae6342e38b33616000a2600599bedd'
  file: GenevExch.sol
  line: 259
  has: function order(
  says: the order function header
  for:
  - justification
  - what
- id: order-act
  source: '0x3b7cec8d8bae6342e38b33616000a2600599bedd'
  file: GenevExch.sol
  line: 261
  has: orders[msg.sender][hash] = true;
  says: order records the order for the caller
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x3b7cec8d8bae6342e38b33616000a2600599bedd'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain selector 1626ba7e
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3b7cec8d8bae6342e38b33616000a2600599bedd'
  is: '0'
  says: the ETH balance reads 0
  for:
  - notes
- id: cancel-hdr
  source: '0x3b7cec8d8bae6342e38b33616000a2600599bedd'
  file: GenevExch.sol
  line: 321
  has: function cancelOrder(
  says: the cancelOrder function header
  for:
  - what
- id: cancel-body
  source: '0x3b7cec8d8bae6342e38b33616000a2600599bedd'
  file: GenevExch.sol
  lines:
  - 321
  - 326
  has: ecrecover(
  says: cancelOrder recovers a signer with ecrecover
  for:
  - what
- id: cancel-cmp
  source: '0x3b7cec8d8bae6342e38b33616000a2600599bedd'
  file: GenevExch.sol
  line: 323
  has: == msg.sender)) revert();
  says: the recovered address is compared with the caller, or a recorded order of the caller is accepted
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
- who: r-0x3b7cec8d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A maker whose account takes real code loses signed orders; order() records
    an order on chain. (candidate); the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade (GenevExch.sol:265-276, line 269) and cancelOrder (321-326, line 323) recover with ecrecover and compare; order() line 261 records the caller's order; no 1626ba7e selector."
  claims: "8c54f313936138b067b22236f948bbc06c3ddd34c2afbea0ee1bc065cdd7c24d"
related: []
---

## What happens

trade recovers the order signature with ecrecover and compares it with the maker named in the call. cancelOrder recovers a signature with ecrecover and compares it with the caller. order records an order for the caller; both lines also accept a recorded order.

## Evidence

- [trade](https://etherscan.io/address/0x3b7cec8d8bae6342e38b33616000a2600599bedd#code) recovers the signature and compares the result with the maker.

## Reviewer notes

### Mechanism

trade-body and cancel-body show ecrecover in trade and cancelOrder; trade-cmp and cancel-cmp show the comparisons; order-act shows the direct record by the caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271: the runtime code does not contain selector 1626ba7e.

### Questions

- The expiry block, nonce and amounts of an order are caller inputs, and the makers' balances inside the contract were not read: whether any signed order can fill was not read.
- cancelOrder's own direct path for the caller was not read beyond line 323, which accepts a recorded order of the caller.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
