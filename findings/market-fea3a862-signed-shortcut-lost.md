---
id: market-fea3a862-signed-shortcut-lost
format: 2
title: Depositors whose accounts take real code lose signed withdrawals here
status: confirmed
severity: INFORMATIONAL
justification: Signed withdrawals and borrows stop for a depositor with real code; direct withdrawals stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  name: Market
  code: verified
  code_url: https://etherscan.io/address/0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1#code
  copies: 5
  family: ef3e77071ba0e20d9d17584d7bd1f435
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving an account to real code, depositors should withdraw by calling withdraw themselves, not by
  signed request.
evidence_level: source
checks:
- id: withdraw-sig
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  line: 530
  has: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER");
  says: withdrawOnBehalf accepts only an ECDSA signature that recovers to the depositor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: borrow-sig
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  lines:
  - 456
  - 457
  has: borrowInternal(from, msg.sender, amount);
  says: borrowOnBehalf borrows for the depositor once the recovered address equals it
  for:
  - justification
  - what
- id: withdraw-direct
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  lines:
  - 481
  - 482
  has: withdrawInternal(msg.sender, msg.sender, amount);
  says: withdraw pays the caller from its own escrow without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdrawmax-direct
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  lines:
  - 490
  - 491
  has: withdrawInternal(msg.sender, msg.sender, getWithdrawalLimitInternal(msg.sender));
  says: withdrawMax is the direct form of withdrawMaxOnBehalf
  for:
  - justification
- id: borrow-direct
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  lines:
  - 416
  - 417
  has: borrowInternal(msg.sender, msg.sender, amount);
  says: borrow is the direct form of borrowOnBehalf
  for:
  - notes
- id: escrow-user
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  line: 256
  has: escrow.initialize(collateral, user);
  says: each user's collateral sits in an escrow whose beneficiary is that user
  for:
  - what
  - whose
- id: paused-guard
  source: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  file: src/Market.sol
  line: 398
  has: require(!borrowPaused, "Borrowing is paused");
  says: every borrow, signed or direct, requires borrowing not to be paused
  for:
  - what
- id: paused
  call: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  fn: borrowPaused()(bool)
  is: true
  says: borrowing is paused at the block
  for:
  - evidence-2
  - what
- id: debt
  call: '0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1'
  fn: totalDebt()(uint256)
  is: 0
  says: the market has no outstanding debt at the block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fea3a862, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-55, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A FiRM market (verified): withdrawOnBehalf and borrowOnBehalf accept only an ECDSA signature
    from the depositor, with no ERC-1271 call; withdraw and withdrawMax stay open by direct call, so nothing is
    locked. Borrowing is paused at the block. A PQ-19 migration notice, INFORMATIONAL (was LOW). Correction after
    the card check: the justification no longer says direct borrows stay open, because the borrow controller refuses
    a contract caller that is not tx.origin; it now names only direct withdrawals. The refuter had agreed with the
    earlier draft.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf/borrowOnBehalf/withdrawMaxOnBehalf require ecrecover == from (Market.sol:456,530,571); withdraw/withdrawMax/borrow use msg.sender (416-492); node: paused, totalDebt 0"
  claims: "eecbb86826b786ff7cdb02c70d74c1b18e9ac5c2b4da2adb832fe97422347427"
related: []
---

## What happens

This market lets a relayer withdraw a depositor's collateral, or borrow for it, with the depositor's ECDSA signature. A depositor whose account takes real code loses that signed route but can still withdraw directly; an EIP-7702 delegation keeps working. Borrowing is paused and no debt is open.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1#code) accepts only an ECDSA signature whose recovered address is the depositor; withdraw needs none.
- The [market](https://etherscan.io/address/0xfea3a862ee4b3f9b6015581d6d2d25af816c54f1#readContract) reports borrowing paused and zero total debt.

## Reviewer notes

### Mechanism

borrowOnBehalf (lines 430-459), withdrawOnBehalf (504-533) and withdrawMaxOnBehalf (546-574) build an EIP-712 digest over the caller, the depositor (from), the amount, nonces[from] and a deadline, call ecrecover and require the result to equal from (lines 456, 530, 571), then borrow or withdraw for from and pay msg.sender. The same acts are open to the depositor by direct call: borrow (416-418), withdraw (481-483) and withdrawMax (490-492), which use msg.sender. Escrows are created per user with the user as beneficiary (line 256). Under EIP-8151, ecrecover returns nothing for an account with real code, so the signed routes fail for such a depositor; the direct calls are unchanged. borrowInternal requires !borrowPaused (line 398); borrowPaused is true and totalDebt is 0 at the block; gov can unpause (lines 220-227).

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for depositors with code: the three signed functions compare the recovered address with from only (lines 456, 530, 571).
- Ruled out: a fixed gas amount: the recovery uses Solidity's built-in ecrecover, which forwards the available gas; the scan records no constant gas for the recovery.
- Ruled out: a rated issue: nothing is locked, because withdraw and withdrawMax pay the caller its own collateral without a signature (lines 481-492).
- Ruled out: direct borrowing by an account with real code also passes the borrow controller at 0xeebea1ed06eeb120cbf72fad195683746b5a5245 (line 400), whose rules were not read; borrowing is paused at the block, so the card does not claim direct borrowing stays open for such accounts.
- Ruled out: copies: the row counts 5 addresses with this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
