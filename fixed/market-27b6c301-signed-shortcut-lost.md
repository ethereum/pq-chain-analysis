---
id: market-27b6c301-signed-shortcut-lost
format: 2
title: Escrow owners whose accounts take real code lose signed borrows and withdrawals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner moves to real code; withdrawals and repayments stay open by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27b6c301fd441f3345d61b7a4245e1f823c3f9c4'
  name: Market
  code: verified
  code_url: https://etherscan.io/address/0x27b6c301fd441f3345d61b7a4245e1f823c3f9c4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Allowlist in the borrow controller any borrower account that moves to real code; owners can still withdraw
  and repay directly.
evidence_level: source
checks:
- id: recover-borrow
  source: '0x27b6c301fd441f3345d61b7a4245e1f823c3f9c4'
  file: src/Market.sol
  line: 434
  has: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER");
  says: borrowOnBehalf requires the ECDSA-recovered address to equal from
  for:
  - evidence-1
  - justification
  - what
- id: borrow-relayed
  source: '0x27b6c301fd441f3345d61b7a4245e1f823c3f9c4'
  file: src/Market.sol
  line: 435
  has: borrowInternal(from, msg.sender, amount);
  says: the signed borrow charges from and pays the caller
  for:
  - what
- id: recover-withdraw
  source: '0x27b6c301fd441f3345d61b7a4245e1f823c3f9c4'
  file: src/Market.sol
  lines:
  - 508
  - 509
  has: withdrawInternal(from, msg.sender, amount);
  says: withdrawOnBehalf requires the recovered address to equal from, then pays the caller from from's escrow
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-direct
  source: '0x27b6c301fd441f3345d61b7a4245e1f823c3f9c4'
  file: src/Market.sol
  lines:
  - 459
  - 461
  has: withdrawInternal(msg.sender, msg.sender, amount);
  says: withdraw acts for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: repay-direct
  source: '0x27b6c301fd441f3345d61b7a4245e1f823c3f9c4'
  file: src/Market.sol
  lines:
  - 567
  - 579
  has: dola.transferFrom(msg.sender, address(this), amount);
  says: repay takes DOLA from the caller for any user, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: borrow-direct
  source: '0x27b6c301fd441f3345d61b7a4245e1f823c3f9c4'
  file: src/Market.sol
  line: 395
  has: borrowInternal(msg.sender, msg.sender, amount);
  says: borrow acts for the caller with no signature
  for:
  - what
- id: controller-call
  source: '0x27b6c301fd441f3345d61b7a4245e1f823c3f9c4'
  file: src/Market.sol
  line: 378
  has: borrowController.borrowAllowed(msg.sender, borrower, amount)
  says: every borrow asks the borrow controller about the caller
  for:
  - evidence-2
  - what
- id: escrow-pay
  source: '0x27b6c301fd441f3345d61b7a4245e1f823c3f9c4'
  file: src/Market.sol
  lines:
  - 450
  - 451
  has: escrow.pay(to, amount);
  says: withdrawals pay out of the user's own escrow
  for:
  - notes
- id: controller-set
  call: '0x27b6c301fd441f3345d61b7a4245e1f823c3f9c4'
  fn: borrowController()(address)
  is: '0x01ECA33e20a4c379Bd8A5361f896A7dd2bAE4ce8'
  says: the market's borrow controller at the block
  for:
  - action
  - evidence-2
  - what
- id: allowlist
  source: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  file: src/BorrowController.sol
  lines:
  - 118
  - 119
  has: if(msgSender == tx.origin && msgSender.code.length == 0) return true;
  says: a caller with code may borrow only if it is on contractAllowlist
  for:
  - action
  - evidence-2
  - what
- id: allow-fn
  source: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  file: src/BorrowController.sol
  line: 55
  has: function allow(address allowedContract) public onlyOperator { contractAllowlist[allowedContract] = true;
    }
  says: the operator adds a contract to the allowlist
  for:
  - action
  - evidence-2
- id: operator
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: operator()(address)
  is: '0x926dF14a23BE491164dCF93f4c468A50ef659D5B'
  says: the controller's operator at the block
  for:
  - action
