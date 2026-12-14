---
id: liquiditygaugev6-747a945f-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; approve still works directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x747a945f325bd2adc8d0f4c9622ce4fe4bdd9316'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x747a945f325bd2adc8d0f4c9622ce4fe4bdd9316#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, before moving an account to real code.
evidence_level: source
checks:
- id: supply
  call: '0x747a945f325bd2adc8d0f4c9622ce4fe4bdd9316'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x747a945f325bd2adc8d0f4c9622ce4fe4bdd9316'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: permit-src
  source: '0x747a945f325bd2adc8d0f4c9622ce4fe4bdd9316'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the ecrecover result with the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x747a945f325bd2adc8d0f4c9622ce4fe4bdd9316'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000aa'
  - 5
  - 4102444800
  - 28
  - '0xa6b0687655118f8594e75006ad9dc7c9f55fd019e86aaa729fd597a4188bc61a'
  - '0x270f805d69b54c652cf434ea9175f685f22a8c636c7eb7fed00342a8259c295b'
  is: true
  says: a valid signature by the owner is accepted
  for:
  - justification
  - what
- id: permit-1271
  call: '0x747a945f325bd2adc8d0f4c9622ce4fe4bdd9316'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - 5
  - 4102444800
  - 28
  - '0xa6b0687655118f8594e75006ad9dc7c9f55fd019e86aaa729fd597a4188bc61a'
  - '0x270f805d69b54c652cf434ea9175f685f22a8c636c7eb7fed00342a8259c295b'
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: an owner whose code returns the ERC-1271 magic value is refused with that signature
  for:
  - justification
  - what
- id: approve
  call: '0x747a945f325bd2adc8d0f4c9622ce4fe4bdd9316'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 5
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: a direct approve from a holder succeeds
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
- who: r-0x747a945f, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature test is ecrecover == _owner (LiquidityGaugeV6.vy:573); permit-ok accepts a valid signature, permit-1271 refuses a magic-value owner, approve works directly."
  claims: "c0309fac83ccbb29d5105bf56f0e62e90045f74cf901cedcf4b9082b24fa6c5e"
related: []
---

## What happens

Total supply reads 0 and the killed flag reads false. A valid permit signature is accepted. Permit recovers the signer with ecrecover only and asks no ERC-1271 contract; an owner whose code answers the magic value is still refused. A holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x747a945f325bd2adc8d0f4c9622ce4fe4bdd9316#code) compares the ecrecover result with the owner.

## Reviewer notes

### Mechanism

permit-src shows the recovered address compared with the owner. permit-ok shows a valid signature passes; permit-1271 shows an owner whose code answers the magic value with a bad signature reverts; approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: permit-1271 reverts for an owner whose code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
