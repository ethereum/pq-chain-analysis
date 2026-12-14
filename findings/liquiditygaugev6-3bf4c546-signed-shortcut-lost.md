---
id: liquiditygaugev6-3bf4c546-signed-shortcut-lost
format: 2
title: Gauge token permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; approve from the holder still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve, not permit, from any holder account that has moved to real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls the depositor's LP tokens into the gauge
  for:
  - whose
- id: withdraw
  source: '0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns LP tokens to the depositor
  for:
  - whose
- id: supply
  call: '0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge token's total supply is 0
  for:
  - what
- id: killed
  call: '0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed
  for:
  - what
- id: lpbal
  call: '0xda12d298abe4e87c93cb1cc869a301d5e77658a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c'
  is: 0
  says: the gauge holds 0 of its LP token
  for:
  - what
- id: valid
  call: '0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xe197f46e4c7554b10fbdbe55fecdc3806c1a1c2d67bb683cc4c81ce835d59540'
  - '0x1080a8a22e80cded9a55f7752b8de783c6d038c2409f5af864bb5feb7f693b1c'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  says: a junk signature is refused with no code at the owner
  for:
  - justification
  - what
- id: stub
  call: '0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same junk signature is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: approve from the holder itself is accepted
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3bf4c546, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve gauge permit is ECDSA-only (ERC-1271 declared but never called),
    direct approve open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "0fa0b9b1e7efe53210f17a1652b0338cfce9b485a8afa4b50642daaaa420a910"
related: []
---

## What happens

This Curve gauge token accepts a permit only if ECDSA recovers the owner; it asks no ERC-1271 wallet. A holder whose account takes real code loses permit; approve from the holder still works, and an EIP-7702 delegation keeps working. No gauge token exists, so permit is dormant; deposits stay open.

## Evidence

- [permit](https://etherscan.io/address/0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-580) checks the owner is not zero and the deadline (line 559), builds the EIP-2612 digest and asserts that ecrecover returns the owner (line 573), then sets the allowance. There is no ERC-1271 branch despite the docstring mentioning ERC-1271. approve (line 514) sets the caller's allowance with no signature. deposit pulls LP tokens from the caller (line 430) and withdraw returns them to the caller (line 459), so whatever the gauge holds is its depositors'. At the block totalSupply is 0, the gauge holds no LP token, and is_killed is false; is_killed only stops CRV emissions in _checkpoint and does not gate deposit or permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the stub check gives the owner code that answers the ERC-1271 magic value, and a junk signature is still refused; line 573 is the only signature check.
- Ruled out: a rated issue under EIP-8151 alone: permit forwards no fixed gas amount to the recovery, and the dossier lists no replay that fails.
- Ruled out: a killed gauge: is_killed is false and gates only CRV emissions, not deposits or permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
