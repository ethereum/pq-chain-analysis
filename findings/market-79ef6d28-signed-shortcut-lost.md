---
id: market-79ef6d28-signed-shortcut-lost
format: 2
title: sUSDe lending market drops signed borrows for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a borrower's account takes real code; withdraw stays open, and borrowing needs the
  operator's allowlist.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4'
  name: Market
  label: 'deployed by Inverse Finance: Deployer 2'
  code: verified
  code_url: https://etherscan.io/address/0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 1172
impact: liveness
action: Tell borrowers to borrow before their accounts take real code, or allowlist those accounts in the borrow
  controller.
evidence_level: source
checks:
- id: borrow-sig
  source: '0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4'
  file: src/Market.sol
  lines:
  - 461
  - 462
  has: recoveredAddress == from, "INVALID_SIGNER");
  says: borrowOnBehalf requires the recovered ECDSA signer to be the borrower, then borrows for it to the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-sig
  source: '0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4'
  file: src/Market.sol
  lines:
  - 526
  - 527
  has: withdrawInternal(from, msg.sender, amount);
  says: withdrawOnBehalf requires the recovered ECDSA signer to be the borrower, then withdraws its collateral to
    the caller
  for:
  - evidence-1
  - justification
  - what
- id: borrow-direct
  source: '0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4'
  file: src/Market.sol
  lines:
  - 421
  - 423
  has: borrowInternal(msg.sender, msg.sender, amount);
  says: borrow lets the caller borrow for itself without a signature
  for:
  - notes
- id: withdraw-direct
  source: '0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4'
  file: src/Market.sol
  lines:
  - 486
  - 488
  has: withdrawInternal(msg.sender, msg.sender, amount);
  says: withdraw lets the caller withdraw its own collateral without a signature
  for:
  - evidence-2
  - justification
  - what
- id: escrow-per-user
  source: '0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4'
  file: src/Market.sol
  line: 247
  has: instance := create2(0, ptr, 0x37, user)
  says: each borrower gets its own escrow clone
  for:
  - what
- id: escrow-pay
  source: '0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4'
  file: src/Market.sol
  lines:
  - 477
  - 478
  has: escrow.pay(to, amount);
  says: withdrawals pay out of the borrower's own escrow
  for:
  - notes
- id: collateral
  call: '0x9d39a5de30e57443bff2a8307a4256c8797a3497'
  fn: symbol()(string)
  is: sUSDe
  says: the collateral token at collateral() is sUSDe
  for:
  - what
- id: collateral-addr
  call: '0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4'
  fn: collateral()(address)
  is: '0x9d39a5de30e57443bff2a8307a4256c8797a3497'
  says: the market's collateral is the sUSDe token
  for:
  - what
- id: no-1271
  bytecode: '0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: not-paused
  call: '0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4'
  fn: borrowPaused()(bool)
  is: false
  says: borrowing is not paused at the block
  for:
  - notes
- id: debt
  call: '0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4'
  fn: totalDebt()(uint256)
  is: '98518478502273562996215'
  says: borrowers owe about 98,518 DOLA at the block
  for:
  - notes
- id: used-1
  call: '0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4'
  fn: nonces(address)(uint256)
  args:
  - '0x3fe2461f7cb328629f2924993c6218748c740c83'
  is: '1'
  says: a borrower has used one signed nonce
  for:
  - notes
- id: signer-1-eoa
  code: '0x3fe2461f7cb328629f2924993c6218748c740c83'
  is: empty
  says: that borrower's account has no code at the block
  for:
  - notes
- id: controller-call
  source: '0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4'
  file: src/Market.sol
  lines:
  - 404
  - 405
  has: borrowController.borrowAllowed(msg.sender, borrower, amount), "Denied by borrow controller"
  says: every borrow asks the borrow controller about the caller
  for:
  - action
  - evidence-2
  - what
- id: controller
  call: '0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4'
  fn: borrowController()(address)
  is: '0x01ECA33e20a4c379Bd8A5361f896A7dd2bAE4ce8'
  says: a borrow controller is set at the block
  for:
  - notes
- id: denied-multicall
  call: '0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4'
  data: '0xc5ebeaec0000000000000000000000000000000000000000000000a2a15d09519be00000'
  from: '0xcA11bde05977b3631167028862bE2a173976CA11'
  reverts_with: Denied by borrow controller
  says: a contract calling borrow(3,000 DOLA) directly is refused by the borrow controller
  for:
  - evidence-2
  - justification
  - what
