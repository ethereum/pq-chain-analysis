---
id: joyso-04f06280-signed-shortcut-lost
format: 2
title: "Joyso users may be unable to receive ETH after migration"
status: confirmed
severity: INFORMATIONAL
justification: "The wait unlocks the balance, but new wallet code must still accept ETH with 2,300 gas."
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
unfixed: no-signature
action: "Warn users to start the 30-day lock early and withdraw ETH before adopting code that needs more than 2,300 gas to receive it."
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
  for: [evidence-2, justification, what, whose, action, notes]
- id: withdraw
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  lines:
  - 225
  - 227
  has: require(getTime() > userLock[msg.sender] && userLock[msg.sender] != 0);
  says: withdraw pays the caller after its lock with no signature
  for: [evidence-2, justification, what, whose, action, notes]
- id: send
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  line: 230
  has: msg.sender.transfer(amount);
  says: ETH leaves withdraw by transfer, which forwards 2,300 gas
  for: [action, evidence-2, what, justification, notes]
- id: adminsend
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  line: 370
  has: user.transfer(amount);
  says: withdrawByAdmin also pays ETH by a 2,300-gas transfer
  for: [action, what, justification, notes]
- id: period
  call: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  fn: lockPeriod()(uint256)
  is: '2592000'
  says: the lock period is 30 days at the block
  for: [what, justification, action, notes]
- id: cap
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  line: 304
  has: require(periodInDays <= 30 && periodInDays >= 1);
  says: the owner can set the lock to 1 to 30 days
  for:
  - what
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Joyso.sol:230 and 370 both use transfer; lockPeriod is 2,592,000 seconds and waiting does not change the payout."
  claims: "debbd1c5ed16778d461af263ffc3d92b02e5f35da29eb8a853dd3bf1b88fddc6"
related: []
---

## What happens

Joyso checks users’ signatures on admin requests. Even a wallet that vouches for a withdrawal signature must receive ETH with 2,300 gas. Calling lockMe and waiting 30 days skips the signature, but the direct payment has the same limit.

## Evidence

- [verify](https://etherscan.io/address/0x04f062809b244e37e7fdc21d9409469c989c2342#code) compares the ECDSA-recovered address with the user, for every admin path.
- [withdraw](https://etherscan.io/address/0x04f062809b244e37e7fdc21d9409469c989c2342#code) pays the caller without a signature after lockMe's period; ETH by a 2,300-gas transfer.

## Reviewer notes

### Mechanism

verify compares the recovered address with the named user (690). The admin withdrawal pays that user with transfer (370). A registered user can call lockMe and withdraw directly after lockPeriod, 2,592,000 seconds at the block. That transfer pays msg.sender (230).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
