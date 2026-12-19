---
id: exchange-0016d347-signed-shortcut-lost
format: 2
title: DMEX exchange users lose signed withdrawals if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves its account to real code; a direct withdraw stays open to that user.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x0016d34783efcb7a693903e60fbe4c9c0d98f583#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 3223
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell depositors to withdraw by a direct call before moving their accounts to real code.
evidence_level: source
checks:
- id: adminwd
  source: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  file: Exchange.sol
  line: 439
  has: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) != user) throw;
  says: adminWithdraw requires the named user's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: withdraw
  source: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  file: Exchange.sol
  lines:
  - 380
  - 383
  has: if (availableBalanceOf(token, msg.sender) < amount) throw;
  says: withdraw pays the caller its available balance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: send
  source: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  file: Exchange.sol
  line: 389
  has: if (!msg.sender.send(amount)) throw;
  says: ETH leaves by send, a 2,300-gas transfer
  for:
  - evidence-1
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  is: '1785312609943639737'
  says: the exchange holds about 1.79 ETH
  for:
  - what
- id: notdestroyed
  call: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  fn: destroyed()(bool)
  is: 'false'
  says: the contract is not marked destroyed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0016d347, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: The card does not state the dormancy: no call in 90 days and no recovery since 2020, while the
    owner, an EOA, could restart the admin path; it should say so.; Trade and cancelOrder accept orders only through
    the users'' own signatures, and no direct order function exists: that is a separate PQ-21 card (a maker can
    no longer place orders). This PQ-19 card covers withdrawals only; one card does not cover both.'
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DMEX Exchange (verified): the admin withdraws for a user on the user''s ECDSA-signed request
    (no ERC-1271); the user can still withdraw directly, but ETH leaves by a 2,300-gas send, so impact is funds-locked.
    Re-rated from LOW to INFORMATIONAL PQ-19. The refuter agreed on the card; its dormancy point is shown by the
    card''s activity (no calls in 90 days); its second point, that trade and cancelOrder take orders only by the
    users'' own signatures with no direct order function, is a separate root issue, added as its own row (entry-by-own-signature-only).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: adminWithdraw recovers the named user's ECDSA signature while withdraw lets that user take its balance directly (ETH by a 2,300-gas send), so PQ-19, migration-notice, INFORMATIONAL and funds-locked follow the rules; every cited check passed on the node."
  claims: "ef46bd62ccf8910a0109833685bc91c554a30a051873ea87c6be05a119ab3acd"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the user sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas send; the admin's signed withdrawal is vouched by the user's wallet when the admin calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the user sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas send; the admin's signed withdrawal is vouched by the user's wallet when the admin calls it first."
  claims: "ef46bd62ccf8910a0109833685bc91c554a30a051873ea87c6be05a119ab3acd"
related: []
---

## What happens

An admin can withdraw for a user who signed the request with ECDSA; a user whose account takes real code loses that path. The user can still call withdraw, but ETH leaves by a 2,300-gas transfer, locked unless the new code accepts one. It holds about 1.79 ETH and is not marked destroyed.

## Evidence

- [adminWithdraw](https://etherscan.io/address/0x0016d34783efcb7a693903e60fbe4c9c0d98f583#code) requires the ECDSA signature of the named user; [withdraw](https://etherscan.io/address/0x0016d34783efcb7a693903e60fbe4c9c0d98f583#code) pays the caller directly, ETH by send.

## Reviewer notes

### Mechanism

adminWithdraw (line 426, owner or admin only) hashes contract, token, amount, user and nonce and requires ecrecover of the signed hash to equal the named user (line 439), then pays the user, ETH by user.send. allowFuturesContractForUser (line 419) does the same for allowing a futures contract; userAllowFuturesContract (line 407) lets the user do it directly. withdraw (line 380) lets msg.sender take its available balance with no signature and no inactivity wait; ETH goes by msg.sender.send (line 389), 2,300 gas. owner() is a live EOA (nonce 921) and destroyed() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no path asks the signer's code; every recovery compares with the named user.
- Ruled out: Fixed gas: the recoveries use the Solidity ecrecover builtin with all gas.
- Ruled out: trade and cancelOrder (admin only) accept orders only by the maker's and taker's ECDSA signatures, with no direct call to place an order: a separate notice for the reader to weigh and link.
- Ruled out: Closed for good: destroyed() is false and the owner is a live EOA, so the admin paths can still run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
