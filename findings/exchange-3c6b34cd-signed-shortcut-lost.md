---
id: exchange-3c6b34cd-signed-shortcut-lost
format: 2
title: "This exchange ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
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
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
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
  - whose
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
  for: [action, justification, what, notes]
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
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "5c6c5a91ee6c9e59097fbbb3569f7bf6a5be9da4bae4cf37837e212aa614f422"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw pays the caller's own balance by send. A vouch does not raise that 2,300-gas stipend."
  claims: "927e3c88898b68765aa5bb8674b7a237f79f262d61e34e5b0f263ae75e25f8e4"
related: []
---

## What happens

The idle wait is one block. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [adminWithdraw and trade](https://etherscan.io/address/0x3c6b34cdc91e0d37d04da994bf16bd4551e7975d#code) accept a signature only if it recovers to the named user.
- [withdraw](https://etherscan.io/address/0x3c6b34cdc91e0d37d04da994bf16bd4551e7975d#code) pays the caller's own balance with no signature, one block after its last activity.

## Reviewer notes

### Mechanism

The idle wait is one block. withdraw pays ETH with send, which forwards 2,300 gas. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
