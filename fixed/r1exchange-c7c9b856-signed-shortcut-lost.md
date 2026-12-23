---
id: r1exchange-c7c9b856-signed-shortcut-lost
format: 2
title: R1Exchange users with real code trade only through a wallet that vouches
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if a user with real code does not vouch: the operator earns each fee, so it calls the wallet
  first.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  name: R1Exchange
  code: verified
  code_url: https://etherscan.io/address/0xc7c9b856d33651cc2bcd9e0099efa85f59f78302#code
  copies: 2
  family: 00b13f213357dba25d1c2854acd09013
  upgradeable: 'no'
  admin: '0xfe2d982f5b8f7281dd665f153a1b9f5bd64645e7'
value:
  usd: 273055
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Call a user's wallet to vouch before sending its signed trade or withdrawal; users can also exit with
  applyWithdraw and withdraw.
evidence_level: source
checks:
- id: maker
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 465
  has: v[0], r[0], s[0]) == makerOrder.user);
  says: the maker's order signature must recover to the maker
  for:
  - evidence-1
  - justification
  - what
- id: taker
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 466
  has: v[1], r[1], s[1]) == takerOrder.user);
  says: the taker's order signature must recover to the taker
  for:
  - evidence-1
  - justification
  - what
- id: adminw
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 334
  has: v, r, s) == param.user);
  says: adminWithdraw requires the user's recovered signature
  for:
  - evidence-1
  - justification
  - what
  - action
- id: apply
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 233
  has: function applyWithdraw(address token, uint256 amount, uint256 channelId) public {
  says: any user applies to withdraw by its own call
  for:
  - action
  - evidence-2
  - what
  - whose
- id: withdraw
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  lines:
  - 254
  - 258
  has: safeSub(block.timestamp, latestApply[token][msg.sender][channelId]) > applyWait);
  says: withdraw pays the caller once the wait since its application has passed, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: send
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 267
  has: require(msg.sender.send(amount));
  says: ETH leaves withdraw by send, which forwards 2,300 gas
  for:
  - notes
- id: adminsend
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 341
  has: require(param.user.send(param.amount));
  says: adminWithdraw also pays ETH by a 2,300-gas send
  for:
  - notes
- id: wait
  call: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  fn: applyWait()(uint256)
  is: '86400'
  says: the withdrawal wait is one day at the block
  for:
  - evidence-2
  - what
- id: cap
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 157
  has: require(lock <= 7 days);
  says: the wait is capped at seven days
  for:
  - evidence-2
  - what
- id: gate-trade
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 419
  has: onlyAdmin
  says: only an admin can send trade
  for:
  - what
  - justification
  - evidence-1
- id: gate-batch
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 535
  has: onlyAdmin
  says: only an admin can send batchTrade, which calls trade for each pair
  for:
  - justification
  - notes
- id: gate-adminw
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 314
  has: onlyAdmin
  says: only an admin can send adminWithdraw
  for:
  - what
  - justification
  - evidence-1
- id: gate
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  lines:
  - 105
  - 108
  has: require(admins[msg.sender]);
  says: anyone who is not an admin is refused
  for:
  - what
  - justification
  - evidence-1
- id: signed-sender
  call: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  data: '0xaf857a8400000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000260000000000000000000000000000000000000000000000000000000000000046000000000000000000000000000000000000000000000000000000000000004c000000000000000000000000000000000000000000000000000000000000005200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000047b28f365bf4cb38db4b6356864bde7bc4b3512900000000000000000000000047b28f365bf4cb38db4b6356864bde7bc4b3512900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b3ec4813cd621def0d8a40a060c640fb7234fcd0000000000000000000000000b3ec4813cd621def0d8a40a060c640fb7234fcd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000036f645abc5dd446bef60a014e6c0ce42fe07310000000000000000000000006f763046a20b6777af2ea496fc2fefa90db32e610000000000000000000000006f763046a20b6777af2ea496fc2fefa90db32e610000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000015e83eba78824000000000000000000000000000000000000000000000000ef2cccc038df7000000000000000000000000000000000000000000000000001a622556ab4aecc000000000000000000000000000000000000000000000000000000c698ca4b215000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5e0ff0000000000000000000000000000000000000000000000000000000005f5e0ff00000000000000000000000000000000000000000000000000000170093f7a5a000000000000000000000000000000000000000000000000000001700940cf310000000000000000000000000000000000000000000000b8f703127300d000000000000000000000000000000000000000000000000000000001a54e25fbc6000000000000000000000000000000000000000000000000065a53484374210033000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000017aad159386f93a0adbcecabd48a6f3116da62732fb4e0b7989bdafe7614890b754814339eeed2541969a83037bf5935fb71f08ee064389321ea361a4cf454b410000000000000000000000000000000000000000000000000000000000000001296a5d144d8e7997bf8a0b7844ceeabb1c487c67ebe24721da9e41040ee1537c7b4cf742b88abbb795eecbe44215fa813d2ebe2b31c29347ec9030e375542b51'
  from: '0x457804851eaf090dad4871f9609010c6868d99d4'
  at: 9407306
  is: 0x
  says: the last signed trade found, one block earlier, passes when its real sender sends it
  for:
  - notes
  - evidence-1
