---
id: liquiditygaugev6-03670554-signed-shortcut-lost
format: 2
title: Gauge permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their own account to real code lose permit; approve still works for them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03670554d8f09b363ee1d5aa668da27bd5c50296'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x03670554d8f09b363ee1d5aa668da27bd5c50296#code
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
- id: permit
  source: '0x03670554d8f09b363ee1d5aa668da27bd5c50296'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x03670554d8f09b363ee1d5aa668da27bd5c50296'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: assert block.timestamp <= _deadline
  says: permit's other guards are a non-zero owner and the deadline
  for:
  - what
- id: approve
  source: '0x03670554d8f09b363ee1d5aa668da27bd5c50296'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - justification
  - what
- id: approvecall
  call: '0x03670554d8f09b363ee1d5aa668da27bd5c50296'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: 'true'
  says: approve succeeds for any caller
  for:
  - justification
  - what
- id: supply
  call: '0x03670554d8f09b363ee1d5aa668da27bd5c50296'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: the gauge has no holders
  for:
  - what
- id: killed
  call: '0x03670554d8f09b363ee1d5aa668da27bd5c50296'
  fn: is_killed()(bool)
  args: []
  is: 'false'
  says: the gauge is not killed
  for:
  - what
- id: stubfail
  call: '0x03670554d8f09b363ee1d5aa668da27bd5c50296'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x0000000000000000000000000000000000000abc'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x0000000000000000000000000000000000000abc':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: an owner whose code answers the magic value is not accepted
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x03670554, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ecrecover result equal to the owner
    and never asks the owner''s account, approve works; dormant (total supply 0); refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,_v,_r,_s) == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 call; approve (line 527) needs no signature; totalSupply 0 and not killed, so dormant"
  claims: "8517af76fb1b7dd7cb0b6d9e910417cda5d746120b7beef0d000855dbde670c9"
related: []
---

## What happens

The gauge's permit accepts an approval only if ecrecover returns the owner; it never asks the owner's account. A holder whose account takes real code can no longer approve by signature, but approve still works. The gauge has no holders yet, so the path is dormant.

## Evidence

- [permit](https://etherscan.io/address/0x03670554d8f09b363ee1d5aa668da27bd5c50296#code) asserts that ecrecover of the signed digest equals the owner.

## Reviewer notes

### Mechanism

permit (check permit) recovers the signer with ecrecover and compares it with the owner argument; the only other guards are the owner not being zero and the deadline (check guards). approve (check approve) sets the allowance for the caller with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: permit has no call other than ecrecover (check permit); an owner with a stub that would answer the magic value still reverts (check stubfail).
- Ruled out: a closed path: the gauge is not killed (check killed); no holders yet (check supply).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
