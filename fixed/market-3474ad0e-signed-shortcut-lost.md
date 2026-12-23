---
id: market-3474ad0e-signed-shortcut-lost
format: 2
title: Relayed borrow and withdraw stop for borrowers that take real code
status: confirmed
severity: INFORMATIONAL
justification: Relayed calls need the borrower's signature and code accounts are refused, so a migrated borrower
  can only withdraw.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  name: Market
  code: verified
  code_url: https://etherscan.io/address/0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 106
impact: liveness
action: Allowlist migrated borrowers in the borrow controller, or keep the borrower's account free of real code;
  withdrawals stay open.
evidence_level: source
checks:
- id: collateral
  call: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  fn: collateral()(address)
  is: '0x62B9c7356A2Dc64a1969e19C23e4f579F9810Aa7'
  says: the market's collateral token is the cvxCRV token read below
  for:
  - what
- id: cvxcrv
  call: '0x62b9c7356a2dc64a1969e19c23e4f579f9810aa7'
  fn: symbol()(string)
  is: cvxCRV
  says: the collateral token calls itself cvxCRV
  for:
  - what
- id: dola
  source: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  file: src/Market.sol
  line: 45
  has: IERC20(0x865377367054516e17014CcdED1e7d814EDC9ce4)
  says: the token the market lends is fixed in its code
  for:
  - what
- id: dola-symbol
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: symbol()(string)
  is: DOLA
  says: the token the market lends calls itself DOLA
  for:
  - what
