---
id: tokedoexchange-c3dc5b72-signed-shortcut-lost
format: 2
title: "Tokedo ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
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
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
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
  for: [action, evidence-2, justification, what, notes]
- id: team
  source: '0xc3dc5b72cba5922b95ebc81606b2581e577feca0'
  file: TokedoExchange.sol
  line: 81
  has: contract TokedoExchange is Ownable, Adminable {
  says: the verified source names the contract Tokedo's exchange
  for:
  - project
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "d2964015168d1e696e8841eaa46840c5d21d01272d1f83fbcfc3504cdc9e28d1"
related: []
---

## What happens

The direct withdrawal opens after two idle weeks. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [adminWithdraw](https://etherscan.io/address/0xc3dc5b72cba5922b95ebc81606b2581e577feca0#code) and adminTrade require the recovered ECDSA signer to be the user named in the call.
- [emergencyWithdraw](https://etherscan.io/address/0xc3dc5b72cba5922b95ebc81606b2581e577feca0#code) pays the caller after two idle weeks; ether goes by send, with 2,300 gas.

## Reviewer notes

### Mechanism

The direct withdrawal opens after two idle weeks. The direct exit pays ether by send, which forwards 2,300 gas. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
