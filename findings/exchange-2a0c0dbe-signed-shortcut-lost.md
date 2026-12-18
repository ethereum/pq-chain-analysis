---
id: exchange-2a0c0dbe-signed-shortcut-lost
format: 2
title: IDEX v1 users can lose access to ETH if their wallet rejects a 2,300-gas send
status: confirmed
severity: INFORMATIONAL
justification: Only users who move to code that rejects the ETH payment are affected. Both withdrawals use the same gas limit.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208#code
  copies: 5
  family: 51a9b1614ae411e02e95ed2c5fc029f7
  upgradeable: 'no'
  admin: '0x6b770f1a6bff9151f437f2eab907fff132dd86a5'
value:
  usd: 28325595
  whose: users
  basis: held
activity:
  txs_90d: 410
impact: funds-locked
unfixed: no-signature
action: Advise users to withdraw ETH before migrating unless their new wallet can accept a 2,300-gas payment.
evidence_level: source
checks:
- id: vouch
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A wallet can vouch for a specific signature in the same transaction. This changes recovery, not ETH delivery.
  for: [what, justification, action, notes]
- id: wait
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 111
  has: if (safeSub(block.number, lastActiveTransaction[msg.sender]) < inactivityReleasePeriod) throw;
  says: Direct withdrawal requires the caller to wait after its last activity.
  for: [what, evidence-2, notes]
- id: admin-only
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 122
  has: onlyAdmin returns (bool success)
  says: Only an admin can submit a signed withdrawal.
  for: [what, evidence-3, notes]
- id: token
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 117
  has: if (!Token(token).transfer(msg.sender, amount)) throw;
  says: Tokens use the token contract's transfer instead of an ETH send.
  for: [notes]
- id: trade-maker
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 164
  has: '!= tradeAddresses[2]) throw;'
  says: the maker's order signature must recover to the maker
  for:
  - evidence-1
  - justification
  - what
- id: trade-taker
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 166
  has: '!= tradeAddresses[3]) throw;'
  says: the taker's trade signature must recover to the taker
  for:
  - evidence-1
  - justification
  - what
- id: adminw
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 126
  has: '!= user) throw;'
  says: adminWithdraw requires the user's recovered signature
  for:
  - justification
  - what
  - whose
- id: withdraw
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  lines:
  - 110
  - 113
  has: tokens[token][msg.sender] = safeSub(tokens[token][msg.sender], amount);
  says: withdraw pays the caller from its own balance with no signature
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: send
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 115
  has: if (!msg.sender.send(amount)) throw;
  says: ETH leaves by send, which forwards 2,300 gas
  for:
  - action
  - justification
  - evidence-2
  - what
- id: period
  call: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  fn: inactivityReleasePeriod()(uint256)
  is: '240'
  says: the inactivity period is 240 blocks at the block
  for:
  - evidence-2
  - what
- id: setter
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 72
  has: function setInactivityReleasePeriod(uint256 expiry) onlyAdmin
  says: an admin sets the idle wait
  for:
  - what
- id: cap
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 73
  has: if (expiry > 1000000) throw;
  says: the idle wait is capped at 1,000,000 blocks
  for:
  - what
- id: adminsend
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 133
  has: if (!user.send(amount)) throw;
  says: adminWithdraw also pays ETH by a 2,300-gas send
  for:
  - action
  - justification
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2a0c0dbe-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IDEX v1: admin-sent trades and withdrawals settle on users'' ECDSA signatures; a user with real
    code loses them, and keeps a direct withdraw after the admin-set idle wait (240 blocks, at most 1,000,000).
    ETH leaves only by a 2,300-gas send, so impact is funds-locked for code that refuses it. Re-rated MEDIUM to
    INFORMATIONAL, PQ-19. The first refuter''s objections (impact, ETH exit, the wait) were applied by the author;
    a second refuter agreed.'
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717, Grok 4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both ETH withdrawals use send, so a wallet that rejects 2,300 gas stays locked; vouching restores the signatures but not that payment."
  claims: "989370837e56d76ace06161c34033a004fe17ae73b18e73e48d43cd5a58c07c1"
related: []
---

## What happens

Users can withdraw directly after 240 idle blocks. Their wallets can also vouch for signatures before an admin submits a trade or withdrawal. But both withdrawals send ETH to the user with just 2,300 gas. A vouch cannot help if the new wallet rejects that payment, so the user's ETH stays locked.

## Evidence

- [trade](https://etherscan.io/address/0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208#code) requires the maker's and taker's recovered ECDSA signatures.
- [withdraw](https://etherscan.io/address/0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208#code) pays the caller without a signature after the idle wait; ETH by a 2,300-gas send.
- [adminWithdraw](https://etherscan.io/address/0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208#code) also reverts if the ETH send to the user fails.

## Reviewer notes

### Mechanism

trade checks the maker and taker (Exchange.sol 164, 166); adminWithdraw checks the user (126). The admin can arrange for each migrated account to vouch for its exact signature earlier in the same transaction and frame. Warming changes the recovery cost (3,000 gas warm, 5,900 cold), not the gas forwarded by send. Direct withdraw (110-120) needs no signature after the idle period, set by the admin (72-74) to 240 blocks at the snapshot, capped at 1,000,000. Both ETH payments go to the user, never an alternate recipient, and revert if the user cannot receive with 2,300 gas. The token branch calls transfer instead.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for users with code: trade and adminWithdraw compare ecrecover directly (lines 126, 164, 166).
- Ruled out: tokens locked: withdraw pays tokens by transfer with no signature (lines 110-120).
- Ruled out: an ETH exit with more than 2,300 gas: both withdraw (line 115) and adminWithdraw (line 133) use send.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-17: Kept for ETH delivery under the amended EIP-8151, not loss of the signed shortcut.
