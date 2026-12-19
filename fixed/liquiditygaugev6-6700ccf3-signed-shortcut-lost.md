---
id: liquiditygaugev6-6700ccf3-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for such a holder; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6700ccf3404ef67d1abb7763c65749f62a762545'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x6700ccf3404ef67d1abb7763c65749f62a762545#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the holder's account to real code.
evidence_level: source
checks:
- id: perm
  source: '0x6700ccf3404ef67d1abb7763c65749f62a762545'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ecrecover result to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: appr
  source: '0x6700ccf3404ef67d1abb7763c65749f62a762545'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x6700ccf3404ef67d1abb7763c65749f62a762545'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x6700ccf3404ef67d1abb7763c65749f62a762545'
  fn: is_killed()(bool)
  args: []
  is: 'false'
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
- who: r-0x6700ccf3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,_v,_r,_s) == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 call; approve sets allowance directly (line 527); supply 0 and is_killed false were read."
  claims: "2f79bd35f3ab6c6df68ec58a50fa6a48cb9757abd42257776cf46ffb3276de69"
related: []
---

## What happens

The permit function sets an allowance when the ECDSA recovery of the signed message equals the owner. A holder whose account takes real code can no longer approve by signature. The direct approve still works. Total supply is 0 and the killed flag reads false at the block.

## Evidence

- [permit](https://etherscan.io/address/0x6700ccf3404ef67d1abb7763c65749f62a762545#code) asserts the recovered address equals the owner.
- [approve](https://etherscan.io/address/0x6700ccf3404ef67d1abb7763c65749f62a762545#code) sets the allowance for the caller directly.

## Reviewer notes

### Mechanism

perm shows the signed path compares the ecrecover result with the owner argument. appr shows the direct path. supply and killed give the state.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