- id: borrow-sig
  source: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  file: src/Market.sol
  lines:
  - 435
  - 461
  has: address recoveredAddress = ecrecover(
  says: the relayed borrow recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: borrow-match
  source: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  file: src/Market.sol
  line: 461
  has: recoveredAddress != address(0) && recoveredAddress == from
  says: the relayed borrow requires the recovered address to be the borrower
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-sig
  source: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  file: src/Market.sol
  lines:
  - 500
  - 526
  has: address recoveredAddress = ecrecover(
  says: the relayed withdraw recovers the signer with the ecrecover precompile
  for:
  - evidence-2
  - what
- id: withdraw-match
  source: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  file: src/Market.sol
  line: 526
  has: recoveredAddress != address(0) && recoveredAddress == from
  says: the relayed withdraw requires the recovered address to be the borrower
  for:
  - evidence-2
  - justification
  - what
- id: direct-borrow
  source: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  file: src/Market.sol
  lines:
  - 421
  - 423
  has: borrowInternal(msg.sender, msg.sender, amount);
  says: borrow lends to and debts the caller, with no signature
  for:
  - notes
- id: direct-withdraw
  source: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  file: src/Market.sol
  lines:
  - 486
  - 488
  has: withdrawInternal(msg.sender, msg.sender, amount);
  says: withdraw pays the caller its own collateral, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-paused
  call: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  fn: borrowPaused()(bool)
  is: false
  says: 'guard: borrowing is not paused, so the signed borrow path is open'
  for:
  - what
- id: guard-controller
  call: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  fn: borrowController()(address)
  is: '0x01ECA33e20a4c379Bd8A5361f896A7dd2bAE4ce8'
  says: 'guard: a borrow controller checks every borrow, the signed one included'
  for:
  - what
- id: guard-limit
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: availableBorrowLimit(address)(uint256)
  args:
  - '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  is: '500000000000000000000000'
  says: 'guard: this market''s daily borrow limit is unused and open'
  for:
  - notes
- id: guard-stale
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: isPriceStale(address)(bool)
  args:
  - '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  is: false
  says: 'guard: the collateral price feed is fresh, so the controller does not deny'
  for:
  - notes
- id: guard-dbr
  call: '0xad038eb671c44b853887a7e32528fab35dc5d710'
  fn: markets(address)(bool)
  args:
  - '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  is: true
  says: 'guard: the market is registered in the DBR, so its borrow hook runs'
  for:
  - notes
- id: guard-liquidity
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  is: '434817890516850135807646'
  says: 'guard: the market holds DOLA to lend'
  for:
  - what
- id: guard-debt
  call: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  fn: totalDebt()(uint256)
  is: '95152647623815752579634'
  says: 'guard: the market has outstanding debt, so borrowers use it'
  for:
  - notes
- id: guard-factor
  call: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  fn: collateralFactorBps()(uint256)
  is: 4800
  says: 'guard: the collateral factor is set, so borrowers have credit lines'
  for:
  - notes
- id: guard-escrow
  call: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  fn: escrowImplementation()(address)
  is: '0x2F32a5E5E000d1a7257090DF260fC08F0Bab2125'
  says: 'guard: the escrow implementation every borrower''s escrow runs is set'
  for:
  - notes
- id: guard-deadline
  source: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  file: src/Market.sol
  line: 436
  has: require(deadline >= block.timestamp
  says: 'guard: a relayed call expires at its deadline; a new signature sets a new one'
  for:
  - notes
- id: guard-credit
  source: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  file: src/Market.sol
  lines:
  - 407
  - 409
  has: require(credit >= debts[borrower]
  says: 'guard: a borrow needs credit from the borrower''s escrow; the direct borrow has the same'
  for:
  - notes
- id: guard-wlimit
  source: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  file: src/Market.sol
  lines:
  - 473
  - 476
  has: require(limit >= amount
  says: 'guard: a withdrawal needs a free limit; the direct withdraw has the same guard'
  for:
  - notes
- id: guard-deficit
  source: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  file: src/Market.sol
  line: 476
  has: require(dbr.deficitOf(from) == 0
  says: 'guard: a withdrawal needs no DBR deficit; the direct withdraw has the same guard'
  for:
  - notes
- id: escrow-user
  source: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  file: src/Market.sol
  lines:
  - 258
  - 263
  has: escrow.initialize(collateral, user);
  says: each borrower's collateral sits in an escrow created for that user
  for:
  - what
- id: eip7702
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the pinned change still recovers an account that holds an EIP-7702 delegation
  for:
  - evidence-3
  - what
- id: controller-denies
  call: '0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a'
  fn: borrow(uint256)()
  args:
  - 1
  from: '0xcA11bde05977b3631167028862bE2a173976CA11'
  reverts_with: Denied by borrow controller
  says: a caller with code is refused by the borrow controller, so a migrated borrower cannot borrow directly
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3474ad0e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/justification/evidence-3: direct borrow does not stay open for an account with real code;
    the borrow controller refuses a caller with code that is not on its allowlist (borrow(3000 DOLA) from Multicall3
    reverts ''Denied by borrow controller'', contractAllowlist false), so only direct withdraw stays open and the
    card should say so.; action: telling borrowers to call borrow directly only works before they migrate; the team
    must also allowlist migrated accounts in the borrow controller, which '
- who: reader-67, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Market''s relayed borrowOnBehalf and withdrawOnBehalf need the borrower''s ECDSA signature; a
    borrower whose account takes real code loses those calls. The refuter objected that the direct borrow does not
    stay open: a caller with code is refused by the borrow controller (''Denied by borrow controller'' from Multicall3
    at the block), and I confirmed that and added it as a check, so the card now says a migrated borrower can still
    withdraw but cannot borrow, and its action is to allowlist migrated borrowers in the controller (or keep the
    account free of real code). Re-rated LOW to INFORMATIONAL (migration notice, PQ-19); the path is live (not paused,
    price fresh, DOLA liquidity). Checked with verify_card.py (accept) after the correction.'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: borrowOnBehalf/withdrawOnBehalf recover with ecrecover against the borrower; borrow from a caller with code reverts Denied by borrow controller while withdraw pays the caller unsigned; path live, not paused"
  claims: "0fb6d8e5c7de724cf84e821e043145b0b707d0d1b1fc77d06f45b7d8d70c337a"
related: []
---

## What happens

The cvxCRV market lends DOLA; a borrower can sign so another address borrows or withdraws for it. Borrowing is not paused, so the signed path is open. A borrower with real code loses the relayed calls and cannot borrow directly either (the controller refuses code); a direct withdraw still works.

## Evidence

- [borrowOnBehalf](https://etherscan.io/address/0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a#code) recovers the signer with ecrecover and requires it to equal the borrower (lines 435-461).
- [withdrawOnBehalf](https://etherscan.io/address/0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a#code) does the same for the borrower's collateral, which it pays to the caller (lines 500-526).
- [borrow](https://etherscan.io/address/0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a#code) from a caller with code reverts 'Denied by borrow controller' at the block, while [withdraw](https://etherscan.io/address/0x3474ad0e3a9775c9f68b415a7a9880b0cab9397a#code) pays the caller with no signature (lines 486-488); an EIP-7702 delegation still signs.

## Reviewer notes

### Mechanism

borrowOnBehalf (lines 435-464) hashes a BorrowOnBehalf message over msg.sender, from, amount, nonces[from]++ and the deadline, recovers the signer with ecrecover and requires the result to equal from, then calls borrowInternal(from, msg.sender, amount). withdrawOnBehalf (lines 500-529) does the same and calls withdrawInternal(from, msg.sender, amount). borrowInternal (402-414) checks borrowPaused, the borrow controller, the credit limit of from's escrow and the DBR hook, then sends DOLA to the caller. withdrawInternal (473-480) checks from's withdrawal limit and that dbr.deficitOf(from) is 0, then has from's escrow pay the caller. borrow (421-423) and withdraw (486-488) pass msg.sender as both from and to, so the same acts stay open to the account itself without a signature. State at the block: borrowPaused false; totalDebt 95,152 DOLA; the market holds 434,817 DOLA; borrowController 0x01ECA33e20a4c379Bd8A5361f896A7dd2bAE4ce8 has its full 500,000 DOLA daily limit for this market, the collateral price is fresh and the market is registered in the DBR. The other guards (credit limit, withdrawal limit, DBR deficit, deadline) are per call or per user and apply equally to the direct calls, so the signed path is open, not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not a signature another party checks later: each signature is verified in the same call that uses it, so no third party relies on it (not the signature-rechecked pattern).
- Ruled out: Not an exit that only a signature opens: the borrower's own borrow and withdraw calls reach the same acts with no signature (not the own-signature-only-exit pattern).
- Ruled out: Not a fixed gas amount: the source gives ecrecover no gas cap, so nothing fails for everyone on activation day.
- Ruled out: Not closed or dormant: borrowPaused is false, the borrow controller's daily limit for this market is unused, the price is fresh, the market is a registered DBR market, it holds DOLA and its escrow implementation is set.
- Ruled out: The address is in use, not an implementation or a retired copy: the study counts 106 transactions calling it in the 90 days to the block and totalDebt is non-zero.
- Ruled out: The 137 recoveries the study's table lists up to block 24,394,367 are a lead only; this card rests on the source lines and the state reads above.
- Ruled out: No replay is cited: the study's replay list for this code family is empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