- id: denied-gov
  call: '0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4'
  data: '0xc5ebeaec0000000000000000000000000000000000000000000000a2a15d09519be00000'
  from: '0x926dF14a23BE491164dCF93f4c468A50ef659D5B'
  reverts_with: Denied by borrow controller
  says: the market's own gov contract is refused the same way
  for:
  - notes
- id: not-allowlisted
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: contractAllowlist(address)(bool)
  args:
  - '0xcA11bde05977b3631167028862bE2a173976CA11'
  is: false
  says: a contract caller is not on the controller's allowlist by default
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dola-held
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4'
  is: '503687831909462972216962'
  says: the market holds about 503,688 DOLA of lending supply
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-79ef6d28, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/justification/action/evidence-2: direct borrow does not stay open for an account with
    real code; the borrow controller refuses contract callers not on its allowlist, so the card should say withdraw
    stays open and borrowing needs the operator''s allowlisting (or borrowing before migrating); whose: the market
    holds about 503,688 DOLA of the lender''s supply, the operator''s money; users'' collateral sits in their own
    escrows, so whose should be operator (the card was edited after this answer)'
- who: reader-58, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: sUSDe market: borrowOnBehalf/withdrawOnBehalf accept only the borrower''s ECDSA signature. PQ-19
    INFORMATIONAL. Corrections by the reader after the refuter''s objections: a direct borrow from an account with
    code is refused by the borrow controller unless allowlisted (only withdraw stays open), so What happens, evidence
    2, justification and action now say so; whose is operator (the market holds about 503,688 DOLA of lending supply).
    Helper 0x43fa5e63 listed as a lead.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source shows borrowOnBehalf/withdrawOnBehalf require the ECDSA signer to be the borrower, no 1271; withdraw is direct; calls show the borrow controller refuses contract callers off its allowlist. whose operator backed by the market's DOLA. PQ-19 INFORMATIONAL fits."
  claims: "4a8bbf75a77606b5ab1e458028286da4ae8782c97e8318ab9b1c91d4c04b9a39"
related: []
---

## What happens

This market lends DOLA against sUSDe held in an escrow per borrower. A relayer can borrow or withdraw for a borrower who signed with ECDSA. That signature fails once the account takes real code (an EIP-7702 delegation works). Withdraw stays open; borrowing from code needs the operator's allowlist.

## Evidence

- [borrowOnBehalf and withdrawOnBehalf](https://etherscan.io/address/0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4#code) require the recovered ECDSA signer to be the borrower; there is no ERC-1271 path.
- [withdraw](https://etherscan.io/address/0x79ef6d28c41e47a588e2f2ffb4140eb6d952aec4#code) needs no signature; every borrow asks a controller that refuses contract callers off its allowlist.

## Reviewer notes

### Mechanism

borrowOnBehalf (lines 435-464) and withdrawOnBehalf (lines 500-529) hash an EIP-712 message over the caller, the borrower (from), the amount, nonces[from] and a deadline, call ecrecover, require the result to equal from (lines 461, 526), then run borrowInternal(from, msg.sender, amount) or withdrawInternal(from, msg.sender, amount), so the DOLA or collateral goes to the caller. borrow (421-423) and withdraw (486-488) run the same internal functions with msg.sender as the borrower and recipient, with no signature. Collateral sits in a clone escrow per borrower, created with CREATE2 salted by the user (line 247) and paid out by escrow.pay (line 479); the market itself holds nothing. At the block borrowing is not paused, totalDebt is about 98,518 DOLA, and two borrowers who used the signed path in November 2026 (nonce 1 each, own escrows) have EOAs without code. Corrected by the reader after the refuter's objections: the borrow controller refuses contract callers not on its allowlist, so only withdraw stays open by direct call; the market holds about 503,688 DOLA of lending supply, so whose is operator.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for borrowers with code: the runtime code has no 0x1626ba7e selector and both signed functions compare ecrecover with from only.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas; the scan reports no gas constant for the recovery.
- Ruled out: a rated issue (signature held and acted on later): each signature is checked in the same call that uses it, so it is a signed shortcut, not a re-checked signature.
- Ruled out: the two recent recoveries (txs 0x4b029ac0…386f and 0x4b699c83…b137) came through a helper contract 0x43Fa5E63253b00D5e34f42e711D734A058142055 called by the signer itself; the helper is not this card's contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
