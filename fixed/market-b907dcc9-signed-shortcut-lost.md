---
id: market-b907dcc9-signed-shortcut-lost
format: 2
title: Signed borrow and withdraw requests stop working for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed requests are lost; users still withdraw directly, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  name: Market
  code: verified
  code_url: https://etherscan.io/address/0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a#code
  copies: 18
  family: 9fa3ba335c768de22a31474c68ab6e89
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to withdraw directly once their accounts take real code; borrowing then needs gov to allowlist
  them in the borrow controller.
evidence_level: source
checks:
- id: sig-borrow
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: src/Market.sol
  lines:
  - 430
  - 457
  has: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER");
  says: borrowOnBehalf recovers the ECDSA signer and requires it to be the user from, then borrows for from
  for:
  - evidence-1
  - justification
  - what
- id: sig-withdraw
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: src/Market.sol
  lines:
  - 504
  - 531
  has: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER");
  says: withdrawOnBehalf recovers the ECDSA signer and requires it to be the user from
  for:
  - evidence-1
  - justification
  - what
- id: sig-withdrawmax
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: src/Market.sol
  lines:
  - 545
  - 572
  has: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER");
  says: withdrawMaxOnBehalf recovers the ECDSA signer and requires it to be the user from
  for:
  - evidence-1
- id: borrow-direct
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: src/Market.sol
  lines:
  - 416
  - 417
  has: borrowInternal(msg.sender, msg.sender, amount);
  says: borrow lets the caller borrow for itself with no signature
  for:
  - notes
- id: withdraw-direct
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: src/Market.sol
  lines:
  - 481
  - 482
  has: withdrawInternal(msg.sender, msg.sender, amount);
  says: withdraw lets the caller withdraw its own collateral with no signature
  for:
  - action
  - justification
  - what
- id: deposit-escrow
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: src/Market.sol
  line: 288
  has: collateral.transferFrom(msg.sender, address(escrow), amount);
  says: deposited collateral goes to the user's own escrow
  for:
  - whose
- id: escrow-pay
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: src/Market.sol
  line: 473
  has: escrow.pay(to, amount);
  says: a withdrawal pays out of the escrow of the user it is for
  for:
  - whose
- id: paused
  call: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  fn: borrowPaused()(bool)
  is: true
  says: borrowing is paused at the block
  for:
  - what
- id: no-debt
  call: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  fn: totalDebt()(uint256)
  is: 0
  says: no debt is outstanding at the block
  for:
  - what
- id: unpause
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: src/Market.sol
  line: 224
  has: require(msg.sender == gov, "Only governance can unpause");
  says: only gov can lift the borrow pause
  for:
  - notes
- id: gov
  call: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  fn: gov()(address)
  is: '0x926dF14a23BE491164dCF93f4c468A50ef659D5B'
  says: gov at the block
  for:
  - notes
- id: gov-code
  code: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  is: contract
  says: gov is a contract at the block
  for:
  - notes
- id: controller-hook
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: src/Market.sol
  lines:
  - 399
  - 400
  has: require(borrowController.borrowAllowed(msg.sender, borrower, amount), "Denied by borrow controller");
  says: every borrow, direct or signed, must pass the borrow controller
  for:
  - evidence-2
- id: controller-set
  call: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  fn: borrowController()(address)
  is: '0x01ECA33e20a4c379Bd8A5361f896A7dd2bAE4ce8'
  says: a borrow controller is set
  for:
  - evidence-2
- id: controller-origin-codesize
  bytecode: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff881632148015610f9d575073ffffffffffffffffffffffffffffffffffffffff88163b155b15610faf576001
  says: borrowAllowed returns true only when msgSender == ORIGIN and EXTCODESIZE(msgSender) == 0; otherwise it reads
    contractAllowlist
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b907dcc9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/evidence-2/justification: direct borrow does not work for an account with code; the borrow
    controller allows only callers with tx.origin == msgSender and no code, else contractAllowlist; action: should
    say withdraw directly, and that borrowing after migrating needs gov to allowlist the account in the borrow controller
    (the card was edited after this answer)'
- who: reader-56, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xb907dcc9 is a DOLA lending Market (verified): borrowOnBehalf, withdrawOnBehalf and withdrawMaxOnBehalf
    act only when the ECDSA-recovered address is the user named, with no ERC-1271 path, so a user whose account
    takes real code loses them; withdraw stays open by direct call. Borrowing is paused with no debt. PQ-19, INFORMATIONAL
    (re-rated from LOW). Refuter objected that direct borrowing is not open to an account with code: every borrow
    passes the borrow controller, which refuses callers with code unless gov allowlists them. Reader''s correction:
    what-1, evidence-2, justification and action now say users withdraw directly and need gov''s allowlist to borrow.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: sig-borrow/withdraw/withdrawmax show ecrecover must equal from with no ERC-1271, borrow/withdraw-direct show unsigned paths remain; node confirms pause, zero debt, controller"
  claims: "d65a379961a63343049e3d1f9d53d128a8e1098612b8ece3bd1d1f2d8fcb5b29"
related: []
---

## What happens

This DOLA lending market lets a caller borrow or withdraw for a user who signed with ECDSA; users also withdraw directly. A user whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. Borrowing is paused, with no debt.

## Evidence

- [borrowOnBehalf and withdrawOnBehalf](https://etherscan.io/address/0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a#code) act only when the ECDSA-recovered address is the user named in the request.
- Every [borrow](https://etherscan.io/address/0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a#code), direct or signed, must pass a borrow controller that refuses callers with code unless gov allowlists them.

## Reviewer notes

### Mechanism

borrowOnBehalf (lines 430-459), withdrawOnBehalf (504-533) and withdrawMaxOnBehalf (545-574) build an EIP-712 digest over the caller, the user named as from, the amount, nonces[from] and a deadline, call ecrecover and require the result to equal from (lines 456, 530, 571); there is no ERC-1271 branch. They then run borrowInternal or withdrawInternal for from, paying msg.sender. borrow (416-418), withdraw (481-483) and withdrawMax (490-492) run the same internal functions for msg.sender with no signature. Collateral sits in per-user escrows (deposit, line 288) and leaves only through escrow.pay in withdrawInternal (line 473). At the block borrowPaused is true and totalDebt is 0; only gov can unpause (line 224), and gov is a contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: an ERC-1271 path for users with code: the three signed functions compare the ecrecover result with from and have none (lines 456, 530, 571).
- Ruled out: a lock: the direct borrow, withdraw and withdrawMax functions take no signature (lines 416-418, 481-492).
- Ruled out: a break with nobody migrating: the family's only replay (0x09a9639f..., a call to another market of this code) succeeds under EIP-8151 alone; the market forwards all gas to ecrecover.
- Ruled out: the borrow controller (0x01eca33e...) is consulted on every borrow with msg.sender; its rules for contract callers were not read, and borrowing is paused at the block anyway.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
