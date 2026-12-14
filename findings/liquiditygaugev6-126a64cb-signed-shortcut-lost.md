---
id: liquiditygaugev6-126a64cb-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for an account with real code; approve still works for the holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x126a64cb87ed4864a966b4f103431f95c15f436b'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x126a64cb87ed4864a966b4f103431f95c15f436b#code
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
  source: '0x126a64cb87ed4864a966b4f103431f95c15f436b'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA recovery to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: stub
  call: '0x126a64cb87ed4864a966b4f103431f95c15f436b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 4102444800
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with code answering the magic value at the owner, a permit with an invalid signature still reverts
  for:
  - justification
  - what
- id: nostub
  call: '0x126a64cb87ed4864a966b4f103431f95c15f436b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 4102444800
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same permit call without code at the owner reverts too
  for:
  - justification
  - what
- id: approve
  call: '0x126a64cb87ed4864a966b4f103431f95c15f436b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the owner's direct approve succeeds while it has code
  for:
  - justification
  - what
- id: supply
  call: '0x126a64cb87ed4864a966b4f103431f95c15f436b'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x126a64cb87ed4864a966b4f103431f95c15f436b'
  fn: is_killed()(bool)
  args: []
  is: true
  says: is_killed reads true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x126a64cb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ECDSA recovery equal to the owner, approve
    works; supply 0, killed flag true; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) only asserts ecrecover == _owner; stub/nostub revert identically, approve works, totalSupply 0 and is_killed true read."
  claims: "942e8b7d16a938e145ac1036f506e3c95a898e74ed4e8ac2c2dfd4820658b97e"
related: []
---

## What happens

The token's permit accepts a signature only if ECDSA recovery returns the owner; it never asks the owner's account. A holder whose account takes real code loses permit; approve from the holder still works. Total supply is 0 and is_killed reads true.

## Evidence

- [permit](https://etherscan.io/address/0x126a64cb87ed4864a966b4f103431f95c15f436b#code) requires the ECDSA recovery to equal the owner.

## Reviewer notes

### Mechanism

ecrec: permit's recovered address must equal the owner argument. stub and nostub: the same permit call with an invalid signature reverts both with and without code answering the magic value at the owner. approve: the holder's direct call returns true. supply and killed: the state read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: stub and nostub revert identically, so the owner is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
