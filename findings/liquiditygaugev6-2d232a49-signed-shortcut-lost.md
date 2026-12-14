---
id: liquiditygaugev6-2d232a49-signed-shortcut-lost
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
  address: '0x2d232a49476b61c34ece99c953958de170cbebfd'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x2d232a49476b61c34ece99c953958de170cbebfd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve from your own account instead of permit once your account takes real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x2d232a49476b61c34ece99c953958de170cbebfd'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x2d232a49476b61c34ece99c953958de170cbebfd'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls the depositors' own LP tokens into the gauge
  for:
  - whose
- id: withdraw
  source: '0x2d232a49476b61c34ece99c953958de170cbebfd'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns LP tokens to the holder that deposited them
  for:
  - whose
- id: supply
  call: '0x2d232a49476b61c34ece99c953958de170cbebfd'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge token's total supply is 0
  for:
  - what
- id: killed
  call: '0x2d232a49476b61c34ece99c953958de170cbebfd'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed
  for:
  - what
- id: valid
  call: '0x2d232a49476b61c34ece99c953958de170cbebfd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xce4ea024c3b5cfdb39342f1ce94185addd231f2a5144785916e6461846cb5c47'
  - '0x75dcc5d9ad75057e986404dc9760fa72f1f1023e40dd05b5d68733118ffe476a'
  is: 'true'
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x2d232a49476b61c34ece99c953958de170cbebfd'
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
  - what
- id: stub
  call: '0x2d232a49476b61c34ece99c953958de170cbebfd'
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
  call: '0x2d232a49476b61c34ece99c953958de170cbebfd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: 'true'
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
- who: r-2d232a49, the row's refuter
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
  claims: "a87d38c2027d0cc1fe51cca4167ed90747adc6d2fae874a59f8d5b827fd2acd4"
related: []
---

## What happens

This Curve gauge token accepts a permit only if ECDSA recovers the owner; it never asks the owner through ERC-1271. A holder whose account takes real code loses permit, but approve from the holder still works. The gauge is not killed, but no gauge token exists yet, so the signed path is dormant.

## Evidence

- [permit](https://etherscan.io/address/0x2d232a49476b61c34ece99c953958de170cbebfd#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-712 digest, asserts ecrecover(digest, v, r, s) == _owner (line 573) and sets the allowance. The ERC1271 interface is declared and the docstring mentions it, but no function calls it. approve (lines 514-530) sets the allowance for msg.sender directly. deposit pulls LP tokens from the caller and credits the depositor (line 430); withdraw returns them to the holder (line 459). totalSupply is 0 and is_killed is false at the block, so the path is dormant until someone deposits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the stub check shows a junk signature is still refused when the owner's code answers the magic value; line 573 is the only signature check.
- Ruled out: a break with nobody migrating: permit forwards all gas to ecrecover (no fixed gas amount) and the dossier lists no failing replay.
- Ruled out: the direct path: approve from the holder sets the same allowance without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
