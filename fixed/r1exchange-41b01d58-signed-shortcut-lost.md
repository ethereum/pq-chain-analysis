---
id: r1exchange-41b01d58-signed-shortcut-lost
format: 2
title: R1Exchange users whose accounts take real code lose signed withdrawal and trade
status: confirmed
severity: INFORMATIONAL
justification: 'Notice: signed withdrawals and trades stop; tokens still leave directly, ETH only by a 2,300-gas
  transfer.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41b01d582df77c14d82e39ec591e365b8577e0b2'
  name: R1Exchange
  code: verified
  code_url: https://etherscan.io/address/0x41b01d582df77c14d82e39ec591e365b8577e0b2#code
  copies: 4
  family: 1a9c8450d429e9f9f9540dd09be94a01
  upgradeable: 'no'
  admin: '0xfe2d982f5b8f7281dd665f153a1b9f5bd64645e7'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Tell depositors to withdraw ETH and settle open orders before their accounts take real code; tokens can
  still be withdrawn directly later.
evidence_level: source
checks:
- id: ecdsa-withdraw
  source: '0x41b01d582df77c14d82e39ec591e365b8577e0b2'
  file: R1Exchange.sol
  line: 234
  has: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == user);
  says: adminWithdraw accepts the request only if its ECDSA signer is the user named
  for:
  - evidence-1
  - justification
  - what
- id: deposits
  source: '0x41b01d582df77c14d82e39ec591e365b8577e0b2'
  file: R1Exchange.sol
  line: 145
  has: tokenList[0][msg.sender] = safeAdd(tokenList[0][msg.sender], msg.value);
  says: deposits are credited to the depositor's own balance
  for:
  - what
  - whose
- id: apply
  source: '0x41b01d582df77c14d82e39ec591e365b8577e0b2'
  file: R1Exchange.sol
  lines:
  - 154
  - 158
  has: latestApply[token][msg.sender] = block.timestamp;
  says: applyWithdraw records a withdrawal request for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x41b01d582df77c14d82e39ec591e365b8577e0b2'
  file: R1Exchange.sol
  lines:
  - 174
  - 189
  has: require(latestApply[token][msg.sender] != 0 && safeSub(block.timestamp, latestApply[token][msg.sender]) >
    applyWait);
  says: withdraw pays the caller its own balance after the wait or an admin's approval, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wait
  call: '0x41b01d582df77c14d82e39ec591e365b8577e0b2'
  fn: applyWait()(uint256)
  args: []
  is: '86400'
  says: the wait before a direct withdrawal is one day at the block
  for:
  - evidence-2
- id: not-stopped
  call: '0x41b01d582df77c14d82e39ec591e365b8577e0b2'
  fn: stop()(bool)
  args: []
  is: 'false'
  says: trading is not stopped at the block
  for:
  - what
- id: owner-eoa
  code: '0xfe2d982f5b8f7281dd665f153a1b9f5bd64645e7'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xfe2d982f5b8f7281dd665f153a1b9f5bd64645e7'
  is: 99
  says: the owner has sent 99 transactions
  for:
  - notes
- id: trade-ecdsa
  source: '0x41b01d582df77c14d82e39ec591e365b8577e0b2'
  file: R1Exchange.sol
  lines:
  - 348
  - 349
  has: == makerOrder.user
  says: trade requires the maker's and taker's ECDSA order signatures to recover to the users
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-send
  source: '0x41b01d582df77c14d82e39ec591e365b8577e0b2'
  file: R1Exchange.sol
  lines:
  - 186
  - 187
  has: require(msg.sender.send(amount));
  says: withdraw pays ETH with send, a 2,300-gas stipend
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nolimit-send
  source: '0x41b01d582df77c14d82e39ec591e365b8577e0b2'
  file: R1Exchange.sol
  lines:
  - 199
  - 200
  has: require(msg.sender.send(amount));
  says: withdrawNoLimit pays ETH with send
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-send
  source: '0x41b01d582df77c14d82e39ec591e365b8577e0b2'
  file: R1Exchange.sol
  line: 239
  has: require(user.send(amount));
  says: adminWithdraw pays ETH with send
  for:
  - action
  - evidence-2
  - justification
  - what
