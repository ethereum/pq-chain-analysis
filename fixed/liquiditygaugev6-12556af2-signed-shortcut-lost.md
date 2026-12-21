---
id: liquiditygaugev6-12556af2-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for such a holder; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12556af2d75ba853c498a810c029b8643a0ef181'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x12556af2d75ba853c498a810c029b8643a0ef181#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call instead of a permit signature once the holder's account takes
  real code.
evidence_level: source
checks:
- id: ec
  source: '0x12556af2d75ba853c498a810c029b8643a0ef181'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only if ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x12556af2d75ba853c498a810c029b8643a0ef181'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
  - what
- id: ok
  call: '0x12556af2d75ba853c498a810c029b8643a0ef181'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - 1000
  - 18446744073709551616
  - 27
  - '0x87fb25584af77a9afacfe011e16bfcf5edbec69a1325c0b0a796ba486084c22f'
  - '0x0a7ed33b86eb7fe3f2307a93ad74760c0cd4c0bb142b86aae44df97688a4e91a'
  says: 'a valid signature by the owner''s key is accepted: permit returns true'
  is: true
  for:
  - notes
- id: badplain
  call: '0x12556af2d75ba853c498a810c029b8643a0ef181'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - 1000
  - 18446744073709551616
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a garbage signature for an owner without code is refused
  reverts: true
  for:
  - notes
- id: badstub
  call: '0x12556af2d75ba853c498a810c029b8643a0ef181'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - 1000
  - 18446744073709551616
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same garbage signature is still refused when the owner has code that answers the ERC-1271 magic value
  reverts: true
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - evidence-1
  - what
- id: appr
  call: '0x12556af2d75ba853c498a810c029b8643a0ef181'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same owner, with that code, can still approve directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x12556af2d75ba853c498a810c029b8643a0ef181'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x12556af2d75ba853c498a810c029b8643a0ef181'
  fn: is_killed()(bool)
  is: false
  says: is_killed reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x12556af2, the row's refuter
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
    works; supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...)==_owner (LiquidityGaugeV6.vy:573), 1626ba7e absent, stub-code owner still refused, direct approve passes; supply 0, is_killed false read."
  claims: "cc32e50327b72864d2a5c86478b7c72169894ced0f42d038df4d8a78944e6bf9"
related: []
---

## What happens

The contract's permit accepts a signature only if ecrecover returns the owner; a holder whose account takes real code can no longer sign one. Direct approve still works. Total supply is 0 and is_killed reads false.

## Evidence

- [permit](https://etherscan.io/address/0x12556af2d75ba853c498a810c029b8643a0ef181#code) compares the ecrecover result with the owner and has no ERC-1271 branch.

## Reviewer notes

### Mechanism

ec: permit compares the ecrecover result with the owner. no1271 and badstub: no ERC-1271 selector in the code, and code at the owner that answers the magic value does not make a garbage signature pass (badplain gives the same refusal). ok: a valid signature passes. appr: the direct approve works from that owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: no1271 and badstub show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
