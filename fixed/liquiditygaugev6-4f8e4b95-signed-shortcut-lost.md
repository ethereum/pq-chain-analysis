---
id: liquiditygaugev6-4f8e4b95-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit but can still approve directly; no holder yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f8e4b95db4eefe416064afee01738ce74073632'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x4f8e4b95db4eefe416064afee01738ce74073632#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code, instead of signing a
  permit.
evidence_level: source
checks:
- id: permit
  source: '0x4f8e4b95db4eefe416064afee01738ce74073632'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the permit function
  for:
  - justification
  - what
- id: ecrec
  source: '0x4f8e4b95db4eefe416064afee01738ce74073632'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the signature must recover to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x4f8e4b95db4eefe416064afee01738ce74073632'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x4f8e4b95db4eefe416064afee01738ce74073632'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - justification
  - what
- id: killed
  call: '0x4f8e4b95db4eefe416064afee01738ce74073632'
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
- who: r-0x4f8e4b95, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:534-576) accepts only if ecrecover (line 573) equals _owner; approve (527) sets caller allowance; supply 0 and killed false show it live with no holder."
  claims: "9c9156fea1a98cffbe89729775563da0272651db5e735673fcde54d080ebc49a"
related: []
---

## What happens

Permit approves a spender when the signature recovers to the owner. A holder whose account takes real code can no longer use permit; approve from the holder still works. Total supply is 0 and no one holds a balance; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x4f8e4b95db4eefe416064afee01738ce74073632#code) accepts the signature only if ecrecover returns the owner.

## Reviewer notes

### Mechanism

permit (check permit) compares the ecrecover result with the owner (check ecrec); approve sets the allowance for the caller (check approve). supply and killed show the state at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no other signature check in permit: the only comparison is the ecrec line.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
