---
id: market-743a502c-signed-shortcut-lost
format: 2
title: Users whose accounts take real code lose signed withdraw and borrow here
status: confirmed
severity: INFORMATIONAL
justification: Collateral stays withdrawable by direct call; only the signed paths are lost, and borrowing is closed
  for all.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf'
  name: Market
  code: verified
  code_url: https://etherscan.io/address/0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to withdraw by direct call; if borrowing reopens, allowlist accounts with real code that must
  borrow.
evidence_level: source
checks:
- id: sig-withdraw
  source: '0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf'
  file: src/Market.sol
  lines:
  - 500
  - 527
  has: withdrawInternal(from, msg.sender, amount);
  says: withdrawOnBehalf recovers the signer with ecrecover, requires it to equal from, and withdraws from's collateral
    to the caller
  for:
  - evidence-1
  - justification
  - what
- id: sig-borrow
  source: '0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf'
  file: src/Market.sol
  lines:
  - 435
  - 462
  has: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER");
  says: borrowOnBehalf requires the recovered address to equal from before borrowing against from's collateral
  for:
  - evidence-1
  - justification
  - what
- id: direct-withdraw
  source: '0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf'
  file: src/Market.sol
  lines:
  - 486
  - 488
  has: withdrawInternal(msg.sender, msg.sender, amount);
  says: withdraw lets a user withdraw its own collateral by direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-borrow
  source: '0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf'
  file: src/Market.sol
  lines:
  - 421
  - 423
  has: borrowInternal(msg.sender, msg.sender, amount);
  says: borrow lets a user borrow by direct call, with no signature
  for:
  - what
- id: collateral
  call: '0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf'
  fn: collateral()(address)
  is: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  says: the collateral token address
  for:
  - what
- id: collateral-symbol
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: symbol()(string)
  is: stETH
  says: the collateral token's symbol is stETH
  for:
  - what
- id: dola-symbol
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: symbol()(string)
  is: DOLA
  says: the borrowed token's symbol is DOLA
  for:
  - what
- id: paused
  call: '0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf'
  fn: borrowPaused()(bool)
  is: true
  says: borrowing is paused at the block
  for:
  - evidence-2
  - justification
  - what
- id: borrow-reverts
  call: '0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf'
  fn: borrow(uint256)()
  args:
  - 1
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Borrowing is paused
  says: a borrow attempted at the block reverts on the pause
  for:
  - evidence-2
  - justification
  - what
- id: unpause-gov
  source: '0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf'
  file: src/Market.sol
  lines:
  - 225
  - 232
  has: require(msg.sender == gov, "Only governance can unpause");
  says: only gov can unpause borrowing
  for:
  - evidence-2
  - what
- id: gov
  call: '0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf'
  fn: gov()(address)
  is: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  says: the governance address at the block
  for:
  - action
  - what
- id: gov-code
  code: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  is: contract
  says: governance is a contract, not an empty address
  for:
  - what
- id: dola-held
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf'
  is: '214574446952272964726109'
  says: the market holds 214,574 DOLA
  for:
  - notes
- id: ctrl-used
  call: '0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf'
  fn: borrowController()(address)
  is: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  says: the market's borrow controller at the block
  for:
  - evidence-3
  - what
- id: ctrl-borrow
  source: '0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf'
  file: src/Market.sol
  lines:
  - 402
  - 406
  has: require(borrowController.borrowAllowed(msg.sender, borrower, amount), "Denied by borrow controller");
  says: every borrow, direct or signed, must be allowed by the borrow controller for its caller
  for:
  - evidence-3
  - what
- id: ctrl-gate
  source: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  file: src/BorrowController.sol
  lines:
  - 117
  - 119
  has: if(msgSender == tx.origin && msgSender.code.length == 0) return true;
  says: a caller with code, or one that is not tx.origin, is allowed only if it is on contractAllowlist
  for:
  - action
  - evidence-3
  - what
- id: ctrl-allow
  source: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  file: src/BorrowController.sol
  line: 55
  has: function allow(address allowedContract) public onlyOperator { contractAllowlist[allowedContract] = true;
    }
  says: the operator adds a contract to the allowlist
  for:
  - action
  - what
- id: ctrl-operator
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: operator()(address)
  is: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  says: the controller's operator is the market's governance
  for:
  - action
  - what
- id: ctrl-listed
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: contractAllowlist(address)(bool)
  args:
  - '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  is: false
  says: an address not added to the allowlist reads false (governance itself is not on it)
  for:
  - evidence-3
