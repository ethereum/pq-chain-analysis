---
id: liquiditygaugev6-9a894260-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves to real code loses permit but can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a894260a31e21c02de0e111e87f646923d223be'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x9a894260a31e21c02de0e111e87f646923d223be#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve directly from the account, rather than by permit, before moving it to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9a894260a31e21c02de0e111e87f646923d223be'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0x9a894260a31e21c02de0e111e87f646923d223be'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a good permit writes the allowance
  for:
  - what
- id: direct
  source: '0x9a894260a31e21c02de0e111e87f646923d223be'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve writes the caller's own allowance
  for:
  - action
  - justification
  - what
- id: deadline
  source: '0x9a894260a31e21c02de0e111e87f646923d223be'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit also needs an unexpired deadline
  for:
  - notes
- id: supply
  call: '0x9a894260a31e21c02de0e111e87f646923d223be'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x9a894260a31e21c02de0e111e87f646923d223be'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: good
  call: '0x9a894260a31e21c02de0e111e87f646923d223be'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x0000000000000000000000000000000000001234'
  - '1000'
  - '18446744073709551615'
  - '28'
  - '0x9fa8ca7bdd08866251dbae067b98f1122b07c890bfd0580bff216f68ff60f749'
  - '0x28a7a211c7c38a711885dbb2da49bd10ec65c8dc1f73b773980bf4fd750f23b9'
  is: 'true'
  says: permit returns true for a valid signature by the owner's key
  for:
  - what
- id: bad
  call: '0x9a894260a31e21c02de0e111e87f646923d223be'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '0x0000000000000000000000000000000000001234'
  - '1000'
  - '18446744073709551615'
  - '28'
  - '0x9fa8ca7bdd08866251dbae067b98f1122b07c890bfd0580bff216f68ff60f749'
  - '0x28a7a211c7c38a711885dbb2da49bd10ec65c8dc1f73b773980bf4fd750f23b9'
  reverts: true
  says: permit reverts when the signature is by another key
  for:
  - notes
- id: badstub
  call: '0x9a894260a31e21c02de0e111e87f646923d223be'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '0x0000000000000000000000000000000000001234'
  - '1000'
  - '18446744073709551615'
  - '28'
  - '0x9fa8ca7bdd08866251dbae067b98f1122b07c890bfd0580bff216f68ff60f749'
  - '0x28a7a211c7c38a711885dbb2da49bd10ec65c8dc1f73b773980bf4fd750f23b9'
  reverts: true
  override:
    '0x0000000000000000000000000000000000001234':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call still reverts when the owner address holds code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x9a894260a31e21c02de0e111e87f646923d223be'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '5'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: 'true'
  says: approve from the holder's own address returns true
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
- who: r-0x9a894260, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''no other signature check'' has no check over the whole function or the absent ERC-1271
    selector; add one (or drop the phrase); state: gauge is live but total supply is 0 and only 1 tx in 90 days;
    card does not say it is nearly dormant (the card was edited after this answer)'
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works. The first refuter wanted a whole-function check behind ''no other signature
    check''; the author dropped that phrase and resubmitted.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == owner (LiquidityGaugeV6.vy:573), approve writes msg.sender's allowance (:527), badstub reverts; supply 0 and is_killed false are read."
  claims: "6d5dd2f336a2985237b7337b9978f487e27f02734eca079d8eafb13c424ad91b"
related: []
---

## What happens

Permit sets an allowance only when ecrecover returns the owner. Approve sets the caller's own allowance directly. Total supply reads 0; the killed flag reads false; a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x9a894260a31e21c02de0e111e87f646923d223be#code) accepts a signature only if ecrecover returns the owner.

## Reviewer notes

### Mechanism

recover: permit passes only if ecrecover equals the owner. badstub: an owner address holding code that answers the magic value changes nothing, so no ERC-1271 branch is reached. good, bad: only a signature by the owner's key passes. direct, approve: approve needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with real code: badstub still reverts with the stub in place, and bad reverts without it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
