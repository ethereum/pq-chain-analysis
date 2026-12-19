---
id: r1exchange-c7c9b856-signed-shortcut-lost
format: 2
title: R1Exchange users with real code lose signed trades; ETH exits by 2,300-gas send
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a user who moves its own account to real code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  name: R1Exchange
  code: verified
  code_url: https://etherscan.io/address/0xc7c9b856d33651cc2bcd9e0099efa85f59f78302#code
  copies: 2
  family: 00b13f213357dba25d1c2854acd09013
  upgradeable: 'no'
  admin: '0xfe2d982f5b8f7281dd665f153a1b9f5bd64645e7'
value:
  usd: 273055
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: funds-locked
action: Tell users to withdraw ETH before moving to real code, or to make sure the new code accepts a 2,300-gas
  transfer.
evidence_level: source
checks:
- id: maker
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 465
  has: v[0], r[0], s[0]) == makerOrder.user);
  says: the maker's order signature must recover to the maker
  for:
  - evidence-1
  - justification
  - what
- id: taker
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 466
  has: v[1], r[1], s[1]) == takerOrder.user);
  says: the taker's order signature must recover to the taker
  for:
  - evidence-1
  - justification
  - what
- id: adminw
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 334
  has: v, r, s) == param.user);
  says: adminWithdraw requires the user's recovered signature
  for:
  - justification
  - what
- id: apply
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 233
  has: function applyWithdraw(address token, uint256 amount, uint256 channelId) public {
  says: any user applies to withdraw by its own call
  for:
  - evidence-2
  - what
  - whose
- id: withdraw
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  lines:
  - 254
  - 258
  has: safeSub(block.timestamp, latestApply[token][msg.sender][channelId]) > applyWait);
  says: withdraw pays the caller once the wait since its application has passed, with no signature
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: send
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 267
  has: require(msg.sender.send(amount));
  says: ETH leaves withdraw by send, which forwards 2,300 gas
  for:
  - action
  - evidence-2
  - what
- id: adminsend
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 341
  has: require(param.user.send(param.amount));
  says: adminWithdraw also pays ETH by a 2,300-gas send
  for:
  - action
  - what
- id: wait
  call: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  fn: applyWait()(uint256)
  is: '86400'
  says: the withdrawal wait is one day at the block
  for:
  - evidence-2
  - what
- id: cap
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 157
  has: require(lock <= 7 days);
  says: the wait is capped at seven days
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c7c9b856, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: R1Exchange: a user with real code loses signed trades but withdraws by its own calls; every ETH
    exit is a 2,300-gas send, so impact is funds-locked for code that refuses it. Re-rated MEDIUM to INFORMATIONAL,
    PQ-19. Refuter agreed with no objection.'
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the user sends applyWithdraw and withdraw itself after the wait (no signature), so its code runs first and warms it for the 2,300-gas send; the admin-submitted signed withdrawal is vouched by the user's wallet when the admin calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the user sends applyWithdraw and withdraw itself after the wait (no signature), so its code runs first and warms it for the 2,300-gas send"
  claims: "9ce54ee4c2af64c9b61b8dfb2413689a5b66083314714291c98ec3a91aed5c6b"
related: []
---

## What happens

R1Exchange settles admin-sent trades and withdrawals on users' ECDSA signatures. A user with real code loses them; EIP-7702 delegations still work. Tokens leave by direct applyWithdraw then withdraw after a 1-day wait (max 7). ETH leaves only by a 2,300-gas send; code refusing it locks the ETH.

## Evidence

- [trade](https://etherscan.io/address/0xc7c9b856d33651cc2bcd9e0099efa85f59f78302#code) requires the maker's and taker's recovered ECDSA signatures.
- [withdraw](https://etherscan.io/address/0xc7c9b856d33651cc2bcd9e0099efa85f59f78302#code) pays the caller without a signature after its applyWithdraw wait; ETH by a 2,300-gas send.

## Reviewer notes

### Mechanism

trade (R1Exchange.sol 412-469, onlyAdmin, notStop) recovers the maker's and the taker's order signatures with ecrecover and requires each to equal the named user (lines 465-466). adminWithdraw (312-345, onlyAdmin) requires the recovered signer to equal the user (line 334) and pays ETH by user.send (line 341). Under EIP-8151 a user whose account has real code recovers nothing, so neither path accepts it. applyWithdraw (233) and withdraw (254-273) need no signature: the caller applies, then withdraws once applyWait has passed (86,400 s at the block; changeLockTime caps it at 7 days) or an admin approves. ETH leaves withdraw by msg.sender.send (line 267), 2,300 gas; withdrawNoLimit (disabled at the block) and the admin's refund also use send. stop() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for users with code: trade and adminWithdraw compare ecrecover directly (lines 334, 465, 466).
- Ruled out: tokens locked: withdraw pays tokens by transfer with no signature (lines 254-273).
- Ruled out: an ETH exit with more than 2,300 gas: withdraw (267), withdrawNoLimit (280), adminWithdraw (341) and refund (550) all use send.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
