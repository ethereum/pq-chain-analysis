---
id: liquiditygaugev6-3ba9d879-signed-shortcut-lost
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
  address: '0x3ba9d8792fa703ea21b6120e675aa34bda836aeb'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x3ba9d8792fa703ea21b6120e675aa34bda836aeb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve from the holder's own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x3ba9d8792fa703ea21b6120e675aa34bda836aeb'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x3ba9d8792fa703ea21b6120e675aa34bda836aeb'
  fn: name()(string)
  is: Curve.fi cvcrvUSD Gauge Deposit
  says: the token names itself a Curve gauge deposit
  for:
  - what
- id: supply
  call: '0x3ba9d8792fa703ea21b6120e675aa34bda836aeb'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge token exists at this address
  for:
  - what
- id: lpbal
  call: '0xecd491fc3d97e3b7be01e4175ece7f91829aaef8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3ba9d8792fa703ea21b6120e675aa34bda836aeb'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - notes
- id: killed
  call: '0x3ba9d8792fa703ea21b6120e675aa34bda836aeb'
  fn: is_killed()(bool)
  is: true
  says: the gauge is killed
  for:
  - what
- id: killrate
  source: '0x3ba9d8792fa703ea21b6120e675aa34bda836aeb'
  file: LiquidityGaugeV6.vy
  lines:
  - 241
  - 243
  has: rate = 0
  says: when killed, the checkpoint sets the CRV rate to zero
  for:
  - what
- id: valid
  call: '0x3ba9d8792fa703ea21b6120e675aa34bda836aeb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xa3630f4cc8346278fe2a1d4e52f2bfd89a6e3896b6aa50550b8bf0b15c721976'
  - '0x6a775dd642ba287fb154f390e236199b23fb0374c573b454e2a742a7e83c4bbc'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x3ba9d8792fa703ea21b6120e675aa34bda836aeb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xa3630f4cc8346278fe2a1d4e52f2bfd89a6e3896b6aa50550b8bf0b15c721976'
  - '0xa3630f4cc8346278fe2a1d4e52f2bfd89a6e3896b6aa50550b8bf0b15c721976'
  reverts: true
  says: a junk signature is refused with no code at the owner
  for:
  - what
- id: stub
  call: '0x3ba9d8792fa703ea21b6120e675aa34bda836aeb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xa3630f4cc8346278fe2a1d4e52f2bfd89a6e3896b6aa50550b8bf0b15c721976'
  - '0xa3630f4cc8346278fe2a1d4e52f2bfd89a6e3896b6aa50550b8bf0b15c721976'
  reverts: true
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same junk signature is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x3ba9d8792fa703ea21b6120e675aa34bda836aeb'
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
- who: r-3ba9d879, the row's refuter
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
  claims: "f357669998445af0596ca7c51dbf401bbafea0f4435476bd73d625d6ba004a00"
related: []
---

## What happens

This Curve gauge token accepts a permit only when ECDSA recovers the owner, with no ERC-1271 branch. A holder whose account takes real code loses permit; approve from the holder still works. No token exists yet, so permit is dormant; the gauge is killed, which stops only its CRV rewards.

## Evidence

- [permit](https://etherscan.io/address/0x3ba9d8792fa703ea21b6120e675aa34bda836aeb#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-580) checks the owner is set and the deadline, builds the EIP-2612 digest and asserts ecrecover equals the owner (line 573), then sets the allowance. The ERC1271 interface is declared (line 28) but never called. approve (line 514) sets the caller's allowance with no signature. is_killed is read only in _checkpoint (lines 237-247), where it sets the CRV rate to zero; deposit, withdraw, approve and permit do not read it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the stub call shows an owner whose code answers the magic value is still refused, and line 573 is the only check.
- Ruled out: a closed path: is_killed gates only the CRV rate, and deposit does not read it, so tokens can still be minted and permit used.
- Ruled out: holdings: totalSupply is 0 and the gauge holds none of its LP token 0xecd491fc3d97e3b7be01e4175ece7f91829aaef8 (lpbal); no reward tokens are registered (reward_count 0).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
