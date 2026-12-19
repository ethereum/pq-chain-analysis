---
id: joyso-04f06280-signed-shortcut-lost
format: 2
title: Joyso users with real code lose signed orders; ETH exits by 2,300-gas transfer
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a user who moves its own account to real code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  name: Joyso
  code: verified
  code_url: https://etherscan.io/address/0x04f062809b244e37e7fdc21d9409469c989c2342#code
  copies: 2
  family: 2691ffa8a72fca5216f1479b07389497
  upgradeable: 'no'
  admin: '0x3a6386e7701bf9c0d5b983d5e0bcec78331749d9'
value:
  usd: 150192
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: funds-locked
action: Tell users to withdraw ETH before moving to real code, or to make sure the new code accepts a 2,300-gas
  transfer.
evidence_level: source
checks:
- id: verify
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  line: 690
  has: v, r, s) == sender;
  says: verify requires the recovered ECDSA address to equal the named user
  for:
  - evidence-1
  - justification
  - what
- id: adminw
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  lines:
  - 328
  - 343
  has: verify(
  says: withdrawByAdmin_Unau requires the user's signature
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  lines:
  - 381
  - 397
  has: verify(
  says: matchByAdmin_TwH36 requires the user's order signature
  for:
  - evidence-1
  - justification
  - what
- id: lockme
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  lines:
  - 247
  - 249
  has: userLock[msg.sender] = getTime() + lockPeriod;
  says: a user locks itself by its own call
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: withdraw
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  lines:
  - 225
  - 227
  has: require(getTime() > userLock[msg.sender] && userLock[msg.sender] != 0);
  says: withdraw pays the caller after its lock with no signature
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: send
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  line: 230
  has: msg.sender.transfer(amount);
  says: ETH leaves withdraw by transfer, which forwards 2,300 gas
  for:
  - action
  - evidence-2
  - what
- id: adminsend
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  line: 370
  has: user.transfer(amount);
  says: withdrawByAdmin also pays ETH by a 2,300-gas transfer
  for:
  - action
  - what
- id: period
  call: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  fn: lockPeriod()(uint256)
  is: '2592000'
  says: the lock period is 30 days at the block
  for:
  - what
- id: cap
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  line: 304
  has: require(periodInDays <= 30 && periodInDays >= 1);
  says: the owner can set the lock to 1 to 30 days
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
- who: r-04f06280, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Joyso: every admin path needs the user''s signature, but the user can lockMe and withdraw after
    the 30-day lock; both ETH exits use transfer (2,300 gas), so impact is funds-locked for code that refuses it.
    Re-rated MEDIUM to INFORMATIONAL, PQ-19. Refuter agreed with no objection.'
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the user sends lockMe and withdraw itself after the 30-day lock (no signature), so its code runs first and warms it for the 2,300-gas transfer; the admin-submitted signed withdrawal is vouched by the user's wallet when the admin calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the user sends lockMe and withdraw itself after the 30-day lock (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "2a35afd5d5869b4086d847515f9c842eec23fca263e3c48df9e8feefb590e60c"
related: []
---

## What happens

Joyso settles admin-sent orders and withdrawals on users' ECDSA signatures. A user with real code loses them; EIP-7702 delegations still work. Tokens leave by direct lockMe then withdraw after a 30-day lock. ETH leaves only by a 2,300-gas transfer; code refusing it locks the ETH.

## Evidence

- [verify](https://etherscan.io/address/0x04f062809b244e37e7fdc21d9409469c989c2342#code) compares the ECDSA-recovered address with the user, for every admin path.
- [withdraw](https://etherscan.io/address/0x04f062809b244e37e7fdc21d9409469c989c2342#code) pays the caller without a signature after lockMe's period; ETH by a 2,300-gas transfer.

## Reviewer notes

### Mechanism

verify (Joyso.sol 689-691) requires ecrecover of the prefixed hash to equal the named user. withdrawByAdmin_Unau (328-373), matchByAdmin_TwH36, matchTokenOrderByAdmin_k44j, cancelByAdmin and migrateByAdmin_DQV (all onlyAdmin) call verify for each user. Under EIP-8151 a user whose account has real code recovers nothing, so none of these accepts it. lockMe (247-251) lets a registered user set its own lock; withdraw (225-240) then pays msg.sender once the lock time has passed, with no signature. lockPeriod is 2,592,000 s (30 days) at the block; the owner can set 1 to 30 days (changeLockPeriod, 303-306). ETH leaves withdraw by msg.sender.transfer (line 230) and withdrawByAdmin by user.transfer (line 370), each 2,300 gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for users with code: verify compares ecrecover directly (line 690).
- Ruled out: tokens locked: withdraw pays tokens by transfer with no signature (lines 225-240).
- Ruled out: an ETH exit with more than 2,300 gas: withdraw (230) and withdrawByAdmin_Unau (370) use transfer; migrateByAdmin_DQV needs the user's signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
