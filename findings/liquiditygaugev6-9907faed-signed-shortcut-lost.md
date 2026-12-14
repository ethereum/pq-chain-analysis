---
id: liquiditygaugev6-9907faed-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only an ECDSA signature that recovers to the owner; approve still works. Nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9907faed132a7bdb1f0dfd98b19248bb4ca983cb'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x9907faed132a7bdb1f0dfd98b19248bb4ca983cb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve directly from the account before moving it to real code; permit signatures stop working for
  it.
evidence_level: source
checks:
- id: permit-src
  source: '0x9907faed132a7bdb1f0dfd98b19248bb4ca983cb'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA recovery to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x9907faed132a7bdb1f0dfd98b19248bb4ca983cb'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x9907faed132a7bdb1f0dfd98b19248bb4ca983cb'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: good
  call: '0x9907faed132a7bdb1f0dfd98b19248bb4ca983cb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xAFcDb65850c49723AD4FD3e2c847bdFBAa49Be66'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '1099511627775'
  - '28'
  - '0x7cda88865b3b506a900ab4d72a7ebdea469997849de05d9a31bc322d226acfa7'
  - '0x02158dcedd5c91a56868ba132a091070b5840f2b48b1ac64544fbe525381b90b'
  is: 'true'
  says: a valid signature of the owner is accepted
  for:
  - what
- id: bad
  call: '0x9907faed132a7bdb1f0dfd98b19248bb4ca983cb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xAFcDb65850c49723AD4FD3e2c847bdFBAa49Be66'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '1099511627775'
  - '27'
  - '0x9f7a8dd7d8c0be71be01bb3ce7735792b40af2b554b36ade859a0b0669872806'
  - '0x55a9b291e18d98a25b2052a1fe72fb1a5b8dcb7c1e5fa4b16aeff863d7222f12'
  reverts: true
  says: a signature by another key is refused
  for:
  - what
- id: stub-bad
  call: '0x9907faed132a7bdb1f0dfd98b19248bb4ca983cb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xAFcDb65850c49723AD4FD3e2c847bdFBAa49Be66'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '1099511627775'
  - '27'
  - '0x9f7a8dd7d8c0be71be01bb3ce7735792b40af2b554b36ade859a0b0669872806'
  - '0x55a9b291e18d98a25b2052a1fe72fb1a5b8dcb7c1e5fa4b16aeff863d7222f12'
  override:
    '0xafcdb65850c49723ad4fd3e2c847bdfbaa49be66':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same bad signature is still refused when the owner holds code that answers the magic value
  for:
  - justification
  - what
- id: approve
  call: '0x9907faed132a7bdb1f0dfd98b19248bb4ca983cb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  from: '0xAFcDb65850c49723AD4FD3e2c847bdFBAa49Be66'
  is: 'true'
  says: the holder approves directly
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
- who: r-0x9907faed, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == _owner (LiquidityGaugeV6.vy:573); good/bad/stub-bad calls show ECDSA-only, approve works, supply 0 and is_killed false read."
  claims: "6cd37671e5172f8eb7e156a9f199438d1fd43830a30105bbcd74f18dd76a9dd1"
related: []
---

## What happens

The gauge's permit accepts a signature only if ECDSA recovers the owner. An owner whose account takes real code can no longer approve that way; approve still works. Total supply is 0; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x9907faed132a7bdb1f0dfd98b19248bb4ca983cb#code) compares the ECDSA recovery with the owner.

## Reviewer notes

### Mechanism

permit-src: the recovered address must equal the owner. good: a valid signature is accepted; bad: another key's signature reverts; stub-bad: the same bad call reverts when the owner holds code answering the ERC-1271 magic value, so no such path is asked. approve: the holder approves directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stub-bad: an owner with code answering the magic value is not accepted, so ERC-1271 is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
