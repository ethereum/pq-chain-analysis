---
id: exchange-a5cc679a-entry-by-own-signature-only
format: 2
title: 'EtherMium: users whose accounts take real code can no longer trade'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves its own account to real code; each user is affected alone.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  name: Exchange
  label: EtherMium
  code: verified
  code_url: https://etherscan.io/address/0xa5cc679a3528956e8032df4f03756c077c1ee3f4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 10647
  whose: users
  basis: held
activity:
  txs_90d: 6
impact: funds-locked
action: 'Users: withdraw your balances, ETH included, before moving your account to real code.'
evidence_level: source
checks:
- id: trademaker
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  line: 337
  has: '!= t.maker)'
  says: trade recovers the maker's signature
  for:
  - evidence-1
  - justification
  - what
- id: taker
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  line: 344
  has: '!= t.taker)'
  says: trade recovers the taker's signature
  for:
  - evidence-1
  - justification
  - what
- id: tradeadmin
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  line: 294
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: only an admin calls trade
  for:
  - what
- id: cancel
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  line: 533
  has: == cancelAddresses[3]);
  says: cancelOrder recovers the user's cancel signature
  for:
  - what
- id: withdraw
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  lines:
  - 219
  - 222
  has: if (safeSub(block.number, lastActiveTransaction[msg.sender]) < inactivityReleasePeriod) throw;
  says: a user withdraws by direct call after the inactivity period
  for:
  - action
  - justification
  - what
- id: period
  call: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  fn: inactivityReleasePeriod()(uint256)
  is: '10000'
  says: the inactivity period at the block, in blocks
  for:
  - what
- id: send
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  line: 224
  has: if (!msg.sender.send(amount)) throw;
  says: withdraw pays ETH with a 2,300-gas send
  for:
  - action
  - evidence-1
  - what
- id: adminsend
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  line: 245
  has: if (!user.send(amount)) throw;
  says: adminWithdraw also pays ETH with send
  for:
  - what
- id: deposit
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  line: 214
  has: tokens[address(0)][msg.sender] = safeAdd(tokens[address(0)][msg.sender], msg.value);
  says: deposited ETH is credited to the depositor
  for:
  - whose
- id: fallback
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  lines:
  - 177
  - 179
  has: throw;
  says: plain ETH transfers revert
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  is: '5900064654668401126'
  says: the exchange holds about 5.9 ETH of deposits
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a5cc679a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: EtherMium: trade, cancelOrder and adminWithdraw need the named user''s own ECDSA signature (no ERC-1271,
    no direct alternative; invalidateOrdersBefore is never read by trade); tokens still leave by a direct withdraw,
    ETH only by a 2,300-gas send: funds-locked. Moved to entry-by-own-signature-only, PQ-21, INFORMATIONAL. Refuter
    agreed.'
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the user sends withdraw itself after the idle wait (no signature), so its code runs first and warms it for the 2,300-gas send; the operator who submits a signed trade calls the user's wallet first, whose code vouches for the signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the user sends withdraw itself after the idle wait (no signature), so its code runs first and warms it for the 2,300-gas send"
  claims: "b0ea1f87f83b7200ef4604e3b6011fcdd9e4af72a4c8459b4d2874084660e4ce"
related: []
---

## What happens

EtherMium trades and cancels orders only with the ECDSA signatures of the users named. A user whose account takes real code can no longer trade; tokens still leave by direct withdraw. ETH leaves only by a 2,300-gas send, locked unless the new code accepts one.

## Evidence

- [trade](https://etherscan.io/address/0xa5cc679a3528956e8032df4f03756c077c1ee3f4#code) requires the maker's and the taker's ECDSA signatures; withdraw pays ETH with send.

## Reviewer notes

### Mechanism

trade (Exchange.sol, from line 289) is admin-only and recovers the maker's and the taker's ECDSA signatures (lines 337 and 344); cancelOrder (from line 492) is admin-only and recovers the order and cancel signatures of the user (lines 529 and 533); adminWithdraw (line 235) recovers the user named. No function lets a user place or cancel an order by calling directly. withdraw (lines 219-229) is a direct path once inactivityReleasePeriod blocks (10,000 at the block) have passed since the user's last activity; it pays tokens with transfer and ETH with msg.sender.send (line 224), as does adminWithdraw (line 245). ETH enters only through deposit, credited to the depositor; the fallback reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a user with code: every check compares the ecrecover result only.
- Ruled out: a direct way to trade: trade and cancelOrder are onlyAdmin and need the users' signatures.
- Ruled out: funds locked for tokens: withdraw by direct call after the inactivity period pays tokens with an ordinary transfer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
