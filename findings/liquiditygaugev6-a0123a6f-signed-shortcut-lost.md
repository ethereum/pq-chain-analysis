---
id: liquiditygaugev6-a0123a6f-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops for an owner that moves to real code; approve from that owner still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0123a6fa756b11ec50a50d6722cb308c51fa91c'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa0123a6fa756b11ec50a50d6722cb308c51fa91c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve directly instead of by permit signature before moving an account to real code.
evidence_level: source
checks:
- id: ec
  source: '0xa0123a6fa756b11ec50a50d6722cb308c51fa91c'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the ecrecover result with the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stub
  call: '0xa0123a6fa756b11ec50a50d6722cb308c51fa91c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '4102444800'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with code at the owner that is meant to answer the magic value, a bad permit signature still reverts
  for:
  - justification
  - what
- id: nostub
  call: '0xa0123a6fa756b11ec50a50d6722cb308c51fa91c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '4102444800'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same call without code at the owner reverts too
  for:
  - what
- id: direct
  call: '0xa0123a6fa756b11ec50a50d6722cb308c51fa91c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve from an owner holding code succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xa0123a6fa756b11ec50a50d6722cb308c51fa91c'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa0123a6f, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,_v,_r,_s)==_owner (LiquidityGaugeV6.vy:573); a stub owner answering the magic value still reverts, and approve from that owner succeeds."
  claims: "82b62984711a23bcdd3ec426aa846cfa1247c329f653e0b3cd3f39ba72ba40dd"
related: []
---

## What happens

Permit recovers the signer with ecrecover and requires it to equal the owner. An owner holding real code is not asked on any other path; its permit reverts, while its own approve works. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0xa0123a6fa756b11ec50a50d6722cb308c51fa91c#code) compares the ecrecover result with the owner.

## Reviewer notes

### Mechanism

ec: permit compares ecrecover's result with the owner. stub and nostub: the same permit call reverts with and without code at the owner that answers the magic value. direct: approve from that owner succeeds. supply: total supply reads 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 branch is read in permit: stub reverts like nostub.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
