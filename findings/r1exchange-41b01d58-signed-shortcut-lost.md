---
id: r1exchange-41b01d58-signed-shortcut-lost
format: 2
title: "R1Exchange ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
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
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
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
  for: [action, evidence-2, justification, what, notes]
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
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "fc9204d2bfa4b1653843766495e4159040774b66aee2d7f41ae5709df0a549f5"
related: []
---

## What happens

The caller can withdraw after one day. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [adminWithdraw and trade](https://etherscan.io/address/0x41b01d582df77c14d82e39ec591e365b8577e0b2#code) require the ECDSA recovery of each signed request or order to equal the user.
- [withdraw](https://etherscan.io/address/0x41b01d582df77c14d82e39ec591e365b8577e0b2#code) pays the caller without a signature after a one-day wait, but pays ETH with send, as every ETH exit does.

## Reviewer notes

### Mechanism

The caller can withdraw after one day. withdraw pays ETH with send, a 2,300-gas stipend. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
