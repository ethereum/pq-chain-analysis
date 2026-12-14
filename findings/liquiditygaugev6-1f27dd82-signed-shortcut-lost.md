---
id: liquiditygaugev6-1f27dd82-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the off-chain permit stops for such a holder; the holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f27dd820d302a4a790d73c5e50fd646af8add07'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x1f27dd820d302a4a790d73c5e50fd646af8add07#code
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
- id: permitsrc
  source: '0x1f27dd820d302a4a790d73c5e50fd646af8add07'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only when the recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stubrefused
  call: '0x1f27dd820d302a4a790d73c5e50fd646af8add07'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x3333333333333333333333333333333333333333'
  - '1'
  - '57896044618658097711785492504343953926634992332820282019728792003956564819968'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a permit for an owner with code that answers the ERC-1271 magic value is still refused
  for:
  - what
- id: approvedirect
  call: '0x1f27dd820d302a4a790d73c5e50fd646af8add07'
  fn: approve(address,uint256)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an account with code can still approve directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x1f27dd820d302a4a790d73c5e50fd646af8add07'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is zero
  for:
  - what
- id: killed
  call: '0x1f27dd820d302a4a790d73c5e50fd646af8add07'
  fn: is_killed()(bool)
  is: 'true'
  says: the killed flag reads true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x1f27dd82, the row's refuter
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
    supply 0, killed flag true; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,_v,_r,_s)==_owner (LiquidityGaugeV6.vy:573); ERC-1271 stub refused, direct approve ok, supply 0 and is_killed true read."
  claims: "c00752e09455626c3306aa919abc4c4411f9f741ce47d0538a419e0e3050291d"
related: []
---

## What happens

The gauge token's permit accepts a signature only if ECDSA recovers the owner's address. A holder whose account takes real code can no longer permit, while a direct approve still works. Total supply is 0 and no one holds a balance at the block; the killed flag reads true.

## Evidence

- [permit](https://etherscan.io/address/0x1f27dd820d302a4a790d73c5e50fd646af8add07#code) compares the recovered address with the owner.

## Reviewer notes

### Mechanism

permitsrc shows the signature compared by ecrecover alone. stubrefused: a permit naming an owner whose code answers the ERC-1271 magic value, with a zero signature, still reverts. approvedirect: the holder's own approve call succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stubrefused: an owner account with code that answers the ERC-1271 magic value is not accepted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