- id: refund-send
  source: '0x41b01d582df77c14d82e39ec591e365b8577e0b2'
  file: R1Exchange.sol
  line: 427
  has: require(user.send(amount));
  says: refund pays ETH with send
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-disabled
  call: '0x41b01d582df77c14d82e39ec591e365b8577e0b2'
  fn: withdrawEnabled()(bool)
  args: []
  is: 'false'
  says: withdrawNoLimit is disabled at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x41b01d582df77c14d82e39ec591e365b8577e0b2'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-41b01d58, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact/what-2/action: every ETH exit (withdraw, withdrawNoLimit, adminWithdraw, refund) pays
    by a 2,300-gas send, so an account with real code may not get ETH out directly; impact should be funds-locked
    for ETH and the action should say withdraw ETH before migrating; justification: not only the admin-relayed withdrawal
    is lost; signed trading (trade, live since stop() is false) requires the user''s ECDSA order signature with
    no direct alternative (the card was edited after this answer)'
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: R1Exchange: adminWithdraw and trade need the user''s ECDSA signature, no ERC-1271; tokens keep
    a direct applyWithdraw/withdraw path, but every ETH exit pays with a 2,300-gas send, so a depositor whose account
    takes code may not get ETH out. PQ-19, INFORMATIONAL (re-rated from LOW), funds-locked. Refuter''s objections
    resolved by the author''s revision: impact funds-locked, card covers the lost signed trading, action says to
    withdraw ETH and settle open orders first, backed by the refuter''s send, trade and withdrawEnabled checks.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: adminWithdraw (line 234) and trade (lines 348-349) need the user's ECDSA signature; applyWithdraw/withdraw (154-189) pay the caller without one; every ETH exit uses send; node checks all passed"
  claims: "55b940a2ff553bbdfd7fc65cfb77cbf919ff2d4e88df617350e8010d0688f2a8"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the user sends applyWithdraw and withdraw itself after the wait (no signature), so its code runs first and warms it for the 2,300-gas send; the admin's signed withdrawal is vouched by the user's wallet when the admin calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the user sends applyWithdraw and withdraw itself after the wait (no signature), so its code runs first and warms it for the 2,300-gas send"
  claims: "55b940a2ff553bbdfd7fc65cfb77cbf919ff2d4e88df617350e8010d0688f2a8"
related: []
---

## What happens

R1Exchange holds users' deposits; an admin withdraws or trades for a user who signs in ECDSA. If a user's account takes real code (not an EIP-7702 delegation), those signatures fail; no direct call trades. Tokens still leave directly; ETH only by a 2,300-gas send, locked unless new code accepts it.

## Evidence

- [adminWithdraw and trade](https://etherscan.io/address/0x41b01d582df77c14d82e39ec591e365b8577e0b2#code) require the ECDSA recovery of each signed request or order to equal the user.
- [withdraw](https://etherscan.io/address/0x41b01d582df77c14d82e39ec591e365b8577e0b2#code) pays the caller without a signature after a one-day wait, but pays ETH with send, as every ETH exit does.

## Reviewer notes

### Mechanism

adminWithdraw (lines 218-244, onlyAdmin) hashes (this, user, token, amount, nonce), requires ecrecover of the eth_sign-prefixed hash to equal addresses[0], the user, then debits the user and sends the amount to the user. No ERC-1271 or code-size branch. The direct path: applyWithdraw (lines 154-160) records the caller's request; withdraw (lines 174-192) pays the caller once an admin approved it (approveWithdraw) or applyWait has passed since the request; applyWait is 86,400 seconds at the block and the owner can set it up to 7 days (changeLockTime). refund (lines 420-434) lets an admin pay a user's whole balance without a signature. trade (lines 301-353, onlyAdmin, notStop) requires both the maker's and the taker's order signature to recover to the user named (lines 348-349); no function places or fills an order by a direct call, and stop() is false at the block. Every ETH payout (withdraw line 187, withdrawNoLimit line 200, adminWithdraw line 239, refund line 427) uses send with 2,300 gas; withdrawNoLimit is also disabled (withdrawEnabled false).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a user with code: adminWithdraw has none (line 234).
- Ruled out: a closed path: stop() is false at the block, and the owner 0xfe2d982f5b8f7281dd665f153a1b9f5bd64645e7 is an account without code with nonce 99, so it can still name admins (setAdmin, lines 111-114).
- Ruled out: an upgrade path: the tool read no proxy slot and no upgrade selector.
- Ruled out: a separate root issue for trading: placing an order only by one's own signature could be its own entry-by-signature notice; this card names it because it is the same holder's loss on migrating, and the reader may still split it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
