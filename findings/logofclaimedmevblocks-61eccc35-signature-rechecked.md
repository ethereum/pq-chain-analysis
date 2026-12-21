---
id: logofclaimedmevblocks-61eccc35-signature-rechecked
format: 2
title: 'MEV block log: a producer moving to real code voids its signed payment'
status: confirmed
severity: CRITICAL
justification: No update path; a pool operator who mined on a producer's signed commitment is not paid.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61eccc35812487311a3102a8c2d88138171050f2'
  name: LogOfClaimedMEVBlocks
  code: verified
  code_url: https://etherscan.io/address/0x61eccc35812487311a3102a8c2d88138171050f2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 180
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
evidence_level: source
checks:
- id: ecr
  source: '0x61eccc35812487311a3102a8c2d88138171050f2'
  file: LogOfClaimedMEVBlocks.sol
  line: 61
  has: == mevProducer) {
  says: the claim proceeds only when the producer's ECDSA signature recovers
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: pay
  source: '0x61eccc35812487311a3102a8c2d88138171050f2'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 62
  - 66
  has: depositedEther[poolOperator] += blockPayment;
  says: a valid claim moves the payment from the producer's deposit to the operator
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: wd
  source: '0x61eccc35812487311a3102a8c2d88138171050f2'
  file: LogOfClaimedMEVBlocks.sol
  line: 36
  has: require(block.timestamp > timestampOfPossibleExit[msg.sender]);
  says: a depositor withdraws without signature once its lock has passed
  for:
  - what
- id: lock
  source: '0x61eccc35812487311a3102a8c2d88138171050f2'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 24
  - 25
  has: timestampOfPossibleExit[msg.sender] = block.timestamp + depositDuration;
  says: a deposit is locked for at least one day
  for:
  - what
- id: noadmin
  selector: '0x61eccc35812487311a3102a8c2d88138171050f2'
  fn: owner()
  absent: true
  says: no owner function
  for:
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x61eccc35812487311a3102a8c2d88138171050f2'
  is: '100000000000000000'
  says: the contract holds 0.1 ETH
  for:
  - evidence-2
  - what
- id: dep
  call: '0x61eccc35812487311a3102a8c2d88138171050f2'
  fn: depositedEther(address)(uint256)
  args:
  - '0xd4df27d68b53b52e8ebb40081b1d773325748d64'
  is: '100000000000000000'
  says: the depositor's 0.1 ETH is still credited in full
  for:
  - evidence-2
  - what
- id: exit
  call: '0x61eccc35812487311a3102a8c2d88138171050f2'
  fn: timestampOfPossibleExit(address)(uint256)
  args:
  - '0xd4df27d68b53b52e8ebb40081b1d773325748d64'
  is: '1614959363'
  says: that lock ended in March 2021
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block's timestamp, after the lock's end
  for:
  - what
- id: deptx
  tx: '0xb1a511fd35a20a103911044bfe6f236476d8166d9a6cf3e6e409d258855d3299'
  to: '0x61eccc35812487311a3102a8c2d88138171050f2'
  ok: true
  says: the deposit transaction
  for:
  - evidence-2
- id: deplog
  logs: '0x61eccc35812487311a3102a8c2d88138171050f2'
  topic: '0xe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c'
  from: 11972677
  to: 11974676
  count: 1
  says: one Deposit in the contract's first 2,000 blocks
  for:
  - evidence-2
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: r-61eccc35, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: refuted
  note: 'disagree: taken-back: the producer can reset its lock to one day (line 25 overwrites) and withdraw without
    signing (lines 32-43), so migrating adds nothing: a migration notice, INFORMATIONAL, not PQ-15 CRITICAL; justification/title:
    the operator''s claim is only good before the exit time (line 88), which the producer controls'
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: LogOfClaimedMEVBlocks: a producer locks ETH; a pool operator mines on the producer''s ECDSA-signed
    payment commitment and submitClaim later recovers that signature and pays from the producer''s deposit (no lock
    check in submitClaim; the lock only delays the producer''s withdrawal). A producer that moves to real code voids
    its commitments at once. PQ-15, CRITICAL: no update path. Dormant, stated on the card: one 0.1 ETH deposit (2021),
    its lock over, no claim ever (reader''s full log scan). Refuter disagreed (taken-back: depositAndLock can reset
    the lock end to one day ahead, then withdraw unsigned). Reader''s resolution: the reset still leaves at least
    a day during which submitClaim pays the operator, who claims right after mining, so without migrating the producer
    cannot void a commitment already mined on; migrating voids it at once. The only producer at the block can already
    withdraw (its lock is over), but anyone can lock again, so the finding stays with its dormancy stated (patterns.md:
    a contract that could be restarted keeps its finding).'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitClaim pays the operator only if plain ecrecover equals mevProducer (line 61); the operator loses and cannot make the producer vouch; no owner or upgrade"
  claims: "7bc5f9a0c3b31513f0f6ffec3777d8a42e59cebf0efb003b0393a13240c7287d"
related: []
---

## What happens

A producer locks ETH; a pool operator mines on its signed commitment and claims payment later. If the producer takes real code first, the claim is skipped. Neither amended rule helps: only the producer's own code could vouch, which the operator cannot force, and warming it changes only the price.

## Evidence

- [submitClaim](https://etherscan.io/address/0x61eccc35812487311a3102a8c2d88138171050f2#code) moves the payment only if the signature recovers the producer; otherwise it does nothing.
- [The only deposit](https://etherscan.io/tx/0xb1a511fd35a20a103911044bfe6f236476d8166d9a6cf3e6e409d258855d3299), 0.1 ETH, is still credited in full.

## Reviewer notes

### Mechanism

depositAndLock (lines 21-30) credits the sender and sets its exit time at least one day ahead. withdrawUpTo (lines 32-43) pays a depositor only after that time, with no signature. submitClaim (lines 45-70), called by the pool operator, hashes the block data and moves blockPayment from the producer's deposit to the operator only when ecrecover of the producer's signature equals mevProducer (line 61); otherwise it returns without effect. The operator mines first and claims later, so a producer whose account takes real code before the claim keeps its deposit and withdraws after the lock. The contract has no owner, admin or upgrade path. At the block: depositedEther(0xd4df27d6) is 0.1 ETH, equal to the contract's balance, so that deposit was never claimed or withdrawn; its lock ended at 1,614,959,363, before the block's 1,794,969,479. The reader's logs over 11,972,677 to 26,438,999 show one Deposit, no Withdraw and no BlockClaimed. Anyone can deposit and lock again, which reopens the path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a producer taking back a commitment before a claim: withdrawUpTo requires the lock to have passed (line 36); calling depositAndLock again can shorten a lock but only to at least one day ahead (lines 24-25), so a lock still runs while the operator claims.
- Ruled out: an ERC-1271 path for a producer with code: submitClaim has none (line 61).
- Ruled out: the existing deposit: its lock has expired, so that producer can already withdraw without signing; nothing relies on it today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
