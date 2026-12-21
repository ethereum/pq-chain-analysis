---
id: liquiditygaugev6-0e3a6f6d-signed-shortcut-lost
format: 2
title: Gauge token permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; the direct approve still works
  for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e3a6f6de545cfb873a5fc8e181792718bde9504'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x0e3a6f6de545cfb873a5fc8e181792718bde9504#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: ecrec
  source: '0x0e3a6f6de545cfb873a5fc8e181792718bde9504'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x0e3a6f6de545cfb873a5fc8e181792718bde9504'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit requires the deadline not to have passed
  for:
  - what
- id: supply
  call: '0x0e3a6f6de545cfb873a5fc8e181792718bde9504'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at this address
  for:
  - what
- id: valid
  call: '0x0e3a6f6de545cfb873a5fc8e181792718bde9504'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x8259b7da8d369f0ef4446bd54b039cf2f4dc59641f9225b7e3692a3d6fb3774a'
  - '0x6700e458e9008bb51ae1f22cb7a7b95f391139dd8b6c54e98b521efae749cefa'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x0e3a6f6de545cfb873a5fc8e181792718bde9504'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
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
  call: '0x0e3a6f6de545cfb873a5fc8e181792718bde9504'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same junk signature is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x0e3a6f6de545cfb873a5fc8e181792718bde9504'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: true
  says: approve from the holder itself is accepted
  for:
  - justification
  - what
- id: killed
  call: '0x0e3a6f6de545cfb873a5fc8e181792718bde9504'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not marked killed at the block
  for:
  - what
- id: deposit
  source: '0x0e3a6f6de545cfb873a5fc8e181792718bde9504'
  file: LiquidityGaugeV6.vy
  line: 407
  has: 'def deposit(_value: uint256'
  says: the gauge has an external deposit function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x0e3a6f6d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''No token exists yet / dormant'' is wrong: gauge is initialized and not killed, deposits
    are open; say supply is zero today but deposits are open (the card was edited after this answer)'
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ECDSA recovery equal to the owner, approve
    works; supply 0 and the gauge not killed; the refuter''s objection (the card called the path dormant from total
    supply 0 alone, but deposit is open or the gauge is live but empty) was fixed by the author with checks that
    read the killed flag.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); stub check shows no ERC-1271 branch; supply 0, is_killed false, deposit (line 407) ungated by the flag: live but empty."
  claims: "d34774444f21557662f6cfa10a4f91bd733c0aa6b203f80e7ed5258fec695cd2"
related: []
---

## What happens

The token accepts a permit only if ECDSA recovers the owner; it has no ERC-1271 branch. A holder whose account takes real code loses permit; approve from the holder still works. Total supply is 0 and the gauge is not killed, with a deposit function: the signed path is live but empty.

## Evidence

- [permit](https://etherscan.io/address/0x0e3a6f6de545cfb873a5fc8e181792718bde9504#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

ecrec: permit accepts only an ECDSA recovery equal to the owner. valid: a signature by a throwaway key passes. stub: the same call with a junk signature reverts with and without an owner whose code answers the magic value. supply: totalSupply is zero. killed: is_killed is false. deposit: the contract has a deposit function. deadline: the only other guard read is the deadline.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: stub shows an owner answering the magic value is not accepted (ecrec shows no other branch).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
