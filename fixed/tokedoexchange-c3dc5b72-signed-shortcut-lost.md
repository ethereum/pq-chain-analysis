---
id: tokedoexchange-c3dc5b72-signed-shortcut-lost
format: 2
title: Tokedo users with real code trade only through a wallet that vouches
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
  address: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  name: TokedoExchange
  project: tokedo
  code: verified
  code_url: https://etherscan.io/address/0xc3dc5b72cba5922b95ebc81606b2581e577feca0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x644a7ba576a1132765625133d311419b72570053'
value:
  usd: 3098
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call a user's wallet to vouch before sending its signed trade or withdrawal; users can also exit with
  emergencyWithdraw.
evidence_level: source
checks:
- id: withdraw-sig
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  line: 260
  has: _v, _rs[0], _rs[1]) == _user, "invalid withdraw signature");
  says: adminWithdraw requires the ECDSA-recovered signer to be the user being paid
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-admin
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  line: 245
  has: public onlyAdmin returns (bool success)
  says: only an admin can call adminWithdraw
  for:
  - evidence-1
  - justification
  - what
- id: maker-sig
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  line: 390
  has: require(_addresses[i+3] == ecrecover(
  says: adminTrade requires each maker's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: taker-sig
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  line: 579
  has: require(_addresses[2] == ecrecover(
  says: adminTrade requires the taker's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: trade-admin
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  line: 300
  has: bytes32[] _rs) public onlyAdmin returns (bool success)
  says: only an admin can call adminTrade
  for:
  - evidence-1
  - justification
  - what
- id: admin-set
  call: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  fn: admins(address)(bool)
  args:
  - '0x23312923b35eec01f8fcf4d4fe059865628a1d3d'
  is: true
  says: the admin that relayed the contract's signed calls is still an admin at the block
  for:
  - what
- id: admin-eoa
  code: '0x23312923b35eec01f8fcf4d4fe059865628a1d3d'
  is: empty
  says: that admin is an account without code, which can still send transactions
  for:
  - what
- id: deposits
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  line: 214
  has: tokens[address(0)][_beneficiary] = tokens[address(0)][_beneficiary].add(msg.value);
  says: deposited ether is credited to the depositor's balance
  for:
  - what
  - whose
- id: fee-account
  call: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  fn: feeAccount()(address)
  is: '0xb4275b356edb7bdc32a2b3b80e5e57dac23943f1'
  says: the fee account at the block
  for:
  - whose
  - notes
- id: fee-eth
  call: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xb4275b356edb7bdc32a2b3b80e5e57dac23943f1'
  is: 0
  says: the fee account holds no ether balance in the exchange, so the ether held is users'
  for:
  - whose
- id: emergency-period
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  line: 228
  has: require(now.sub(lastActiveTransaction[msg.sender]) > inactivityReleasePeriod
  says: emergencyWithdraw pays the caller without a signature once it has been inactive longer than the release period
  for:
  - action
  - evidence-2
  - justification
  - what
- id: period
  call: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  fn: inactivityReleasePeriod()(uint256)
  is: 1209600
  says: the release period is two weeks at the block
  for:
  - evidence-2
  - what
- id: emergency-send
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  line: 234
  has: require(msg.sender.send(_amount), "msg.sender.send(_amount)");
  says: the direct exit pays ether by send, which forwards 2,300 gas
  for:
  - evidence-2
  - notes
- id: team
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  line: 81
  has: contract TokedoExchange is Ownable, Adminable {
  says: the verified source names the contract Tokedo's exchange
  for:
  - project
- id: gate
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  lines:
  - 61
  - 64
  has: require(admins[msg.sender] && msg.sender != owner
  says: only an account the owner listed as admin passes, and never the owner
  for:
  - what
  - justification
  - evidence-1
- id: signed-sender
  call: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  data: '0x7822383e000000000000000000000000c5d350b854a6cff0fc5a38a115a90c774dcae1b900000000000000000000000000000000000000000000000238fd42c5cf040000000000000000000000000000c6412c402908df5a37dc2f88ea607d7efb40bd2d0000000000000000000000000000000000000000000000000000016cb57bfc15000000000000000000000000000000000000000000000000000000000000001cf3c1d2cf7f1d6a90dd6e2b3fc6bb207628c636e923d7866811bcf8cf06f1dac1711d5dfc2cebfc09ed68edca0b8d8625228413e3420bf4e1575d81278d0cab740000000000000000000000000000000000000000000000000c2f74b6b870c7ce0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x23312923b35eec01f8fcf4d4fe059865628a1d3d'
  at: 8395339
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the last signed trade found, one block earlier, passes when its real sender sends it
  for:
  - notes
  - evidence-1
- id: signed-other
  call: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  data: '0x7822383e000000000000000000000000c5d350b854a6cff0fc5a38a115a90c774dcae1b900000000000000000000000000000000000000000000000238fd42c5cf040000000000000000000000000000c6412c402908df5a37dc2f88ea607d7efb40bd2d0000000000000000000000000000000000000000000000000000016cb57bfc15000000000000000000000000000000000000000000000000000000000000001cf3c1d2cf7f1d6a90dd6e2b3fc6bb207628c636e923d7866811bcf8cf06f1dac1711d5dfc2cebfc09ed68edca0b8d8625228413e3420bf4e1575d81278d0cab740000000000000000000000000000000000000000000000000c2f74b6b870c7ce0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  at: 8395339
  reverts_with: admins[msg.sender]
  says: the same call reverts when another account sends it
  for:
  - justification
  - evidence-1
  - notes
- id: signed-tx
  tx: '0xe8d4d1b6a7cd1dfd77d5289bf20f9f52d3a35a18bce2f81ce1e089d7a17d62dc'
  to: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  ok: true
  says: the last signed trade found on chain
  for:
  - notes
- id: fee-with
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  lines:
  - 269
  - 275
  has: tokens[_token][feeAccount] = tokens[_token][feeAccount].add(fee);
  says: an admin withdrawal credits its fee to feeAccount
  for:
  - notes
  - what
  - justification
  - action
- id: fee-trade
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  lines:
  - 508
  - 537
  has: tokens[_addresses[1]][feeAccount] = tokens[_addresses[1]][feeAccount].add(amount[4]);
  says: a settled trade credits its fees there too
  for:
  - notes
  - what
  - justification
  - action
- id: cap
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  lines:
  - 121
  - 123
  has: require(_expiry < 26 weeks
  says: an admin sets the idle wait, always under 26 weeks
  for:
  - what
  - evidence-2
- id: clock-admin
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  lines:
  - 161
  - 163
  has: lastActiveTransaction[_user] = now;
  says: an admin restarts a user's wait only after the user's signature passed
  for:
  - what
  - notes
- id: clock-adminw
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  line: 285
  has: lastActiveTransaction[_user] = now;
  says: adminWithdraw restarts it, also after the signature
  for:
  - notes
- id: clock-trade
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  lines:
  - 566
  - 595
  has: lastActiveTransaction[_addresses[2]] = now;
  says: so does adminTrade for both users
  for:
  - notes
- id: clock-ether
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  line: 216
  has: if(msg.sender == _beneficiary) lastActiveTransaction[msg.sender] = now;
  says: another account's ether deposit does not restart it
  for:
  - notes
- id: clock-token
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  line: 200
  has: if(tx.origin == _beneficiary) lastActiveTransaction[tx.origin] = now;
  says: another account's token deposit does not restart it
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c3dc5b72, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card describes a running exchange, but the relayer admin''s nonce has stayed at 43 since
    block 9,000,000 and the last recovery was in 2019. The card should say the exchange has been dormant since 2019,
    so in practice depositors'' working exit is already emergencyWithdraw, and a live owner could appoint a new admin
    to restart it.'
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokedoExchange (verified): the admin relays withdrawals and trades only with the user''s ECDSA signature;
    a user whose account takes real code loses those signed paths but keeps the direct emergencyWithdraw exit (after
    two idle weeks), which pays ether by send (2,300 gas), so impact funds-locked for ether: migration notice, INFORMATIONAL
    (PQ-19), down from the study''s LOW. The refuter objected that the card should call the exchange dormant, since its
    admin last acted in 2019: overruled, because no guard shuts the signed path (the admin is set and a key is presumed
    live) and the card states no activity, which no check could back. No edit.'
- who: reader-30
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: adminWithdraw/adminTrade require ecrecover == the named
    user (TokedoExchange.sol:260,390,579); emergencyWithdraw (226-241) pays unsigned after inactivityReleasePeriod (1209600
    at block), ether by send'
  claims: 05336e774b9734d9575f1239411277e7cf9ea14c2af7a09506bf9baf7c529314
- who: skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the user sends emergencyWithdraw itself after the idle period (no signature), so its code runs first
    and warms it for the 2,300-gas send; the admin''s signed withdrawal is vouched by the user''s wallet when the admin
    calls it first.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only a set party sends the signed call; its sender passes and another account reverts. Direct exit, wait cap and fee receiver are each backed by a check. Checks and header facts re-ran ok."
  claims: "d5d82c83f4c57166bdb90b5e7be2a9d3834a60557e7326da5958b81c7c6bbc07"
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: an admin sends adminTrade and adminWithdraw for the operator, whose fee account earns their fees (fee-with, fee-trade), so it calls the user's wallet first and the wallet vouches (the owner's sender rule, 2026-12-23); the user also sends emergencyWithdraw itself, with no signature, after a capped wait."
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only an admin sends adminTrade and adminWithdraw, which credit fees to feeAccount (fee-trade, fee-with); emergencyWithdraw pays without a signature after a capped wait"
  claims: "aedd7a7898cfe08b9e4ce1a4469abee9a7e5b4d97a235635976caeb8eaf39553"
related: []
---

## What happens

An admin settles trades and quick withdrawals on users' signatures, with fees for the operator. For a user with real code it calls the user's wallet first, which vouches. Without that both refuse it; emergencyWithdraw still pays the caller after an idle wait of 2 weeks now, under 26 at most.

## Evidence

- [adminTrade and adminWithdraw](https://etherscan.io/address/0xc3dc5b72cba5922b95ebc81606b2581e577feca0#code) can be sent only by an admin, and revert unless each user's signature recovers to that user.
- [emergencyWithdraw](https://etherscan.io/address/0xc3dc5b72cba5922b95ebc81606b2581e577feca0#code) pays the caller from its own balance after the idle wait, without a signature.

## Reviewer notes

### Mechanism

adminTrade (TokedoExchange.sol 300-598), adminWithdraw (245-289) and adminUpdateAccountActivity (154-165) are onlyAdmin (61-64). They require ecrecover to give each maker (390), the taker (579) and the user (161, 260). With real code at a user's account the recovery is empty and the call reverts. An admin sends these calls for the operator, which earns their fees (below): a refused call costs it the fee, so it calls the user's wallet first in the same transaction, and the wallet's vouch holds for the check. Covered, under the owner's sender rule of 2026-12-23.

The direct exit: emergencyWithdraw (226-241) pays msg.sender once inactivityReleasePeriod has passed since lastActiveTransaction: 1,209,600 s at the block, under 26 weeks at most (121-125, any admin). An admin cannot stretch it further for a user with real code: its three writes to that clock (163, 285, 566 and 595) come after the user's signature passed, and another account's deposits do not touch it (200, 216). ETH leaves by a 2,300-gas send (234) that the holder sends itself, so it is not a lock (#3455).

What the operator earns: trades (508-537) and admin withdrawals (269-275) credit fees to feeAccount, 0xb4275b35 at the block. The sending admin 0x23312923 is another account and the contract pays it nothing; the operator it sends for loses the fee when the check fails.

Use: the last signed trade found is of 21 August 2019 (block 8,395,340; a lead from XATU). Its sender is still an admin, so trades can be sent again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-vouch (the 2026-12-21 interim): the admin that sends the signed calls does it for the operator, which earns their fees and so loses by a refused call (the owner's sender rule, 2026-12-23).
- Ruled out: funds locked: emergencyWithdraw needs no signature, and its wait has a fixed upper limit.
- Ruled out: an ERC-1271 path for users with code: the four recoveries compare ecrecover directly.
- Ruled out: a fixed gas amount: the recoveries are plain Solidity ecrecover calls, which forward all gas.
- Ruled out: a signature another party relied on: the signatures are checked in the trade itself, and a refused trade moves nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: moved back to findings/ under the 2026-12-21 interim, pending the owner's sender ruling (#209). Impact funds-locked to liveness: the holder sends its own exit (#3455), whose wait is capped (#4311).
- 2026-12-23: back to fixed/ under the owner's sender rule (#4933, #4935): the operator earns the signed calls' fees, so it calls the user's wallet first; unfixed dropped.
