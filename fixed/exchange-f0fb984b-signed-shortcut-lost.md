---
id: exchange-f0fb984b-signed-shortcut-lost
format: 2
title: Exchange users whose accounts take real code lose signed withdrawals and trades
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a user who moves its account to real code; the direct withdraw stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 16
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell users to withdraw before moving their accounts to real code, unless the new code accepts a 2,300-gas
  transfer.
evidence_level: source
checks:
- id: adminw
  source: '0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e'
  file: Exchange.sol
  line: 228
  has: hash), v, r, s) != user) throw;
  says: adminWithdraw reverts unless the ECDSA signature recovers to the user named
  for:
  - evidence-1
  - justification
  - what
- id: maker
  source: '0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e'
  file: Exchange.sol
  line: 330
  has: t.makerOrderHash), v[0], rs[0], rs[1]) != t.maker)
  says: trade fills only if the maker's signature recovers to the maker
  for:
  - what
- id: taker
  source: '0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e'
  file: Exchange.sol
  line: 337
  has: t.takerOrderHash), v[1], rs[2], rs[3]) != t.taker)
  says: trade fills only if the taker's signature recovers to the taker
  for:
  - what
- id: withdraw
  source: '0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e'
  file: Exchange.sol
  lines:
  - 212
  - 215
  has: function withdraw(address token, uint256 amount) returns (bool success) {
  says: withdraw pays the caller its own balance and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: send
  source: '0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e'
  file: Exchange.sol
  line: 217
  has: if (!msg.sender.send(amount)) throw;
  says: withdraw sends ETH with send(), which forwards 2,300 gas
  for:
  - action
  - evidence-2
  - what
- id: release
  call: '0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e'
  fn: inactivityReleasePeriod()(uint256)
  is: 100000
  says: withdraw opens 100,000 blocks after a user's last activity
  for:
  - evidence-2
  - what
- id: deposits
  source: '0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e'
  file: Exchange.sol
  line: 207
  has: tokens[address(0)][msg.sender] = safeAdd(tokens[address(0)][msg.sender], msg.value);
  says: ETH deposited is credited to the depositor
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f0fb984b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An exchange whose admin-run adminWithdraw, trade and cancelOrder accept only the user''s own
    plain ECDSA signature (no ERC-1271 path); the user can still call withdraw directly with no signature once 100,000
    blocks pass since its last activity (the admin can raise that to at most 1,000,000, so the exit stays open).
    Dormant: no call in 90 days, recoveries all from 2018; it holds 0.0086 ETH of users'' funds (the fee account''s
    balance is 0). Re-rated LOW to INFORMATIONAL (PQ-19, funds-locked): withdraw sends ETH with a 2,300-gas send,
    so a user whose account took real code keeps its ETH only if the new code accepts such a transfer. Project left
    empty: the source names Ethermium contracts but nothing ties this address to that team. Author and refuter agree;
    no correction by the reader.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: adminWithdraw and trade require ecrecover to equal the user (Exchange.sol:228,330,337); withdraw needs no signature after 100,000 blocks and sends ETH by send (lines 213,217)"
  claims: "241be6a51bd057507f6492dbdd9ad86445d4f820db7527d607be06917b7ce504"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the user sends withdraw itself after the idle wait (no signature), so its code runs first and warms it for the 2,300-gas send; the admin's signed withdrawal is vouched by the user's wallet when the admin calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the user sends withdraw itself after the idle wait (no signature), so its code runs first and warms it for the 2,300-gas send"
  claims: "241be6a51bd057507f6492dbdd9ad86445d4f820db7527d607be06917b7ce504"
related: []
---

## What happens

This exchange's admins withdraw a user's balance or fill its orders only with the user's ECDSA signature. A user whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. The user can still call withdraw, but ETH leaves by a 2,300-gas send.

## Evidence

- [adminWithdraw](https://etherscan.io/address/0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e#code) pays out only if the ECDSA signature recovers to the user named.
- [withdraw](https://etherscan.io/address/0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e#code) needs no signature, after 100,000 blocks without activity, and sends ETH with send().

## Reviewer notes

### Mechanism

adminWithdraw (lines 224-244, onlyAdmin) hashes (this, token, amount, user, nonce) and requires ecrecover of the prefixed hash to equal user, then pays the user (ETH by user.send, line 238). trade (lines 282-465, onlyAdmin) requires maker and taker each to recover from their order hash (lines 330, 337), else logs an error and returns 0. cancelOrder (lines 485-540) requires the order owner's two signatures. withdraw (lines 212-222) pays msg.sender its own balance with no signature once inactivityReleasePeriod (100,000 blocks at the block; admins can set it up to 1,000,000) has passed since its last activity; ETH goes by msg.sender.send, 2,300 gas. No ERC-1271 path. Owner 0x9544...6381 is an EOA (nonce 921); admin 0x389d...9e81 is set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the scanner reads no constant gas for the precompile; no replay is listed for this code.
- Ruled out: PQ-16 (own signature only exit): withdraw needs no signature, so the signed path is a shortcut.
- Ruled out: an ERC-1271 path: none in adminWithdraw, trade or cancelOrder.
- Ruled out: losing a cancel: cancelOrder needs the owner's signature, but a migrated user's signed orders no longer fill either, since trade recovers the maker and taker.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
