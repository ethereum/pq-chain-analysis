---
id: r1exchange-353d92db-signed-shortcut-lost
format: 2
title: R1Exchange users whose accounts take real code lose signed withdrawals
status: confirmed
severity: INFORMATIONAL
justification: Works until a user moves to real code; tokens still withdraw directly, but ETH only by a 2,300-gas
  send.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x353d92db08564500d812ddfd23a668d2f405ed85'
  name: R1Exchange
  code: verified
  code_url: https://etherscan.io/address/0x353d92db08564500d812ddfd23a668d2f405ed85#code
  copies: 2
  family: c964ef65da8ef29970dca728ffd0e765
  upgradeable: 'no'
  admin: '0xfe2d982f5b8f7281dd665f153a1b9f5bd64645e7'
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw deposits, ETH above all, before moving an account to real code; the direct withdrawal waits up
  to seven days.
evidence_level: source
checks:
- id: sig-withdraw
  source: '0x353d92db08564500d812ddfd23a668d2f405ed85'
  file: R1Exchange.sol
  line: 213
  has: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == user);
  says: adminWithdraw requires the ECDSA signer to be the user it pays
  for:
  - evidence-1
  - justification
  - what
- id: admin-guard
  source: '0x353d92db08564500d812ddfd23a668d2f405ed85'
  file: R1Exchange.sol
  lines:
  - 197
  - 199
  has: onlyAdmin
  says: only an admin submits a signed withdrawal
  for:
  - what
- id: direct-withdraw
  source: '0x353d92db08564500d812ddfd23a668d2f405ed85'
  file: R1Exchange.sol
  lines:
  - 153
  - 168
  has: require(Token(token).transfer(msg.sender, amount));
  says: withdraw pays the caller from its own balance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wait
  source: '0x353d92db08564500d812ddfd23a668d2f405ed85'
  file: R1Exchange.sol
  line: 157
  has: safeSub(block.timestamp, latestApply[token][msg.sender]) > applyWait
  says: without an admin's approval, withdraw needs the application to have waited applyWait
  for:
  - action
  - evidence-2
  - what
- id: apply
  source: '0x353d92db08564500d812ddfd23a668d2f405ed85'
  file: R1Exchange.sol
  lines:
  - 133
  - 137
  has: latestApply[token][msg.sender] = block.timestamp;
  says: a user applies to withdraw by a direct call
  for:
  - action
- id: wait-now
  call: '0x353d92db08564500d812ddfd23a668d2f405ed85'
  fn: applyWait()(uint256)
  args: []
  is: '604800'
  says: the lock time is seven days at the block
  for:
  - action
- id: deposit
  source: '0x353d92db08564500d812ddfd23a668d2f405ed85'
  file: R1Exchange.sol
  line: 124
  has: tokenList[0][msg.sender] = safeAdd(tokenList[0][msg.sender], msg.value);
  says: deposits are credited to the users who make them
  for:
  - whose
- id: eth-send-direct
  source: '0x353d92db08564500d812ddfd23a668d2f405ed85'
  file: R1Exchange.sol
  line: 166
  has: require(msg.sender.send(amount));
  says: the direct withdrawal pays ETH by a 2,300-gas send
  for:
  - action
  - justification
  - what
- id: eth-send-nolimit
  source: '0x353d92db08564500d812ddfd23a668d2f405ed85'
  file: R1Exchange.sol
  line: 179
  has: require(msg.sender.send(amount));
  says: withdrawNoLimit pays ETH by a 2,300-gas send
  for:
  - what
- id: eth-send-signed
  source: '0x353d92db08564500d812ddfd23a668d2f405ed85'
  file: R1Exchange.sol
  line: 218
  has: require(user.send(amount));
  says: the signed withdrawal pays ETH by a 2,300-gas send
  for:
  - what
- id: eth-send-refund
  source: '0x353d92db08564500d812ddfd23a668d2f405ed85'
  file: R1Exchange.sol
  line: 394
  has: require(user.send(amount));
  says: the admin refund pays ETH by a 2,300-gas send
  for:
  - what