- id: signed-other
  call: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  data: '0xaf857a8400000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000260000000000000000000000000000000000000000000000000000000000000046000000000000000000000000000000000000000000000000000000000000004c000000000000000000000000000000000000000000000000000000000000005200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000047b28f365bf4cb38db4b6356864bde7bc4b3512900000000000000000000000047b28f365bf4cb38db4b6356864bde7bc4b3512900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b3ec4813cd621def0d8a40a060c640fb7234fcd0000000000000000000000000b3ec4813cd621def0d8a40a060c640fb7234fcd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000036f645abc5dd446bef60a014e6c0ce42fe07310000000000000000000000006f763046a20b6777af2ea496fc2fefa90db32e610000000000000000000000006f763046a20b6777af2ea496fc2fefa90db32e610000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000015e83eba78824000000000000000000000000000000000000000000000000ef2cccc038df7000000000000000000000000000000000000000000000000001a622556ab4aecc000000000000000000000000000000000000000000000000000000c698ca4b215000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5e0ff0000000000000000000000000000000000000000000000000000000005f5e0ff00000000000000000000000000000000000000000000000000000170093f7a5a000000000000000000000000000000000000000000000000000001700940cf310000000000000000000000000000000000000000000000b8f703127300d000000000000000000000000000000000000000000000000000000001a54e25fbc6000000000000000000000000000000000000000000000000065a53484374210033000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000017aad159386f93a0adbcecabd48a6f3116da62732fb4e0b7989bdafe7614890b754814339eeed2541969a83037bf5935fb71f08ee064389321ea361a4cf454b410000000000000000000000000000000000000000000000000000000000000001296a5d144d8e7997bf8a0b7844ceeabb1c487c67ebe24721da9e41040ee1537c7b4cf742b88abbb795eecbe44215fa813d2ebe2b31c29347ec9030e375542b51'
  from: '0x000000000000000000000000000000000000beef'
  at: 9407306
  reverts: true
  says: the same call reverts when another account sends it
  for:
  - justification
  - evidence-1
  - notes
- id: signed-tx
  tx: '0xcc77dfd2df544b0ee5f39763ade9da8a43e06fc0c298625ec8181b373d2c0fa2'
  to: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  ok: true
  says: the last signed trade found on chain
  for:
  - notes
- id: admin-now
  call: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  fn: admins(address)(bool)
  args:
  - '0x457804851eaf090dad4871f9609010c6868d99d4'
  is: true
  says: the account that sent it is still an admin at the block
  for:
  - what
  - notes
- id: fee-trade
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 524
  has: '[feeAccount][DEFAULT_CHANNEL_ID]'
  says: a settled order credits its fee to the listed fee account that the admin names
  for:
  - notes
  - what
  - justification
  - action
- id: fee-with
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 336
  has: '[param.feeAccount][DEFAULT_CHANNEL_ID]'
  says: an admin withdrawal credits its fee there too
  for:
  - notes
  - what
  - justification
  - action
- id: fee-listed
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  lines:
  - 113
  - 116
  has: require(feeAccounts[fa]);
  says: the fee account must be one the owner listed
  for:
  - notes
- id: fee-sender
  call: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  fn: feeAccounts(address)(bool)
  args:
  - '0x457804851eaf090dad4871f9609010c6868d99d4'
  is: false
  says: the sending admin is not a listed fee account
  for:
  - notes
- id: wait-setter
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 156
  has: function changeLockTime(uint lock) public onlyOwner
  says: the owner sets the wait
  for:
  - what
  - notes
