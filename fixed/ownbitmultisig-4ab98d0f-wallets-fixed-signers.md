---
id: ownbitmultisig-4ab98d0f-wallets-fixed-signers
format: 2
title: Ownbit multisig wallet locks its USDT once all owners take real code
status: confirmed
severity: INFORMATIONAL
justification: Only ECDSA signatures from three fixed owners move funds; the wallet locks once none can still sign.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f'
  name: OwnbitMultiSig
  code: verified
  code_url: https://etherscan.io/address/0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f#code
  copies: 15
  family: eb9e8fa4853bc643f08ca6ede020e083
  upgradeable: 'no'
value:
  usd: 987
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Because inactivity already dropped the required signatures to one, move the USDT out before all three owners
  take real code.
evidence_level: source
checks:
- id: spend
  source: '0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f'
  file: OwnbitMultiSig.sol
  lines:
  - 117
  - 126
  has: function spend(address destination, uint256 value, uint8[] memory vs, bytes32[] memory rs, bytes32[] memory
    ss, bytes calldata data) external {
  says: spend takes signature arrays and has no caller check
  for:
  - evidence-1
  - justification
  - what
- id: validsig
  source: '0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f'
  file: OwnbitMultiSig.sol
  lines:
  - 157
  - 175
  has: function _validSignature(address destination, uint256 value, uint8[] memory vs, bytes32[] memory rs, bytes32[]
    memory ss, bytes memory data) private returns (bool) {
  says: _validSignature recovers every signature and re-checks the active-owner count
  for:
  - evidence-1
- id: ecrec
  source: '0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f'
  file: OwnbitMultiSig.sol
  line: 166
  has: addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: noowners
  source: '0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f'
  file: OwnbitMultiSig.sol
  lines:
  - 79
  - 94
  has: function getOwners() public view returns (address[] memory) {
  says: getOwners and the neighboring view functions expose owners and required with no setter among them
  for:
  - justification
- id: reqnow
  call: '0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f'
  fn: getRequiredWithoutInactive()(uint256)
  is: 1
  says: only 1 signature is required right now
  for:
  - action
  - evidence-2
  - what
- id: thr
  call: '0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f'
  fn: getRequired()(uint256)
  is: 2
  says: the nominal requirement is 2 of 3 owners
  for:
  - what
- id: owners
  call: '0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f'
  fn: getOwners()(address[])
  is:
  - '0x49dd9f4c0b1d45ef6af5b49f529d719e385fcf22'
  - '0xc426d591ea383aaa92027c189ad7ef6efdd03977'
  - '0xcf21c149ab789a4b5ab869bfb73669fe8955faaa'
  says: the three fixed owners
  for:
  - what
  - whose
- id: o0
  code: '0x49dd9f4c0b1d45ef6af5b49f529d719e385fcf22'
  is: empty
  says: owner 0 has no code
  for:
  - justification
- id: o1
  code: '0xc426d591ea383aaa92027c189ad7ef6efdd03977'
  is: empty
  says: owner 1 has no code
  for:
  - justification
- id: o2
  code: '0xcf21c149ab789a4b5ab869bfb73669fe8955faaa'
  is: empty
  says: owner 2 has no code
  for:
  - justification
- id: inactive0
  call: '0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f'
  fn: getOwnerActiveTime(address)(uint256)
  args:
  - '0x49dd9f4c0b1d45ef6af5b49f529d719e385fcf22'
  is: 1691562347
  says: owner 0's last active timestamp
  for:
  - action
  - evidence-2
  - what
- id: inactive1
  call: '0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f'
  fn: getOwnerActiveTime(address)(uint256)
  args:
  - '0xc426d591ea383aaa92027c189ad7ef6efdd03977'
  is: 1691562347
  says: owner 1's last active timestamp
  for:
  - action
  - evidence-2
  - what
- id: inactive2
  call: '0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f'
  fn: getOwnerActiveTime(address)(uint256)
  args:
  - '0xcf21c149ab789a4b5ab869bfb73669fe8955faaa'
  is: 1691134583
  says: owner 2's last active timestamp
  for:
  - action
  - evidence-2
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's timestamp, more than MAX_INACTIVE_TIME (35,942,400s) past every owner's last active time
  for:
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f'
  is: '988306066'
  says: the wallet holds about 988.3 USDT
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-4ab98d0f, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ownbit multisig (USDT): three fixed owners, spend() never checks the caller; all three are past
    the inactivity window, so one signature suffices today, and it locks only once all three owners take real code.
    No setter in the verified source. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the three owners lose; anyone, an owner included, sends spend (OwnbitMultiSig.sol:117, no caller check) after calling the signing owners' wallets, which vouch for the signatures _validSignature recovers (line 166); the payout is a full-gas call to the signed destination (line 122)."
related: []
---

## What happens

This wallet pays out when enough of its three fixed owners sign with ECDSA; spend() never checks who calls it. All three owners have been inactive over a year, so today just one signature suffices; funds lock only once all three owner accounts take real code.

## Evidence

- [spend()](https://etherscan.io/address/0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f#code) requires getRequiredWithoutInactive() distinct ECDSA signatures and never reads msg.sender.
- [getRequiredWithoutInactive()](https://etherscan.io/address/0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f#code) returns 1: all three owners passed MAX_INACTIVE_TIME without a fresh signature.

## Reviewer notes

### Mechanism

spend (lines 117-126) requires _validSignature on the destination, value and data, then calls out. _validSignature (lines 157-175) recovers each of the caller-supplied signatures with ecrecover (line 166), requires the recovered addresses to be distinct existing owners (_distinctOwners, lines 178-195), refreshes their active timestamps, then requires the count to be at least getRequiredWithoutInactive() -- computed again after the refresh. No line in spend or _validSignature reads msg.sender: a relayer can submit anyone's gathered signatures. getRequiredWithoutInactive (lines 135-153) counts owners whose active timestamp is within MAX_INACTIVE_TIME (35,942,400s) of block.timestamp; with none active it still requires 1. At this block all three owners' active timestamps are already more than MAX_INACTIVE_TIME behind the block timestamp, so only 1 signature is required right now. Under EIP-8151 an owner whose account takes real code can no longer be recovered; no function replaces an owner or lowers the active-owner floor below 1, so the wallet locks only once all three owners' accounts have real code (an EIP-7702 delegation still recovers).

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: A direct call by an owner replacing a signature: spend() and _validSignature never reference msg.sender; only the recovered addresses are checked.
- Ruled out: An ERC-1271 path for an owner with code: the verified source has no isValidSignature function.
- Ruled out: A way to replace an owner or required count: getOwners and getRequired have no setter in the source; active() only refreshes an owner's own timestamp.
- Ruled out: The other 14 addresses running this code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
