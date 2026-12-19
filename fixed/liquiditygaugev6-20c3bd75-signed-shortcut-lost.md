---
id: liquiditygaugev6-20c3bd75-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed approval only; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20c3bd758bc6e0e97633879d1d8408552ab93aea'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x20c3bd758bc6e0e97633879d1d8408552ab93aea#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code; signed permits stop
  for it.
evidence_level: source
checks:
- id: rec
  source: '0x20c3bd758bc6e0e97633879d1d8408552ab93aea'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: permitok
  call: '0x20c3bd758bc6e0e97633879d1d8408552ab93aea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x1ce3b8bb0aeb0cd8933e915efe57c23fbb910b47f3da55a2079cbd5fbdd80814'
  - '0x566d53a9b56d1965994dce5812f93a616ea2b9b26589c4751aa29d3a62073d6d'
  is: true
  says: a valid signature by a throwaway key's owner is accepted
  for:
  - notes
- id: stubpermit
  call: '0x20c3bd758bc6e0e97633879d1d8408552ab93aea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: 'an owner whose code answers the ERC-1271 magic value is not asked: the call reverts'
  for:
  - action
  - justification
  - what
- id: stubnocode
  call: '0x20c3bd758bc6e0e97633879d1d8408552ab93aea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  reverts: true
  says: the same call without code at the owner also reverts
  for:
  - what
- id: approve
  call: '0x20c3bd758bc6e0e97633879d1d8408552ab93aea'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: an account with code can call approve directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x20c3bd758bc6e0e97633879d1d8408552ab93aea'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x20c3bd758bc6e0e97633879d1d8408552ab93aea'
  fn: is_killed()(bool)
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
- who: r-0x20c3bd75, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); a stub owner with ERC-1271 code still reverts, direct approve works; supply 0 and is_killed false read."
  claims: "cc6d4a51381039288cec858f9a51187d06e45379cbc50a00f3953f66c3ea095c"
related: []
---

## What happens

The permit function approves a spender when the signature recovers to the owner; it has no ERC-1271 branch. A holder whose account takes real code loses signed permits but can still call approve directly. Total supply is 0 and no one holds a balance at the block; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x20c3bd758bc6e0e97633879d1d8408552ab93aea#code) requires the recovered address to equal the owner.

## Reviewer notes

### Mechanism

rec shows the permit function requires ecrecover to equal the owner. permitok shows a valid signature of a throwaway key passes. stubpermit and stubnocode show the same permit call for an owner address with ERC-1271-answering code, and without it, both revert. approve shows the direct call works from that account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: stubpermit reverts for an owner whose code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
