---
id: market-7cd3ab83-signed-shortcut-lost
format: 2
title: gOHM market's signed borrow and withdraw stop for accounts with real code
status: candidate
severity: INFORMATIONAL
justification: Only a borrower who moves to real code loses the signed path; direct withdraw stays open, nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7cd3ab8354289bef52c84c2bf0a54e3608e66b37'
  name: Market
  code: verified
  code_url: https://etherscan.io/address/0x7cd3ab8354289bef52c84c2bf0a54e3608e66b37#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell borrowers who move their accounts to real code to withdraw directly, as signed on-behalf calls stop
  working for them.
evidence_level: source
checks:
- id: recover-borrow
  source: '0x7cd3ab8354289bef52c84c2bf0a54e3608e66b37'
  file: Market.sol
  lines:
  - 461
  - 462
  has: borrowInternal(from, msg.sender, amount);
  says: borrowOnBehalf requires the recovered address to equal the borrower, then borrows for it to the caller
  for:
  - evidence-2
  - what
- id: recover-withdraw
  source: '0x7cd3ab8354289bef52c84c2bf0a54e3608e66b37'
  file: Market.sol
  lines:
  - 526
  - 527
  has: withdrawInternal(from, msg.sender, amount);
  says: withdrawOnBehalf requires the recovered address to equal the borrower, then pays the caller from the borrower's
    escrow
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-withdraw
  source: '0x7cd3ab8354289bef52c84c2bf0a54e3608e66b37'
  file: Market.sol
  lines:
  - 486
  - 488
  has: withdrawInternal(msg.sender, msg.sender, amount);
  says: withdraw lets a borrower withdraw its own collateral by a direct call, without a signature
  for:
  - action
  - justification
  - what
- id: escrow-pay
  source: '0x7cd3ab8354289bef52c84c2bf0a54e3608e66b37'
  file: Market.sol
  lines:
  - 477
  - 478
  has: escrow.pay(to, amount);
  says: collateral is paid out of the borrower's own escrow
  for:
  - whose
- id: pause-guard
  source: '0x7cd3ab8354289bef52c84c2bf0a54e3608e66b37'
  file: Market.sol
  line: 403
  has: require(!borrowPaused, "Borrowing is paused");
  says: every borrow, signed or direct, stops while borrowPaused is set
  for:
  - evidence-2
  - what
- id: unpause-gov
  source: '0x7cd3ab8354289bef52c84c2bf0a54e3608e66b37'
  file: Market.sol
  lines:
  - 228
  - 229
  has: require(msg.sender == gov, "Only governance can unpause");
  says: only gov can unpause borrowing
  for:
  - evidence-2
  - what
- id: paused
  call: '0x7cd3ab8354289bef52c84c2bf0a54e3608e66b37'
  fn: borrowPaused()(bool)
  args: []
  is: 'true'
  says: borrowing is paused at the block
  for:
  - evidence-2
  - what
- id: gov
  call: '0x7cd3ab8354289bef52c84c2bf0a54e3608e66b37'
  fn: gov()(address)
  args: []
  is: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  says: gov is this timelock at the block
  for:
  - what
- id: gov-code
  code: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  is: contract
  says: gov is a contract
  for:
  - what
- id: gov-delay
  call: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  fn: delay()(uint256)
  args: []
  is: '172800'
  says: gov is a timelock with a two-day delay
  for:
  - what
- id: total-debt
  call: '0x7cd3ab8354289bef52c84c2bf0a54e3608e66b37'
  fn: totalDebt()(uint256)
  args: []
  is: '0'
  says: nobody owes DOLA in this market at the block
  for:
  - whose
- id: collateral
  call: '0x7cd3ab8354289bef52c84c2bf0a54e3608e66b37'
  fn: collateral()(address)
  args: []
  is: '0x0ab87046fbb341d058f17cbc4c1133f25a20a52f'
  says: the market's collateral is this token
  for:
  - what
- id: collateral-symbol
  call: '0x0ab87046fbb341d058f17cbc4c1133f25a20a52f'
  fn: symbol()(string)
  args: []
  is: gOHM
  says: the collateral token is gOHM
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
- who: r-7cd3ab83, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: FiRM gOHM market''s borrowOnBehalf and withdrawOnBehalf are ECDSA only, no
    ERC-1271 path; direct withdraw stays. Signed withdraw live; signed borrow dormant (borrowPaused true, only the
    gov timelock can lift it). LOW to INFORMATIONAL, candidate; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed calls ECDSA only, no 1271, withdraw direct; step 6: withdraw live, borrow dormant (borrowPaused true, gov timelock can lift), as stated"
  claims: "38fc6ac704e57f6e0f2aabd1ebb5527651b605965bdd746b6bd70186361f0473"
related: []
---

## What happens

This gOHM market lets another caller borrow or withdraw for a borrower holding the borrower's ECDSA signature. A borrower whose account takes real code can no longer sign; an EIP-7702 delegation keeps working, and direct withdraw stays open. Borrowing is paused; only governance can resume it.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0x7cd3ab8354289bef52c84c2bf0a54e3608e66b37#code) accepts only an ECDSA signature that recovers to the borrower, and pays the caller.
- [borrowOnBehalf](https://etherscan.io/address/0x7cd3ab8354289bef52c84c2bf0a54e3608e66b37#code) checks the same signature, but borrowing is paused at the block and only governance can unpause it.

## Reviewer notes

### Mechanism

borrowOnBehalf (lines 435-463) and withdrawOnBehalf (lines 500-528) build an EIP-712 digest over the caller, from, amount, nonces[from]++ and deadline, recover it with ecrecover and require the result to equal from; the borrowed DOLA or the withdrawn gOHM goes to msg.sender. There is no ERC-1271 branch. borrow (line 421) and withdraw (line 486) do the same act for msg.sender without a signature. Guards at the block: the signed borrow is dormant: borrowInternal requires !borrowPaused (line 403), borrowPaused is true, and only gov can unpause (lines 225-231); gov is a timelock contract with a two-day delay (nonce 1). The signed withdraw is open: withdrawInternal (lines 473-480) checks the withdrawal limit and the DBR deficit, with no pause flag; each signature also needs a deadline and the current per-user nonce, which invalidateNonce lets a user burn. Deposits are open (lines 291-298). Collateral sits in per-user escrows, so the market holds nothing itself; totalDebt is 0 at the block. No upgrade path; gov can change settings.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for borrowers with real code: none in either on-behalf function (lines 435-528).
- Ruled out: a closed signed path: the signed withdraw has no pause flag (lines 473-480), so it is open at the block; the signed borrow is paused, but gov (timelock 0x926df14a23be491164dcf93f4c468a50ef659d5b) can unpause it with pauseBorrows(false).
- Ruled out: a failure under EIP-8151 alone: the recovery forwards all gas and nothing breaks unless the borrower migrates.
- Ruled out: the same source runs at other FiRM markets with their own state, not proxies of this one: 0x63df5e23db45a2066508318f172ba45b9cd37035 (WETH, filed) and 0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8 (CRV).

### Questions

- Do any escrows of this market hold gOHM at block 26,438,999? Only the market's Deposit and Withdraw logs show which borrowers have escrows; totalDebt is 0 and borrowing is paused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
