---
id: miningpool-49ee8278-entry-by-own-signature-only
format: 2
title: Stakers whose accounts take real code can no longer claim a mining car
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a staker moves its own account to real code; its stake stays withdrawable by a direct
  call.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49ee8278f897c792f4bb95eaaf8f4cbb8f67e472'
  name: MiningPool
  code: verified
  code_url: https://etherscan.io/address/0x49ee8278f897c792f4bb95eaaf8f4cbb8f67e472#code
  copies: 4
  family: ec17abdce0a9cf8f61fce8004d913f48
  upgradeable: 'no'
  admin: '0xd855665c445f46a7a901ba8b1b94492ca8409b0d'
value:
  usd: 12
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell stakers that claiming a mining car needs their own ECDSA signature, before they move their accounts
  to real code.
evidence_level: source
checks:
- id: rec
  source: '0x49ee8278f897c792f4bb95eaaf8f4cbb8f67e472'
  file: MiningPool.sol
  line: 362
  has: require(holder == ecrecover(digest, v, r, s), "invalid-permit");
  says: lock accepts the signature only when it recovers to the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set
  source: '0x49ee8278f897c792f4bb95eaaf8f4cbb8f67e472'
  file: MiningPool.sol
  line: 366
  has: users[holder].freezeTime = block.timestamp;
  says: a valid lock sets the holder's freeze time
  for:
  - evidence-1
  - what
- id: freeze
  source: '0x49ee8278f897c792f4bb95eaaf8f4cbb8f67e472'
  file: MiningPool.sol
  lines:
  - 375
  - 376
  has: require(duration(user.freezeTime)!=duration(),"not allowed now");
  says: a freeze blocks withdrawCapital only on the day of the freeze
  for:
  - what
- id: exit-caller
  source: '0x49ee8278f897c792f4bb95eaaf8f4cbb8f67e472'
  file: MiningPool.sol
  line: 374
  has: User storage user = users[msg.sender];
  says: withdrawCapital acts for the caller, with no signature
  for:
  - justification
  - what
  - whose
- id: exit-pay
  source: '0x49ee8278f897c792f4bb95eaaf8f4cbb8f67e472'
  file: MiningPool.sol
  line: 383
  has: TransferHelper.safeTransfer(address(token),msg.sender,amount);
  says: withdrawCapital pays the caller its whole stake
  for:
  - justification
  - what
- id: core-pool
  call: '0xc6cc46396b566f096ebc27a0b0edbf817f09c02b'
  fn: pool()(address)
  is: '0x49eE8278f897C792f4bb95eaaF8f4cBB8f67E472'
  says: MiningCore's pool is this address
  for:
  - evidence-2
  - what
- id: core-lock
  source: '0xc6cc46396b566f096ebc27a0b0edbf817f09c02b'
  file: MiningCore.sol
  line: 236
  has: pool.lock(msg.sender,address(this),nonce,expiry,allowed,v,r,s);
  says: obtainCar passes the caller's own signature to this pool's lock
  for:
  - action
  - evidence-2
  - what
- id: core-tx
  tx: '0x77875568a1441c6d04f022fc4e8856c43f34ff513115225e1f09cd6eca68c48e'
  to: '0xc6cc46396b566f096ebc27a0b0edbf817f09c02b'
  ok: true
  says: a real obtainCar call to MiningCore succeeded
  for:
  - notes
- id: core-lock-event
  logs: '0x49ee8278f897c792f4bb95eaaf8f4cbb8f67e472'
  topic: '0x625fed9875dada8643f2418b838ae0bc78d9a148a18eee4ee1979ff0f3f5d427'
  from: 12886808
  to: 12886808
  min: 1
  has: 2da054e62e6fc98b40a7296d1e379d276b2e7575
  says: in that transaction this pool emitted Lock for its sender
  for:
  - notes