- id: clock
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 237
  has: latestApply[token][msg.sender][channelId] = block.timestamp;
  says: only the user's own application starts its wait
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c7c9b856, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: R1Exchange: a user with real code loses signed trades but withdraws by its own calls; every ETH exit
    is a 2,300-gas send, so impact is funds-locked for code that refuses it. Re-rated MEDIUM to INFORMATIONAL, PQ-19.
    Refuter agreed with no objection.'
- who: skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the user sends applyWithdraw and withdraw itself after the wait (no signature), so its code runs first
    and warms it for the 2,300-gas send; the admin-submitted signed withdrawal is vouched by the user''s wallet when
    the admin calls it first.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only a set party sends the signed call; its sender passes and another account reverts. Direct exit, wait cap and fee receiver are each backed by a check. Checks and header facts re-ran ok."
  claims: "0c9609351aab0613175ad1bf8344ef4f36d1e2b6acc5ac52a2b3754a40afd375"
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: an admin sends trade and adminWithdraw for the operator, whose listed fee account earns their fees (fee-trade, fee-with), so it calls the user's wallet first and the wallet vouches (the owner's sender rule, 2026-12-23); the user also sends applyWithdraw and withdraw itself, with no signature."
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only an admin sends trade and adminWithdraw (gate, signed-other) and both credit fees to a listed fee account (fee-trade, fee-with); applyWithdraw and withdraw need no signature"
  claims: "eb2e09bd3f45b85a9365fcfefc955995cd7139f45e7a8c75cbe1bfa29b9324ac"
related: []
---

## What happens

An admin settles trades and quick withdrawals on users' signatures, with fees for the operator. For a user with real code it calls the user's wallet first, which vouches. Without that both refuse it; applyWithdraw, then withdraw, still pay the caller after a wait of 1 day now, 7 at most.

## Evidence

- [trade and adminWithdraw](https://etherscan.io/address/0xc7c9b856d33651cc2bcd9e0099efa85f59f78302#code) can be sent only by an admin, and revert unless each user's signature recovers to that user.
- [applyWithdraw, then withdraw](https://etherscan.io/address/0xc7c9b856d33651cc2bcd9e0099efa85f59f78302#code) pay the caller from its own balance after the wait, without a signature.

## Reviewer notes

### Mechanism

trade (R1Exchange.sol 412-470), batchTrade (529-539) and adminWithdraw (312-346) are onlyAdmin (105-108). trade requires ecrecover to give the maker (465) and the taker (466); adminWithdraw requires the user (334). With real code at a user's account the recovery is empty and the call reverts. An admin sends these calls for the operator, which earns their fees (below): a refused call costs it the fee, so it calls the user's wallet first in the same transaction, and the wallet's vouch holds for the check. Covered, under the owner's sender rule of 2026-12-23.

The direct exit: applyWithdraw (233-239) starts the wait and withdraw (254-272) pays msg.sender once applyWait has passed: 86,400 s at the block, at most 7 days (changeLockTime, 156-159, onlyOwner). Only the user's own applyWithdraw starts or restarts its wait; an admin can only shorten it (approveWithdraw, 243-248). ETH leaves by a 2,300-gas send (267) that the holder sends itself, so it is not a lock (#3455).

What the operator earns: a trade and an admin withdrawal credit fees to a listed fee account that the admin names (113-116, 336, 524), and to a channel's fee account (337, 525). The sending admin 0x45780485 is not a listed fee account and the contract pays it nothing; the operator it sends for loses the fee when the check fails.

Use: the last signed trade found is of 3 February 2020 (block 9,407,307; a lead from XATU). Its sender is still an admin and stop is false, so trades can be sent again.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no-vouch (the 2026-12-21 interim): the admin that sends the signed calls does it for the operator, which earns their fees and so loses by a refused call (the owner's sender rule, 2026-12-23).
- Ruled out: funds locked: withdraw needs no signature, and its wait has a fixed upper limit.
- Ruled out: an ERC-1271 path for users with code: trade and adminWithdraw compare ecrecover directly (lines 334, 465, 466).
- Ruled out: a signature another party relied on: the signatures are checked in the trade itself, and a refused trade moves nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: moved back to findings/ under the 2026-12-21 interim, pending the owner's sender ruling (#209). Impact funds-locked to liveness: the holder sends its own exit (#3455), whose wait is capped (#4311).
- 2026-12-23: back to fixed/ under the owner's sender rule (#4933, #4935): the operator earns the signed calls' fees, so it calls the user's wallet first; unfixed dropped.
