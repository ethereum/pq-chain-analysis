---
id: exchange-2a0c0dbe-signed-shortcut-lost
format: 2
title: IDEX v1 users with real code lose signed trades; ETH exits by 2,300-gas send
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a user who moves its own account to real code.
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
action: Tell users to withdraw ETH before moving to real code, or to make sure the new code accepts a 2,300-gas
  transfer.
evidence_level: source
checks:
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
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the holder sends withdraw itself, with no signature, after the admin-set wait (withdraw, setter, cap); its own code runs first or it warms itself, so the 2,300-gas send to it (send) does not lock under the owner's #3455 ruling. The signed paths are admin-sent shortcuts."
related: []
---

## What happens

IDEX v1 settles admin-sent trades and withdrawals on users' ECDSA signatures. A user with real code loses them; EIP-7702 delegations still work. Tokens leave by direct withdraw after an admin-set wait (240 blocks, max 1,000,000). ETH leaves only by a 2,300-gas send; code refusing it locks the ETH.

## Evidence

- [trade](https://etherscan.io/address/0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208#code) requires the maker's and taker's recovered ECDSA signatures.
- [withdraw](https://etherscan.io/address/0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208#code) pays the caller without a signature after the idle wait; ETH by a 2,300-gas send.

## Reviewer notes

### Mechanism

trade (Exchange.sol 145-183, onlyAdmin) recovers the maker's order signature and the taker's trade signature with ecrecover and requires each to equal the named address (lines 164, 166). adminWithdraw (122-143, onlyAdmin) requires the recovered signer to equal the user (line 126) and pays ETH by user.send (line 133). Under EIP-8151 a user whose account has real code recovers nothing, so neither path accepts it. withdraw (110-120) needs no signature: it pays msg.sender once inactivityReleasePeriod blocks have passed since its last activity. That period is an admin setting (setInactivityReleasePeriod, lines 72-74), 240 at the block and at most 1,000,000 by the code. ETH leaves withdraw by msg.sender.send (line 115), 2,300 gas, so a user whose new code cannot accept such a transfer cannot get its ETH out; tokens leave by transfer and are not affected.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for users with code: trade and adminWithdraw compare ecrecover directly (lines 126, 164, 166).
- Ruled out: tokens locked: withdraw pays tokens by transfer with no signature (lines 110-120).
- Ruled out: an ETH exit with more than 2,300 gas: both withdraw (line 115) and adminWithdraw (line 133) use send.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3673: moved to fixed/ under the owner's 2,300-gas ruling (#3455): the holder sends its own exit.
