---
id: dmex-base-2101e480-signed-shortcut-lost
format: 2
title: Exchange users with real code lose signed withdrawals; ETH comes only by send
status: candidate
severity: INFORMATIONAL
justification: Breaks only for users who move to real code; tokens still leave directly, ETH only by a 2,300-gas
  send.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  name: DMEX_Base
  code: verified
  code_url: https://etherscan.io/address/0x2101e480e22c953b37b9d0fe6551c1354fe705e6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 35238
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Withdraw your ETH before moving your account to real code; tokens can still be withdrawn directly afterwards.
evidence_level: source
checks:
- id: sig
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  line: 374
  has: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) != user) throw;
  says: a signed withdrawal throws unless the recovered signer is the user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: admin
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  line: 370
  has: ) onlyAdmin returns (bool success) {
  says: only an admin or the owner submits a signed withdrawal
  for:
  - what
- id: direct
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  lines:
  - 324
  - 334
  has: function withdraw(address token, uint256 amount) returns (bool success) {
  says: withdraw pays the caller its own available balance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: send
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  line: 331
  has: if (!msg.sender.send(amount)) throw;
  says: direct ETH withdrawals use send, a 2,300-gas transfer
  for:
  - action
  - justification
  - what
- id: balances
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  line: 113
  has: balances[token][user]
  says: the contract keeps a balance per token and user
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  is: 19422099387996765038
  says: the contract holds 19.42 ETH
  for:
  - notes
- id: live
  call: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  fn: destroyed()(bool)
  is: false
  says: the contract is not marked destroyed
  for:
  - notes
- id: signed-send
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  line: 383
  has: if (!user.send(safeSub(amount, feeWithdrawal))) throw;
  says: the signed withdrawal also pays ETH by a 2,300-gas send
  for:
  - action
- id: destroy-started
  call: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  fn: destroyBlock()(uint256)
  is: 18499505
  says: the owner called destroyContract at block 18,499,505
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2101e480, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked, not liveness: after migrating, the only ETH exit is withdraw''s
    2,300-gas send (line 331) and the signed path needs the user''s signature (AGENTS.md rule).; action: should
    say withdraw (at least ETH) before migrating, or make sure the account''s code accepts a 2,300-gas transfer;
    ''once it has real code'' is too late for ETH.; title/justification: ''keep direct ones'' / ''can still withdraw
    directly'' hold for tokens only, not for ETH to account code that needs more than 2 (the card was edited after
    this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DMEX_Base (verified): withdrawForUser and pTokenRedeemForUser (admin only) pay a user only on
    a request whose ecrecover signer is that user, while withdraw and pTokenRedeem let the user move the same balance
    by a direct call. A user whose account takes real code loses only the signed path: a migration notice (PQ-19),
    re-rated from the old LOW to INFORMATIONAL. The refuter objected: ETH leaves by either path only as a 2,300-gas
    send (lines 331, 383), so for a user whose code refuses such a send the ETH is locked (AGENTS.md: impact funds-locked);
    the action came too late for ETH; and the card left out that the owner called destroyContract at block 18,499,505.
    The reader agreed, set impact funds-locked and rewrote the title, justification and action (withdraw ETH before
    migrating), and noted under ruled out that destroyContract never sets destroyed, so the exchange stays open.
    When the signed path last ran stays an open question.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawForUser/pTokenRedeemForUser require ecrecover==user (line 374); withdraw/pTokenRedeem move the same balance by direct call with no signature (lines 324-334)"
  claims: "7d427d4e42552e3abece94a7b578a0ea7d33657c8453578b5ca1409aea06cf03"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the user sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas send; the admin-submitted signed withdrawal is vouched by the user's wallet when the admin calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the user sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas send"
  claims: "7d427d4e42552e3abece94a7b578a0ea7d33657c8453578b5ca1409aea06cf03"
related: []
---

## What happens

This exchange keeps users' ETH and token balances. An admin can withdraw for a user who signed the request with ECDSA. A user whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working. The user can still call withdraw; ETH then comes as a 2,300-gas transfer.

## Evidence

- [withdrawForUser](https://etherscan.io/address/0x2101e480e22c953b37b9d0fe6551c1354fe705e6#code) requires the recovered signer to be the user; withdraw pays the caller with no signature.

## Reviewer notes

### Mechanism

withdrawForUser and pTokenRedeemForUser (onlyAdmin, lines 361-441) hash the request, recover the signer of its eth_sign digest with ecrecover and throw unless it equals the user named in the call, then debit that user and pay out. batchWithdrawForUser loops over withdrawForUser. withdraw (line 324) and pTokenRedeem (line 338) let a user move the same available balance with a direct call, no signature. withdraw sends ETH with send (2,300 gas). The contract holds 19.42 ETH at the block; destroyed is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a lock of tokens: withdraw and pTokenRedeem stay open to the user by direct call, with no inactivity wait (lines 324-345); ETH from either path comes by a 2,300-gas send (lines 331 and 383).
- Ruled out: an ERC-1271 path: none in the source.
- Ruled out: upgradeability: no proxy, no upgrade function in the source.
- Ruled out: a shutdown: the owner called destroyContract at block 18,499,505, which sets destroyBlock but never destroyed, so releaseFundsAfterDestroy cannot run and the exchange stays open (lines 159-163, 348-350).

### Questions

- When did an admin last run a signed withdrawal here? The study's table shows recoveries up to block 13,725,741 (December 2021); the logs after that were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
