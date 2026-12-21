---
id: liquiditygaugev6-1fbfcb3a-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path stops for such a holder; approve still works. Total supply is 0 at the
  block.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fbfcb3a807151ef6903a35e8ebd8e2db7aa8e04'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x1fbfcb3a807151ef6903a35e8ebd8e2db7aa8e04#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving an account to real code; do not rely on a signed
  permit.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x1fbfcb3a807151ef6903a35e8ebd8e2db7aa8e04'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x1fbfcb3a807151ef6903a35e8ebd8e2db7aa8e04'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-body
  source: '0x1fbfcb3a807151ef6903a35e8ebd8e2db7aa8e04'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x1fbfcb3a807151ef6903a35e8ebd8e2db7aa8e04'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x1fbfcb3a807151ef6903a35e8ebd8e2db7aa8e04'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x1fbfcb3a807151ef6903a35e8ebd8e2db7aa8e04'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - justification
  - what
- id: killed
  call: '0x1fbfcb3a807151ef6903a35e8ebd8e2db7aa8e04'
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
- who: r-0x1fbfcb3a, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,_v,_r,_s)==_owner (LiquidityGaugeV6.vy:573), no 1271 selector in bytecode, approve (l.527) is the direct path; supply 0, is_killed false"
  claims: "6c7579cfd211d838663af0ce06df87732c90d678bc837d6d1f2c39794cded61a"
related: []
---

## What happens

The permit function recovers the signer with ecrecover and requires the holder; the code holds no ERC-1271 selector. A holder whose account takes real code loses permit; a direct approve still works. Total supply is 0 and no one holds a balance; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x1fbfcb3a807151ef6903a35e8ebd8e2db7aa8e04#code) requires the ecrecover result to equal the owner argument.
- [approve](https://etherscan.io/address/0x1fbfcb3a807151ef6903a35e8ebd8e2db7aa8e04#code) sets the caller's own allowance.

## Reviewer notes

### Mechanism

permit-body and recover show permit recovering the signer with ecrecover and comparing it to the owner argument. no-1271 and no-1271-legacy show no ERC-1271 selector in the code. approve-body shows the direct path. supply and killed give the state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with code: no-1271 and no-1271-legacy show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
