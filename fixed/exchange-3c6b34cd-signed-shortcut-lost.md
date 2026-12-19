---
id: exchange-3c6b34cd-signed-shortcut-lost
format: 2
title: Exchange signed trades and withdrawals stop for accounts moved to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed trades and withdrawals stop for a user with real code; ETH leaves only by a 2,300-gas send.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c6b34cdc91e0d37d04da994bf16bd4551e7975d'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x3c6b34cdc91e0d37d04da994bf16bd4551e7975d#code
  copies: 2
  family: 8587fe0fa9e67a2c429d34c4d19f8e6b
  upgradeable: 'no'
  admin: '0x05814271bec9755186bd8e58ef6141955a1e0b59'
value:
  usd: 36
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw your balance with withdraw() before moving the account to real code, unless the new code accepts
  a 2,300-gas transfer.
evidence_level: source
checks:
- id: sig-withdraw
  source: '0x3c6b34cdc91e0d37d04da994bf16bd4551e7975d'
  file: Exchange.sol
  line: 130
  has: s) != user) throw;
  says: adminWithdraw requires the ECDSA signature to recover to the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: sig-trade-maker
  source: '0x3c6b34cdc91e0d37d04da994bf16bd4551e7975d'
  file: Exchange.sol
  line: 168
  has: '!= tradeAddresses[2]) throw;'
  says: trade requires the maker's signature to recover to the maker
  for:
  - evidence-1
  - what
- id: sig-trade-taker
  source: '0x3c6b34cdc91e0d37d04da994bf16bd4551e7975d'
  file: Exchange.sol
  line: 170
  has: '!= tradeAddresses[3]) throw;'
  says: trade requires the taker's signature to recover to the taker
  for:
  - evidence-1
  - what
- id: admin-only
  source: '0x3c6b34cdc91e0d37d04da994bf16bd4551e7975d'
  file: Exchange.sol
  line: 93
  has: if (msg.sender != owner && !admins[msg.sender]) throw;
  says: onlyAdmin lets only the owner or an address it listed call adminWithdraw and trade
  for:
  - what
- id: direct-withdraw
  source: '0x3c6b34cdc91e0d37d04da994bf16bd4551e7975d'
  file: Exchange.sol
  line: 116
  has: if (tokens[token][msg.sender] < amount) throw;
  says: withdraw checks only the caller's own balance, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: release-period
  call: '0x3c6b34cdc91e0d37d04da994bf16bd4551e7975d'
  fn: inactivityReleasePeriod()(uint256)
  is: 1
  says: withdraw waits one block after the caller's last activity at the block
  for:
  - evidence-2
- id: send-exit
  source: '0x3c6b34cdc91e0d37d04da994bf16bd4551e7975d'
  file: Exchange.sol
  line: 119
  has: if (!msg.sender.send(amount)) throw;
  says: withdraw pays ETH with send, which forwards 2,300 gas
  for:
  - action
  - justification
  - what
- id: send-admin
  source: '0x3c6b34cdc91e0d37d04da994bf16bd4551e7975d'
  file: Exchange.sol
  line: 137
  has: if (!user.send(amount)) throw;
  says: adminWithdraw also pays ETH with a 2,300-gas send
  for:
  - justification
  - what
- id: owner-live
  nonce: '0x05814271bec9755186bd8e58ef6141955a1e0b59'
  min: 1
  says: the owner is an account that has sent transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c6b34cd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: the only ETH exit on both paths (withdraw line 119, adminWithdraw line 137) is a 2,300-gas
    send, which fails for most accounts with real code; AGENTS.md says impact is funds-locked then, not liveness;
    the card is silent on dormancy: 0 transactions in 90 days with a live owner (EOA, nonce 101) who could restart
    it; ''The operator settles'' should say the exchange looks dormant (the card was edited after this answer)'
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IDEX v1 Exchange: signed trades and withdrawals need each user''s ECDSA signature to recover
    to that user; direct withdraw() pays ETH, and adminWithdraw too, by a 2,300-gas send. PQ-19, INFORMATIONAL,
    re-rated from the old LOW. The refuter objected that impact was liveness and the card did not say it is dormant:
    the reader changed impact to funds-locked (an only ETH exit by 2,300-gas send, AGENTS.md), added ''unless the
    new code accepts a 2,300-gas transfer'' to the action and ''no call came in the 90 days; the owner could restart
    it''. The other code-family address could not be resolved.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: adminWithdraw and trade need ecrecover == user (Exchange.sol:130,168,170); withdraw (116-119) pays the caller with no signature via 2,300-gas send, no ERC-1271 path."
  claims: "50144a8b9100b9201a7c681ce79711882d81591321c69e2a481b56c1c4e3ec17"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the user sends withdraw itself after the wait (no signature), so its code runs first and warms it for the 2,300-gas send; the admin's signed withdrawal is vouched by the user's wallet when the admin calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the user sends withdraw itself after the wait (no signature), so its code runs first and warms it for the 2,300-gas send"
  claims: "50144a8b9100b9201a7c681ce79711882d81591321c69e2a481b56c1c4e3ec17"
related: []
---

## What happens

The operator settles trades and withdrawals only on each user's ECDSA signature. A user whose account takes real code can't sign; a 7702 delegation still can. Direct withdraw() pays ETH by a 2,300-gas send, which code may refuse. No call came in the 90 days to the block; the owner could restart it.

## Evidence

- [adminWithdraw and trade](https://etherscan.io/address/0x3c6b34cdc91e0d37d04da994bf16bd4551e7975d#code) accept a signature only if it recovers to the named user.
- [withdraw](https://etherscan.io/address/0x3c6b34cdc91e0d37d04da994bf16bd4551e7975d#code) pays the caller's own balance with no signature, one block after its last activity.

## Reviewer notes

### Mechanism

adminWithdraw (lines 126-143) hashes (this, token, amount, user, nonce) and requires ecrecover(...) == user; trade (lines 149-187) requires the maker's and the taker's ecrecover to equal tradeAddresses[2] and [3]. Both are onlyAdmin (line 93: the owner or an address the owner set), so users cannot submit them. A user whose account takes real code (not an EIP-7702 delegation) no longer recovers under EIP-8151, so neither path accepts it. withdraw (lines 114-124) takes no signature: it requires block.number - lastActiveTransaction[msg.sender] >= inactivityReleasePeriod (1 at the block) and pays msg.sender by send (2,300 gas), so the new code must accept a 2,300-gas transfer. The owner can raise the period up to 1,000,000 blocks (lines 76-79). Trading has no direct path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the contract has no isValidSignature, and both recoveries are plain ecrecover (lines 130, 168, 170).
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the code is verified as is.
- Ruled out: a fixed gas amount: the ecrecover calls are inline, with no gas argument.
- Ruled out: the owner changing a signing key: nothing in the code stores a signing key; the signatures are compared with the user named in the call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
