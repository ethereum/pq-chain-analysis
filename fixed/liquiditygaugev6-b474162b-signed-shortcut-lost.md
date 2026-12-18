---
id: liquiditygaugev6-b474162b-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost for such a holder; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb474162b8b733fbf2bf983d0b46f750f831cffe1'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xb474162b8b733fbf2bf983d0b46f750f831cffe1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with the direct approve call before moving an account to real code; permit then stops for
  it.
evidence_level: source
checks:
- id: name
  source: '0xb474162b8b733fbf2bf983d0b46f750f831cffe1'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source names the contract LiquidityGaugeV6
  for:
  - name
- id: ec
  source: '0xb474162b8b733fbf2bf983d0b46f750f831cffe1'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature that recovers to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitfn
  source: '0xb474162b8b733fbf2bf983d0b46f750f831cffe1'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the signed function is permit
  for:
  - evidence-1
  - what
- id: approvefn
  source: '0xb474162b8b733fbf2bf983d0b46f750f831cffe1'
  file: LiquidityGaugeV6.vy
  line: 514
  has: def approve(
  says: the direct function is approve
  for:
  - justification
  - what
- id: valid
  call: '0xb474162b8b733fbf2bf983d0b46f750f831cffe1'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c85ee174e79e4fc6b476984ac83492acb4425a0716edf6006c79ba45d9f6a3c4b75122c3c7b1dbf6aa0c5b6a1ef77aa4adcd0cf06bca770deae1e54e7348b71e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: permit returns true for a valid signature of a throwaway owner
  for:
  - what
- id: badplain
  call: '0xb474162b8b733fbf2bf983d0b46f750f831cffe1'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c85ee174e79e4fc6b476984ac83492acb4425a0716edf6006c79ba45d9f6a3c4babababababababababababababababababababababababababababababababab'
  reverts: true
  says: permit reverts for a bad signature when the owner has no code
  for:
  - what
- id: badstub
  call: '0xb474162b8b733fbf2bf983d0b46f750f831cffe1'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c85ee174e79e4fc6b476984ac83492acb4425a0716edf6006c79ba45d9f6a3c4babababababababababababababababababababababababababababababababab'
  override:
    '0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: permit still reverts for the same bad signature when the owner holds code that answers the ERC-1271 magic
    value
  for:
  - what
- id: approvestub
  call: '0xb474162b8b733fbf2bf983d0b46f750f831cffe1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '5'
  from: '0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c'
  override:
    '0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve works from an owner address that holds that code
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xb474162b8b733fbf2bf983d0b46f750f831cffe1'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xb474162b8b733fbf2bf983d0b46f750f831cffe1'
  fn: is_killed()(bool)
  args: []
  is: false
  says: the killed flag reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb474162b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:534-573) only asserts ecrecover == _owner after owner!=0 and deadline guards; approve (514) is direct; badstub reverts with ERC-1271 stub."
  claims: "fbe2c647d0ef43bb4c41bc4c6fac2e669fcbf94a4c7b3a51f71b186aebca4d73"
related: []
---

## What happens

Permit accepts a signature only if it recovers to the owner; an owner holding code that answers ERC-1271 is not asked. Holders whose accounts take real code lose permit; the direct approve call still works. Total supply reads 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xb474162b8b733fbf2bf983d0b46f750f831cffe1#code) requires the recovered address to equal the owner.

## Reviewer notes

### Mechanism

ec shows the recovery compared with the owner; valid, badplain and badstub show a valid signature passes and the same bad signature reverts with or without ERC-1271-answering code at the owner; approvestub shows the direct call works from such an owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: badstub reverts where an ERC-1271 check would accept.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