- id: nolimit-off
  call: '0x353d92db08564500d812ddfd23a668d2f405ed85'
  fn: withdrawEnabled()(bool)
  args: []
  is: 'false'
  says: the unrestricted withdrawal is switched off at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-353d92db, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked, not liveness: every ETH exit (withdraw 166, withdrawNoLimit 179,
    adminWithdraw 218, refund 394) is a 2,300-gas send, and the other route (a signed trade into a token) needs
    the signature (AGENTS.md).; what-3 and justification: the direct withdrawal still works for tokens, but pays
    ETH by a 2,300-gas send that an account with real code may refuse; ETH deposits must come out before migrating.;
    dormancy: the card should say the exchange looks dormant (the explorer sh (the card was edited after this answer)'
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: R1Exchange: adminWithdraw pays a user only on that user''s ECDSA signature; withdraw does the
    same act by a direct call after seven days, so PQ-19, re-rated from the old LOW to INFORMATIONAL. The refuter
    objected that every ETH payout (withdraw, withdrawNoLimit, adminWithdraw, refund) is a 2,300-gas send: the reader
    changed impact from liveness to funds-locked (AGENTS.md, a 2,300-gas only ETH exit) and rewrote the justification,
    the third sentence, the action and the notes (the refund is a send too, after a model check) to say ETH must
    come out first. The signed trade orders are another act, not this card''s.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: adminWithdraw requires ecrecover == user (R1Exchange.sol:213); applyWithdraw (133-137) and withdraw (153-171) pay msg.sender directly after applyWait of 604800 s; ETH leaves only by send"
  claims: "36efc3f6b007489c5e054aa8c48d083b78b968c440bb06ee96245e389c8def0f"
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
  claims: "36efc3f6b007489c5e054aa8c48d083b78b968c440bb06ee96245e389c8def0f"
related: []
---

## What happens

R1Exchange pays out a deposit when an admin submits a withdrawal the user signed with ECDSA. If the user's account takes real code, that signature stops counting; a 7702 delegation keeps working. Tokens still withdraw directly after seven days; ETH only by a 2,300-gas send, which code may refuse.

## Evidence

- [adminWithdraw](https://etherscan.io/address/0x353d92db08564500d812ddfd23a668d2f405ed85#code) requires the ECDSA signer to be the user it pays.
- [withdraw](https://etherscan.io/address/0x353d92db08564500d812ddfd23a668d2f405ed85#code) pays the caller its own balance once its application has waited the lock time.

## Reviewer notes

### Mechanism

adminWithdraw (lines 197-223, onlyAdmin) recovers an eth_sign signature over (user, token, amount, nonce) and requires it to equal the user named in the call (line 213), then debits the user's balance and pays the user, less a fee. No ERC-1271 path. Direct path: applyWithdraw (lines 133-139) records an application; withdraw (lines 153-171) pays msg.sender once an admin approved it or applyWait (604,800 s at the block) has passed. ETH goes out by send (2,300 gas) on every path: withdraw (line 166), withdrawNoLimit (179), adminWithdraw (218) and the admin refund (394), so a user whose new code rejects a 2,300-gas transfer cannot take ETH out at all; tokens go out by transfer. withdrawNoLimit is off (withdrawEnabled false). trade (lines 317-318) recovers both orders' signers the same way and has no direct counterpart: a user with real code can no longer trade here, but its token balance stays reachable by withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch: adminWithdraw and trade compare ecrecover with the user only (lines 213, 317-318).
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin, which forwards the gas it needs.
- Ruled out: PQ-15: the signature is checked in the same call that uses it; the user can withdraw directly without migrating.
- Ruled out: trade's signed orders have no direct path (a possible separate entry-type notice); not folded into this card.
- Ruled out: Not a fixed-gas break: ETH payouts use send with 2,300 gas, which needs no change to keep working for an account without code; a user with real code that rejects it can take tokens out directly, never ETH, so impact is funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
