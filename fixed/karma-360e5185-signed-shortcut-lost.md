---
id: karma-360e5185-signed-shortcut-lost
format: 2
title: Karma's signed sign-ups stop if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the moderator can still add users directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x360e51857242661de8f3ec4e6c684b45b3c0de87'
  name: Karma
  code: verified
  code_url: https://etherscan.io/address/0x360e51857242661de8f3ec4e6c684b45b3c0de87#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa2ad299d848a5cbd660725912c7d13835ebd708c'
value:
  usd: 168
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the owner account takes real code, add users with createUser as moderator, or move ownership to a
  key that stays an ordinary account.
evidence_level: source
checks:
- id: reg
  source: '0x360e51857242661de8f3ec4e6c684b45b3c0de87'
  file: Karma.sol
  line: 225
  has: require(recover(keccak256(msg.sender, _username, _endowment), _sig) == owner);
  says: register accepts a sign-up only when the signature recovers the owner
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x360e51857242661de8f3ec4e6c684b45b3c0de87'
  file: Karma.sol
  line: 330
  has: return ecrecover(hash, v, r, s);
  says: the signature is checked with ecrecover alone
  for:
  - evidence-1
  - what
- id: create
  source: '0x360e51857242661de8f3ec4e6c684b45b3c0de87'
  file: Karma.sol
  lines:
  - 198
  - 200
  has: function createUser(address _addr, bytes20 _username, uint64 _amount) public onlyMod {
  says: the moderator creates a user directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: xfer
  source: '0x360e51857242661de8f3ec4e6c684b45b3c0de87'
  file: Karma.sol
  lines:
  - 54
  - 58
  has: owner = newOwner;
  says: the owner can hand ownership to another address
  for:
  - action
- id: dividend
  source: '0x360e51857242661de8f3ec4e6c684b45b3c0de87'
  file: Karma.sol
  line: 183
  has: dividend = this.balance / existingUsers;
  says: each period's dividend is the contract's ETH divided among its users
  for:
  - what
  - whose
- id: withdraw
  source: '0x360e51857242661de8f3ec4e6c684b45b3c0de87'
  file: Karma.sol
  lines:
  - 230
  - 237
  has: msg.sender.transfer(dividend);
  says: a registered user withdraws its dividend by its own call
  for:
  - what
  - whose
- id: owner
  call: '0x360e51857242661de8f3ec4e6c684b45b3c0de87'
  fn: owner()(address)
  is: '0xa2ad299d848a5cbd660725912c7d13835ebd708c'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: mod
  call: '0x360e51857242661de8f3ec4e6c684b45b3c0de87'
  fn: moderator()(address)
  is: '0xa2ad299d848a5cbd660725912c7d13835ebd708c'
  says: the moderator is the same account as the owner
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0xa2ad299d848a5cbd660725912c7d13835ebd708c'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0xa2ad299d848a5cbd660725912c7d13835ebd708c'
  is: 9
  says: the owner key has sent transactions, so it is live
  for:
  - action
- id: users
  call: '0x360e51857242661de8f3ec4e6c684b45b3c0de87'
  fn: numUsers()(uint64)
  is: 7
  says: the contract counts 7 users
  for:
  - what
- id: regtx
  tx: '0x2336544399ffec01ae6d4b2ac93435004b6c3793a0429d5fc314c9cd70d5efa3'
  to: '0x360e51857242661de8f3ec4e6c684b45b3c0de87'
  ok: true
  says: a register call to this contract succeeded
  for:
  - evidence-2
- id: period
  source: '0x360e51857242661de8f3ec4e6c684b45b3c0de87'
  file: Karma.sol
  line: 175
  has: function newPeriod() public onlyOwner {
  says: a period ends, and the dividend is set, only when the owner calls newPeriod
  for:
  - what
- id: epoch
  call: '0x360e51857242661de8f3ec4e6c684b45b3c0de87'
  fn: epoch()(uint256)
  is: 1731913055
  says: the last period ended at 2024-11-18
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-360e5185, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: Karma does not pay monthly: a period ends only when the owner calls newPeriod; the last
    one was 2024-11-18 (currentPeriod 4, 3 periods since 2018), and the 0.093 ETH held is the 7 users'' unclaimed
    share of that period. The card should state that payouts are dormant until the owner ends a period. (the card
    was edited after this answer)'
- who: reader-39, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Karma (verified): register accepts a sign-up only when the signature recovers the owner (ecrecover
    alone); the moderator, the same live account, can still add users with createUser. Refuter objected that payouts
    are not monthly: corrected by the reader to ''when the owner ends a period'' (newPeriod is onlyOwner, line 175),
    last ended 2024-11-18 (epoch read), with checks added. PQ-19, INFORMATIONAL.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Karma (verified): register accepts a sign-up only when the signature recovers the owner (ecrecover alone); the moderator, the same live account, can still add users with createUser. Refuter objecte..."
  claims: "5c3880d31374b48f017165aebdc7012d1428a15f819f0e5846440acf8206f4b1"
- who: "skylenet:T-01a260d3-9ae5-755b-8608-cd8613e294f0, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Karma: register needs the owner's ECDSA and createUser is the moderator's direct path; the owner and moderator are one live EOA, with 7 users and 0.093 ETH."
  claims: "5c3880d31374b48f017165aebdc7012d1428a15f819f0e5846440acf8206f4b1"
related: []
---

## What happens

Karma shares its ETH among 7 users when the owner ends a period, last in November 2024. Users register with the owner's ECDSA signature. If the owner's account takes real code, that stops; an EIP-7702 delegation keeps working. The moderator, now the same account, can still add users directly.

## Evidence

- [register](https://etherscan.io/address/0x360e51857242661de8f3ec4e6c684b45b3c0de87#code) takes a sign-up only if the signature recovers the owner; createUser adds a user with no signature.
- [A sign-up through register](https://etherscan.io/tx/0x2336544399ffec01ae6d4b2ac93435004b6c3793a0429d5fc314c9cd70d5efa3) succeeded in 2018.

## Reviewer notes

### Mechanism

register (Karma.sol line 225) recovers keccak256(msg.sender, username, endowment) with ECDSA (recover, lines 304-332, plain ecrecover, no ERC-1271) and requires the result to equal the stored owner, then calls newUser. createUser (lines 198-200), onlyMod, calls the same newUser with no signature. At block 26,438,999 owner and moderator are both 0xa2ad299d848a5cbd660725912c7d13835ebd708c, an account with no code and nonce 9. The owner can replace itself (transferOwnership, lines 54-58) and the moderator (setMod, lines 170-172). register has no pause, cap or window: the path is open at the block. The contract has 7 users, holds about 0.093 ETH, and its last period started on 2024-11-18 (epoch, set to now by newPeriod, line 189). Users withdraw their dividend by their own call (lines 230-237), with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (plain ecrecover, line 330), and nobody holds a signature the contract checks later; the signature is checked in the same call that uses it.
- Ruled out: a closed path: register has no flag or window, and the owner is an account with no code and nonce 9 at the block, so it can still sign.
- Ruled out: an ERC-1271 path for an owner with code: recover (lines 304-332) has none.
- Ruled out: project: the source names no team (no author or copyright line), so it is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
