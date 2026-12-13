---
id: market-63fad997-signed-shortcut-lost
format: 2
title: CRV lending market's signed borrow and withdraw stop for accounts with real code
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
  address: '0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8'
  name: Market
  code: verified
  code_url: https://etherscan.io/address/0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell borrowers who move their accounts to real code to withdraw directly, as signed on-behalf calls stop
  working for them.
evidence_level: source
checks:
- id: recover-borrow
  source: '0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8'
  file: src/Market.sol
  lines:
  - 461
  - 462
  has: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER");
  says: borrowOnBehalf accepts only a signature that recovers to the borrower, then borrows for the caller
  for:
  - evidence-1
  - justification
  - what
- id: recover-withdraw
  source: '0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8'
  file: src/Market.sol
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
  source: '0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8'
  file: src/Market.sol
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
  source: '0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8'
  file: src/Market.sol
  lines:
  - 477
  - 478
  has: escrow.pay(to, amount);
  says: collateral is paid out of the borrower's own escrow
  for:
  - notes
- id: dola-transfer
  source: '0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8'
  file: src/Market.sol
  lines:
  - 411
  - 413
  has: dola.transfer(to, amount);
  says: a borrow sends DOLA held by the market
  for:
  - notes
- id: dola-held
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8'
  is: '500000000000000000000000'
  says: the market holds 500,000 DOLA to lend at the block
  for:
  - whose
- id: not-paused
  call: '0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8'
  fn: borrowPaused()(bool)
  args: []
  is: 'false'
  says: borrowing is not paused at the block
  for:
  - what
- id: controller
  call: '0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8'
  fn: borrowController()(address)
  args: []
  is: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  says: borrows are checked by this borrow controller
  for:
  - notes
- id: not-stale
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: isPriceStale(address)(bool)
  args:
  - '0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8'
  is: 'false'
  says: the borrow controller does not deny borrows for a stale price
  for:
  - what
- id: limit-left
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: availableBorrowLimit(address)(uint256)
  args:
  - '0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8'
  is: '500000000000000000000000'
  says: the market's daily borrow limit of 500,000 DOLA is unused
  for:
  - what
- id: min-debt
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: minDebts(address)(uint256)
  args:
  - '0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8'
  is: '3000000000000000000000'
  says: a borrow must leave at least 3,000 DOLA of debt
  for:
  - notes
- id: allowlist
  source: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  file: src/BorrowController.sol
  lines:
  - 118
  - 119
  has: return contractAllowlist[msgSender];
  says: a caller with code borrows only if the controller allowlists it
  for:
  - notes
- id: operator
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: operator()(address)
  args: []
  is: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  says: the controller's operator, who sets the allowlist and limits, is the market's gov
  for:
  - notes
- id: gov
  call: '0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8'
  fn: gov()(address)
  args: []
  is: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  says: gov can pause and unpause borrowing and set the controller
  for:
  - notes
- id: pause-rule
  source: '0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8'
  file: src/Market.sol
  lines:
  - 225
  - 231
  has: require(msg.sender == gov, "Only governance can unpause");
  says: gov or the pause guardian can pause borrowing; only gov can unpause
  for:
  - notes
- id: total-debt
  call: '0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8'
  fn: totalDebt()(uint256)
  args: []
  is: '0'
  says: nobody owes DOLA in this market at the block
  for:
  - notes
- id: collateral
  call: '0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8'
  fn: collateral()(address)
  args: []
  is: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  says: the market's collateral is the CRV token
  for:
  - what
- id: recall-lender
  source: '0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8'
  file: src/Market.sol
  lines:
  - 216
  - 218
  has: require(msg.sender == lender, "Only lender can recall");
  says: 'only the lender can take the market''s DOLA back: it is the operator''s'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-63fad997, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the address holds only DOLA the lender alone can recall and no CRV (user collateral is
    in separate escrows), so value.whose should be operator, and the card should read ''the operator''s'', not ''users''
    and the operator''s''. (the card was edited after this answer)'
- who: reader-59, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: FiRM CRV market''s borrowOnBehalf and withdrawOnBehalf are ECDSA only, no ERC-1271
    path; direct withdraw stays (a direct borrow needs gov''s allowlist for accounts with code). Live: borrowing
    not paused, oracle fresh, daily limit unused. LOW to INFORMATIONAL, candidate. Refuter''s objection resolved:
    whose is now operator, backed by the market''s 500,000 DOLA that only the lender can recall (Market.sol 216-218).'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: borrowOnBehalf/withdrawOnBehalf ECDSA only, no 1271, withdraw direct; step 6: live, borrowPaused false, daily limit unused; whose operator from dola-held and recall-lender"
  claims: "6e9c574cc0ca0f626a7428d7bde1b5cee5406c4d581cb32827983eb57c7777d8"
related: []
---

## What happens

This CRV lending market lets another caller borrow DOLA or withdraw collateral for a borrower holding its ECDSA signature; borrowing is open. A borrower whose account takes real code can no longer sign it; an EIP-7702 delegation keeps working, and the borrower can still withdraw directly.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8#code) and borrowOnBehalf accept only an ECDSA signature that recovers to the borrower.

## Reviewer notes

### Mechanism

borrowOnBehalf (lines 435-463) and withdrawOnBehalf (lines 500-528) build an EIP-712 digest over the caller, from, amount, nonces[from]++ and deadline, recover it with ecrecover and require the result to equal from; the DOLA or collateral goes to msg.sender. There is no ERC-1271 branch. withdraw (line 486) does the same for msg.sender with no signature and no pause. borrow (line 421) goes through borrowInternal, which asks the borrow controller 0x01eca33e: its borrowAllowed (line 118) lets a caller with code borrow only if its operator allowlists it, so a borrower with real code also needs the operator (gov 0x926df14a) to allow it for a direct borrow. Guards on the signed borrow at the block: deadline and per-user nonce (invalidateNonce burns one); borrowPaused false (gov or pauseGuardian 0xe3ed95e1 can pause, only gov unpause); controller daily limit 500,000 DOLA with 500,000 left, minimum debt 3,000 DOLA, price not stale; the market holds 500,000 DOLA. totalDebt is 0: nobody owes DOLA here at the block. The market has no upgrade path; gov sets the controller, oracle and pause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for borrowers with code: none in either on-behalf function (lines 435-528).
- Ruled out: a closed path: borrowPaused is false, the controller's price is not stale and its daily limit is unused; withdrawals have no pause flag, so the signed path is open at the block, though unused for borrowing (totalDebt 0).
- Ruled out: a failure under EIP-8151 alone: ecrecover is the Solidity builtin with all gas forwarded, so nothing breaks unless a borrower migrates.
- Ruled out: other markets from the same source with their own state: the FiRM WETH market 0x63df5e23db45a2066508318f172ba45b9cd37035 (filed separately) and 0x7cd3ab8354289bef52c84c2bf0a54e3608e66b37.

### Questions

- Which borrowers hold CRV collateral in escrows of this market at the block? Only Deposit/escrow logs show it; the card does not claim any amount of collateral.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