- id: ctrl-limit-src
  source: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  file: src/BorrowController.sol
  lines:
  - 92
  - 94
  has: if(availableBorrow < amount) return false;
  says: a borrow above the market's available daily limit is refused before the allowlist is checked
  for:
  - evidence-3
  - justification
  - what
- id: ctrl-limit
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: dailyLimits(address)(uint256)
  args:
  - '0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf'
  is: 0
  says: this market's daily borrow limit is 0
  for:
  - evidence-3
  - justification
  - what
- id: ctrl-avail
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: availableBorrowLimit(address)(uint256)
  args:
  - '0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf'
  is: 0
  says: this market's available borrow limit is 0
  for:
  - evidence-3
  - justification
  - what
- id: ctrl-setlimit
  source: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  file: src/BorrowController.sol
  line: 68
  has: function setDailyLimit(address market, uint limit) public onlyOperator { dailyLimits[market] = limit; }
  says: the operator can set a market's daily limit
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-743a502c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: governance allowlisting does not let a code account borrow; the market''s daily borrow
    limit is 0, so the card should say borrowing also needs the operator (governance) to set a daily limit; action:
    allowlisting alone is not enough; it should read e.g. ''Set a daily borrow limit and allowlist code accounts
    that must borrow; tell users to withdraw by direct call, not by signature'' (the card was edited after this
    answer)'
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Inverse FiRM market signed withdrawOnBehalf and borrowOnBehalf ECDSA-only; direct
    withdraw open, nothing locked. LOW -> INFORMATIONAL. Corrected after two refutations: borrowing goes through
    the borrow controller (tx.origin and no code, or allowlist; lines 117-119) and is closed for everyone at the
    block (paused, daily limit 0, lines 92-94); action now tells users to withdraw directly.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: market-743a502c-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "4e794a38df81d13e2feaa00d909060d7b4895ae84048465a0567c79aa289c12b"
related: []
---

## What happens

Users withdraw stETH or borrow DOLA directly, or via an ECDSA signature another caller submits. Accounts with real code lose the signed paths but still withdraw directly, so nothing is locked. Borrowing is paused with a zero daily limit; a code account needs governance to reopen it and allowlist it.

## Evidence

- [withdrawOnBehalf and borrowOnBehalf](https://etherscan.io/address/0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf#code) act only if ecrecover returns the `from` account; withdraw takes no signature.
- A borrow on the [contract](https://etherscan.io/address/0x743a502cf0e213f6fee56cd9c6b03de7fa951dcf#code) reverts with "Borrowing is paused"; only governance can unpause.
- The [borrow controller](https://etherscan.io/address/0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8#code) refuses borrows above this market's daily limit, which is 0, and callers with code unless allowlisted.

## Reviewer notes

### Mechanism

withdrawOnBehalf (Market lines 500-529) and borrowOnBehalf (435-464) check a deadline, hash an EIP-712 message with the caller, from, amount and from's nonce, and require ecrecover to return from (461, 526); then they withdraw from's collateral, or borrow DOLA as from's debt, to the caller. withdraw (486-488) and borrow (421-423) do the same for msg.sender with no signature. The signer can cancel with invalidateNonce (535). Withdraw needs the withdrawal limit and no DBR deficit (473-480) and is not paused. Every borrow needs borrowPaused false (403; true at the block, only gov unpauses, 225-232), the borrow controller (405) and the credit limit. The controller's borrowAllowed refuses any amount above availableBorrowLimit(market) (lines 92-94; dailyLimits and availableBorrowLimit are 0 here, the operator sets them, line 68), then allows a caller that is tx.origin with no code, else only an allowlisted one (118-119, allow at 55). Its operator is gov, a timelock. An EIP-7702 delegated caller also has code; for borrowOnBehalf the gate applies to the relayer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: none in the source (lines 435-529).
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover builtin forwards the available gas; no constant gas appears on the signed paths.
- Ruled out: a signature rechecked later: the caller submits the signature in the same call that acts on it, and the signer can cancel it with invalidateNonce (line 535) or let its deadline pass.
- Ruled out: a proxy or upgrade: the tool read no proxy slot and no upgrade function; the code is not upgradeable.
- Ruled out: holdings: the market holds 214,574 DOLA (not priced by the tool), which the lender can take back with recall (lines 216-219); users' stETH sits in per-user escrows, not at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