- id: staked
  call: '0x49ee8278f897c792f4bb95eaaf8f4cbb8f67e472'
  fn: stakeAmount()(uint256)
  is: '1093300000000'
  says: the pool still holds stakes at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-49ee8278, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: lock is the only way to freeze a holder and has no unsigned twin, so a holder with
    code loses that act; this is a migration notice (PQ-16/PQ-21 by the code, not PQ-19, which needs a direct path),
    not a removal; disproof: 0xC6Cc46396b566f096Ebc27a0b0EDbf817F09c02B calls this pool''s lock (tx 0x7787...c48e)
    and reads lockStatus/users, so a party does build on the lock; the notice must say what a migrated holder loses
    there; recoveries-seen: 33 real recoveries by 11 signers (2021) are in t (the card was edited after this answer)'
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MiningPool: lock recovers an EIP-712 signature and requires it to equal the named holder, then sets
    that holder''s freeze time for the day; withdrawCapital pays the caller its stake with no signature. The author
    proposed a removal (the freeze only restricts the holder). The refuter disagreed: MiningCore 0xc6cc...c02b,
    whose pool() is this address, calls pool.lock with the caller''s own signature in obtainCar, and a real obtainCar
    transaction emitted this pool''s Lock event. I agree with the refuter and rewrote the draft myself: a staker
    whose account takes real code can no longer call obtainCar, while its stake stays withdrawable directly. That
    is participation by one''s own signature only: moved from signed-shortcut-lost (PQ-19, no direct twin exists)
    to entry-by-own-signature-only, PQ-21, INFORMATIONAL (was LOW), impact liveness. Fix: stakers claim before migrating.
    On chain obtainCar records only the claim and the freeze: its car transfer line is commented out (MiningCore
    line 237), which the mechanism states. The refuter''s answer is kept as refute-before-edit.json.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lock needs holder == ecrecover with no ERC-1271 (MiningPool.sol:362), obtainCar passes only the caller's signature (MiningCore.sol:236); withdrawCapital pays the stake directly"
  claims: "92128794272f2b316d929f3bf5e769b59bf25238aa7b8053f9481dfdd5b49a9b"
related: []
---

## What happens

This staking pool freezes a staker's withdrawals for the day only on its own ECDSA signature. Its mining contract's obtainCar needs that signed lock, so a staker whose account takes real code can no longer call it. The stake stays withdrawable by a direct call; an EIP-7702 delegation keeps signing.

## Evidence

- [lock](https://etherscan.io/address/0x49ee8278f897c792f4bb95eaaf8f4cbb8f67e472#code) requires the recovered address to be the holder named in the call, then sets its freeze time.
- [obtainCar](https://etherscan.io/address/0xc6cc46396b566f096ebc27a0b0edbf817f09c02b#code) passes the caller's signature to this pool's lock; it has no unsigned path.

## Reviewer notes

### Mechanism

MiningPool.lock (lines 346-369) recovers the EIP-712 signature with ecrecover and requires it to equal the holder named in the call, checks the nonce and expiry, and sets users[holder].freezeTime; no other function sets it, and there is no ERC-1271 path. withdrawCapital (lines 372-390) pays the caller its whole stake with no signature, refusing only on the day of a freeze. MiningCore at 0xc6cc...c02b, whose pool() is this address, calls pool.lock(msg.sender, ...) in obtainCar (line 236) after requiring that the caller is not already locked; the line that would transfer the cars is commented out (line 237), so on chain obtainCar records the claim and the day's freeze. Under EIP-8151 a staker whose account has real code recovers nothing, so lock and obtainCar revert for it; its stake and its withdrawal are untouched. A real call: tx 0x7787...c48e called obtainCar and this pool emitted Lock for its sender.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a signed shortcut beside a direct call (the row's old issue): no function lets a staker lock itself or call obtainCar without its own signature.
- Ruled out: own funds locked: withdrawCapital is a direct call that pays the caller (lines 374, 383), so nothing held is lost.
- Ruled out: a signature checked after others relied on it: lock checks the signature in the same call that applies it.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards the available gas.
- Ruled out: the author's removal: it judged the freeze only a restriction; the refuter showed MiningCore.obtainCar depends on the signed lock, which is a participation step with no unsigned twin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