- id: gov
  call: '0x27b6c301fd441f3345d61b7a4245e1f823c3f9c4'
  fn: gov()(address)
  is: '0x926dF14a23BE491164dCF93f4c468A50ef659D5B'
  says: the market's gov is the same address as the controller's operator
  for:
  - notes
- id: gov-code
  code: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  is: contract
  says: the operator is a live contract
  for:
  - notes
- id: not-paused
  call: '0x27b6c301fd441f3345d61b7a4245e1f823c3f9c4'
  fn: borrowPaused()(bool)
  is: 'false'
  says: borrowing is not paused at the block
  for:
  - what
- id: dola-held
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x27b6c301fd441f3345d61b7a4245e1f823c3f9c4'
  is: '73473261858993341872524'
  says: the market holds 73,473.26 DOLA
  for:
  - whose
- id: recall
  source: '0x27b6c301fd441f3345d61b7a4245e1f823c3f9c4'
  file: src/Market.sol
  line: 190
  has: require(msg.sender == lender, "Only lender can recall");
  says: only the lender can recall the market's DOLA
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-27b6c301, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the address holds 73,473.26 DOLA that only the lender can recall, the operator''s money;
    whose should be operator, not users (users'' collateral is in their own escrows) (the card was edited after
    this answer)'
- who: reader-76, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; Inverse FiRM market borrowOnBehalf/withdrawOnBehalf are ECDSA only;
    direct withdraw and repay stay open (direct borrow for a code account needs the borrow controller''s allowlist).
    Not paused. Reader corrected whose to operator per the refuter''s one objection: the 73,473 DOLA held is recallable
    only by the lender (Market.sol 190).'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: borrowOnBehalf/withdrawOnBehalf ECDSA only; direct withdraw/repay open; direct borrow for code accounts needs allowlist, stated; not paused"
  claims: "68357a7a564c341dc5b39f8373a33c42c219a4cf9825401eda73329149b74d81"
related: []
---

## What happens

This lending market lets a caller borrow or withdraw for an escrow owner who signed with ECDSA. The owner can also withdraw and repay by calling directly. An owner whose account takes real code loses the signed path. Borrowing directly then needs the borrow controller's allowlist.

## Evidence

- [borrowOnBehalf and withdrawOnBehalf](https://etherscan.io/address/0x27b6c301fd441f3345d61b7a4245e1f823c3f9c4#code) require the ECDSA-recovered address to equal `from`; withdraw and repay take no signature.
- [borrowAllowed](https://etherscan.io/address/0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8#code) lets a caller with code borrow only if the operator put it on the allowlist.

## Reviewer notes

### Mechanism

borrowOnBehalf, withdrawOnBehalf and withdrawMaxOnBehalf (lines 408-552) build an EIP-712 hash over msg.sender, from, the amount, nonces[from]++ and the deadline, recover it with Solidity's ecrecover and require the result to equal from (lines 434, 508, 549); they then borrow to msg.sender or pay msg.sender out of from's escrow. There is no ERC-1271 branch. The direct functions act for msg.sender: borrow (line 395), withdraw (459-461), withdrawMax, repay (567-581, any payer). Every borrow, signed or direct, passes borrowController.borrowAllowed(msg.sender, ...) (line 378); the controller set at the block returns true for a caller only if it is tx.origin and has no code, else contractAllowlist[caller] (BorrowController lines 118-119). allow() is onlyOperator; operator() is 0x926d...9d5b, the same contract as the market's gov. So an owner whose account takes real code keeps withdraw and repay, and can borrow directly once the operator allowlists it. Borrowing is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the source uses Solidity's ecrecover, which forwards all remaining gas; the dossier lists no replays.
- Ruled out: an ERC-1271 path for owners with code: none in lines 408-552.
- Ruled out: a proxy or copies: the tool reads no proxy and the dossier lists no copies; the address is in use (21 transactions in 90 days) and borrowing is not paused.
- Ruled out: a locked balance: withdraw and repay need no signature; the market itself holds 73,473.261858993341872524 DOLA, which only the lender can recall (lines 189-192), and no collateral.
- Ruled out: the allowlist rule also covers EIP-7702 delegated accounts, which have code: that is today's behaviour, not a change from EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
