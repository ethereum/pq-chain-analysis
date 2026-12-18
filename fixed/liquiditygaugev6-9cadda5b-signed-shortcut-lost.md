---
id: liquiditygaugev6-9cadda5b-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code; approve still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9cadda5bdaddd26bd70a384a59214ec3062a856b'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x9cadda5bdaddd26bd70a384a59214ec3062a856b#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve, because permit stops for
  them.
evidence_level: source
checks:
- id: recover
  source: '0x9cadda5bdaddd26bd70a384a59214ec3062a856b'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ecrecover returns the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x9cadda5bdaddd26bd70a384a59214ec3062a856b'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x9cadda5bdaddd26bd70a384a59214ec3062a856b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: supply
  call: '0x9cadda5bdaddd26bd70a384a59214ec3062a856b'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x9cadda5bdaddd26bd70a384a59214ec3062a856b'
  fn: is_killed()(bool)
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
- who: r-0x9cadda5b, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature check is ecrecover == _owner (LiquidityGaugeV6.vy:573); approve (527) sets allowance directly; no isValidSignature call (only an unused interface at line 28); supply 0, killed false."
  claims: "74c4081858557e3101684be347ad0f1dfe65477262e05a4cbdbd3706d7b89180"
related: []
---

## What happens

Permit accepts a signature only if it recovers to the holder named in the call; there is no ERC-1271 path. A holder whose account takes real code can no longer use permit, but approve still works. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x9cadda5bdaddd26bd70a384a59214ec3062a856b#code) requires the recovered address to equal the owner argument.
- [approve](https://etherscan.io/address/0x9cadda5bdaddd26bd70a384a59214ec3062a856b#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

recover shows permit's only signature check; no-1271 shows no ERC-1271 selector in the code; approve shows the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: no-1271 shows the selector absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
