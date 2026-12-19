---
id: liquiditygaugev6-5e5bf664-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses permit; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e5bf6647aed285eb1305b99daed4502d3af7350'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x5e5bf6647aed285eb1305b99daed4502d3af7350#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve, not permit, before moving an account to real code.
evidence_level: source
checks:
- id: supply
  call: '0x5e5bf6647aed285eb1305b99daed4502d3af7350'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x5e5bf6647aed285eb1305b99daed4502d3af7350'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: name
  call: '0x5e5bf6647aed285eb1305b99daed4502d3af7350'
  fn: name()(string)
  is: Curve.fi rev sFRAX Gauge Deposit
  says: the token's name
  for:
  - notes
- id: ecr
  source: '0x5e5bf6647aed285eb1305b99daed4502d3af7350'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature that recovers to the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x5e5bf6647aed285eb1305b99daed4502d3af7350'
  file: LiquidityGaugeV6.vy
  line: 513
  has: '@external'
  says: approve is the holder's direct call
  for:
  - notes
- id: valid
  call: '0x5e5bf6647aed285eb1305b99daed4502d3af7350'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '99999999999'
  - '28'
  - '0x91505930b1bc0902f87b99e6d0f0a488d40bfb25f227ac76c4d972c1bb42dd29'
  - '0x3b74a7421283ce63fbfbaa882d182538e54a14f5cfb6da64c316811fdc0faa07'
  is: 'true'
  says: a valid owner signature is accepted (owner has no code)
  for:
  - notes
- id: wrong
  call: '0x5e5bf6647aed285eb1305b99daed4502d3af7350'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '99999999999'
  - '27'
  - '0xd3643a713741c40b087700895e34cc8e3d5c5f2d2bb1d48a54cbb3c1c567a9d0'
  - '0x3bfb3d7529c2d209ae292c5d9ed0ff6ea7766b1b8e5da9ddf32ffb1cab530737'
  reverts: true
  says: a signature by another key is refused for the same owner
  for:
  - notes
- id: wrong-stub
  call: '0x5e5bf6647aed285eb1305b99daed4502d3af7350'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '99999999999'
  - '27'
  - '0xd3643a713741c40b087700895e34cc8e3d5c5f2d2bb1d48a54cbb3c1c567a9d0'
  - '0x3bfb3d7529c2d209ae292c5d9ed0ff6ea7766b1b8e5da9ddf32ffb1cab530737'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: 'same call with code at the owner answering the ERC-1271 magic value: still refused, so the owner is never
    asked'
  for:
  - action
  - justification
  - what
- id: direct
  call: '0x5e5bf6647aed285eb1305b99daed4502d3af7350'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: 'true'
  says: the holder's own approve call works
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
- who: r-0x5e5bf664, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) asserts ecrecover == _owner with no ERC-1271 call; wrong vs wrong-stub both revert, approve works, supply 0 and is_killed false read."
  claims: "c983410838f3ce35ad5e63782874df55879c86b91bc104996fa827993d3e5ad6"
related: []
---

## What happens

permit accepts a signature only if it recovers to the owner, and never asks an owner that has code. A holder whose account takes real code can no longer sign permits; approve still works. Total supply is 0 and the killed flag reads false, so no one holds a balance yet.

## Evidence

- [permit](https://etherscan.io/address/0x5e5bf6647aed285eb1305b99daed4502d3af7350#code) requires the recovered address to equal the owner.

## Reviewer notes

### Mechanism

ecr: permit's only signature check is the recovery compared with the owner. wrong-stub: with ERC-1271-answering code at the owner, a signature by another key is still refused, unlike valid.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for owners with code: wrong-stub shows a refusal with the stub in place, wrong the same without it, valid accepted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
