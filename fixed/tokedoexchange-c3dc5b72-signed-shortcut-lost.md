---
id: tokedoexchange-c3dc5b72-signed-shortcut-lost
format: 2
title: Tokedo users whose accounts take real code lose signed trades and withdrawals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves to real code; a direct withdrawal stays, but it sends ether with only
  2,300 gas.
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
impact: funds-locked
action: Tell depositors to withdraw before moving their accounts to real code; the direct exit sends ether with
  only 2,300 gas.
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
  - what
- id: maker-sig
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  line: 390
  has: require(_addresses[i+3] == ecrecover(
  says: adminTrade requires each maker's ECDSA signature
  for:
  - evidence-1
  - what
- id: taker-sig
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  line: 579
  has: require(_addresses[2] == ecrecover(
  says: adminTrade requires the taker's ECDSA signature
  for:
  - evidence-1
  - what
- id: trade-admin
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  line: 300
  has: bytes32[] _rs) public onlyAdmin returns (bool success)
  says: only an admin can call adminTrade
  for:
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
  says: emergencyWithdraw pays the caller without a signature once it has been inactive longer than the release
    period
  for:
  - action
  - evidence-2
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
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  line: 81
  has: contract TokedoExchange is Ownable, Adminable {
  says: the verified source names the contract Tokedo's exchange
  for:
  - project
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
  note: 'disagree: what-1: the card describes a running exchange, but the relayer admin''s nonce has stayed at 43
    since block 9,000,000 and the last recovery was in 2019. The card should say the exchange has been dormant since
    2019, so in practice depositors'' working exit is already emergencyWithdraw, and a live owner could appoint
    a new admin to restart it.'
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokedoExchange (verified): the admin relays withdrawals and trades only with the user''s ECDSA
    signature; a user whose account takes real code loses those signed paths but keeps the direct emergencyWithdraw
    exit (after two idle weeks), which pays ether by send (2,300 gas), so impact funds-locked for ether: migration
    notice, INFORMATIONAL (PQ-19), down from the study''s LOW. The refuter objected that the card should call the
    exchange dormant, since its admin last acted in 2019: overruled, because no guard shuts the signed path (the
    admin is set and a key is presumed live) and the card states no activity, which no check could back. No edit.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: adminWithdraw/adminTrade require ecrecover == the named user (TokedoExchange.sol:260,390,579); emergencyWithdraw (226-241) pays unsigned after inactivityReleasePeriod (1209600 at block), ether by send"
  claims: "05336e774b9734d9575f1239411277e7cf9ea14c2af7a09506bf9baf7c529314"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the user sends emergencyWithdraw itself after the idle period (no signature), so its code runs first and warms it for the 2,300-gas send; the admin's signed withdrawal is vouched by the user's wallet when the admin calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the user sends emergencyWithdraw itself after the idle period (no signature), so its code runs first and warms it for the 2,300-gas send"
  claims: "05336e774b9734d9575f1239411277e7cf9ea14c2af7a09506bf9baf7c529314"
related: []
---

## What happens

Tokedo's exchange holds users' deposits; its admin trades and withdraws them only with the user's ECDSA signature. A user whose account takes real code loses both; an EIP-7702 delegation still works. After two idle weeks the user can still withdraw directly, but ether comes by a 2,300-gas transfer.

## Evidence

- [adminWithdraw](https://etherscan.io/address/0xc3dc5b72cba5922b95ebc81606b2581e577feca0#code) and adminTrade require the recovered ECDSA signer to be the user named in the call.
- [emergencyWithdraw](https://etherscan.io/address/0xc3dc5b72cba5922b95ebc81606b2581e577feca0#code) pays the caller after two idle weeks; ether goes by send, with 2,300 gas.

## Reviewer notes

### Mechanism

adminWithdraw (lines 245-289, onlyAdmin) hashes the withdrawal, requires ecrecover of the prefixed hash to equal _user (line 260), then pays _user, ether by send (line 280). adminTrade (lines 300-598, onlyAdmin) requires each maker's order signature to recover to the maker (line 390) and the taker's trade signature to recover to the taker (line 579). adminUpdateAccountActivity (line 161) does the same for activity updates; updateAccountActivity is its direct form. emergencyWithdraw (lines 226-241) takes no signature: once lastActiveTransaction is older than inactivityReleasePeriod (1,209,600 s at the block; an admin can set it below 26 weeks), it pays the caller its balance, tokens by transfer, ether by msg.sender.send (2,300 gas). Under EIP-8151 a user whose account has real code can no longer trade or use the relayed withdrawal; tokens still leave by emergencyWithdraw, ether only if the new code accepts a 2,300-gas transfer. Admin 0x2331...1d3d, an account without code, still holds admins() = true at the block; owner 0x644a...0053 has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for users with code: the four recoveries (lines 161, 260, 390, 579) compare ecrecover with the address directly.
- Ruled out: a fixed gas amount: the recoveries are plain Solidity ecrecover calls, which forward all gas.
- Ruled out: a direct trade path: no function trades without both signatures; trading is lost for such a user, while funds keep the direct exit.
- Ruled out: dormancy closing the path: the dossier counts no calls in the 90 days to the block and recoveries end at block 8,395,340, but admin 0x2331...1d3d is still set and has no code, so the signed paths can run again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
