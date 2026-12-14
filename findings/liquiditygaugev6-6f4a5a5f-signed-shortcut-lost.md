---
id: liquiditygaugev6-6f4a5a5f-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only an ECDSA match; the holder's own approve still works, so only the signed route
  is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f4a5a5f4de2d09d608209c3620ad2c5beda0ed4'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x6f4a5a5f4de2d09d608209c3620ad2c5beda0ed4#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct call before moving the account to real code, instead of relying on a signed
  permit.
evidence_level: source
checks:
- id: ecrec
  source: '0x6f4a5a5f4de2d09d608209c3620ad2c5beda0ed4'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the signature is accepted only if ECDSA recovery equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x6f4a5a5f4de2d09d608209c3620ad2c5beda0ed4'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: assert _owner != empty(address)
  says: before the recovery the function asks only for a non-zero owner and an unexpired deadline
  for:
  - notes
- id: supply
  call: '0x6f4a5a5f4de2d09d608209c3620ad2c5beda0ed4'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x6f4a5a5f4de2d09d608209c3620ad2c5beda0ed4'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: pstub
  call: '0x6f4a5a5f4de2d09d608209c3620ad2c5beda0ed4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000a11ce'
  - '0x00000000000000000000000000000000000b0b01'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with code at the owner that answers the ERC-1271 magic value, permit still reverts
  for:
  - justification
  - what
- id: pnostub
  call: '0x6f4a5a5f4de2d09d608209c3620ad2c5beda0ed4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000a11ce'
  - '0x00000000000000000000000000000000000b0b01'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same call without that code reverts the same way
  for:
  - what
- id: astub
  call: '0x6f4a5a5f4de2d09d608209c3620ad2c5beda0ed4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000b0b01'
  - '1'
  from: '0x00000000000000000000000000000000000a11ce'
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: the same account, with that code, can approve directly
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x6f4a5a5f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature check is assert ecrecover(...) == _owner (LiquidityGaugeV6.vy:573), no ERC-1271 call in source; approve from a code account succeeds (astub); supply 0, killed false read."
  claims: "d1650125695216b1a2fafa65f77bbc3d9a88625449b0b3d87b820cf2ec5e9d2c"
related: []
---

## What happens

Total supply is 0 and the killed flag reads false. Permit accepts a signature only if ECDSA recovery returns the owner; no ERC-1271 call is made. An owner whose account takes real code loses permit, but its own approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0x6f4a5a5f4de2d09d608209c3620ad2c5beda0ed4#code) requires the ECDSA recovery to equal the owner.
- [approve](https://etherscan.io/address/0x6f4a5a5f4de2d09d608209c3620ad2c5beda0ed4#code) sets the allowance for the caller directly.

## Reviewer notes

### Mechanism

ecrec shows the signature check. pstub and pnostub: the same permit call reverts both with and without code at the owner that answers the ERC-1271 magic value, so that code is not asked. astub: approve from that same account succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A path asking ERC-1271 for owners with code: pstub and pnostub revert alike with an owner that answers the magic value.
- Ruled out: A guard that closes permit: guards shows only the owner and deadline checks before the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
