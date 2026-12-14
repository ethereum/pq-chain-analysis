---
id: liquiditygaugev6-ac61350c-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only an off-chain permit stops for such a holder; approve still works from the holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac61350ca6b2fae192273fe0b12ca3f3747c1745'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xac61350ca6b2fae192273fe0b12ca3f3747c1745#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Holders should approve directly instead of signing a permit before moving their account to real code.
evidence_level: source
checks:
- id: name
  call: '0xac61350ca6b2fae192273fe0b12ca3f3747c1745'
  fn: name()(string)
  is: Curve.fi USD/RWA Gauge Deposit
  says: the contract's name() returns this text
  for:
  - what
- id: supply
  call: '0xac61350ca6b2fae192273fe0b12ca3f3747c1745'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0xac61350ca6b2fae192273fe0b12ca3f3747c1745'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: ecr
  source: '0xac61350ca6b2fae192273fe0b12ca3f3747c1745'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only if ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: live
  call: '0xac61350ca6b2fae192273fe0b12ca3f3747c1745'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001c0f488169d0263cb2fc10b8f9b18c87c70cab67de0e1e00b6af1e03fd1b6182f0100c7e488146953b7329aa73e304f409b676fbc1ff1687b5cd43c272b18e834a'
  says: permit with a valid signature of a throwaway key executes
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  for:
  - notes
- id: stub-bad
  call: '0xac61350ca6b2fae192273fe0b12ca3f3747c1745'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001c0f488169d0263cb2fc10b8f9b18c87c70cab67de0e1e00b6af1e03fd1b6182f0100c7e488146953b7329aa73e304f409b676fbc1ff1687b5cd43c272b18e834a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same permit with a bad signature is refused although the owner address holds code that answers the ERC-1271
    magic value
  for:
  - justification
  - what
- id: nostub-bad
  call: '0xac61350ca6b2fae192273fe0b12ca3f3747c1745'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001c0f488169d0263cb2fc10b8f9b18c87c70cab67de0e1e00b6af1e03fd1b6182f0100c7e488146953b7329aa73e304f409b676fbc1ff1687b5cd43c272b18e834a'
  reverts: true
  says: the same bad permit is refused with no code at the owner address
  for:
  - notes
- id: direct
  call: '0xac61350ca6b2fae192273fe0b12ca3f3747c1745'
  data: '0x095ea7b300000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: approve called from the address that holds the stub code returns true
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xac61350c, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); a valid permit executes, a bad one reverts with ERC-1271 stub code, and approve works from the holder."
  claims: "82f6929cccca8445ce60bb4a2cc7e13ff10c7735ebbf58df029c038e0fdc4d3d"
related: []
---

## What happens

Permit for 'Curve.fi USD/RWA Gauge Deposit' accepts a signature only if ecrecover returns the owner; an owner address holding code that answers ERC-1271 is still refused. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xac61350ca6b2fae192273fe0b12ca3f3747c1745#code) accepts a signature only when ecrecover equals the owner.

## Reviewer notes

### Mechanism

ecr shows permit compares ecrecover to the owner. stub-bad and nostub-bad show a code-bearing owner answering the magic value changes nothing; live shows a valid signature executes; direct shows approve works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub-bad refuses a bad signature for an owner whose code answers the magic value, as nostub-bad does without code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
