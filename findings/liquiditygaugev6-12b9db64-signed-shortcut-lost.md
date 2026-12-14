---
id: liquiditygaugev6-12b9db64-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed approval is checked with ecrecover only; the holder's own approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12b9db644ca8a8e27cd1770adb48513b5f8c5ae5'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x12b9db644ca8a8e27cd1770adb48513b5f8c5ae5#code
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
- id: ecr
  source: '0x12b9db644ca8a8e27cd1770adb48513b5f8c5ae5'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit trusts ecrecover's result alone
  for:
  - evidence-1
  - justification
  - what
- id: appr
  source: '0x12b9db644ca8a8e27cd1770adb48513b5f8c5ae5'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly
  for:
  - justification
  - what
- id: nostub
  call: '0x12b9db644ca8a8e27cd1770adb48513b5f8c5ae5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000b0b01'
  - '0x0000000000000000000000000000000000000b02'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts: true
  says: permit with a dummy signature reverts for an owner with no code
  for:
  - what
- id: stub
  call: '0x12b9db644ca8a8e27cd1770adb48513b5f8c5ae5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000b0b01'
  - '0x0000000000000000000000000000000000000b02'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts: true
  says: the same permit reverts when the owner has code that answers the ERC-1271 magic value
  override:
    '0x00000000000000000000000000000000000b0b01':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: ts
  call: '0x12b9db644ca8a8e27cd1770adb48513b5f8c5ae5'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x12b9db644ca8a8e27cd1770adb48513b5f8c5ae5'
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
- who: r-0x12b9db64, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ECDSA recovery equal to the owner, approve
    works; supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); stub/nostub revert identically so no ERC-1271 path; approve (527) remains; supply 0, killed false read."
  claims: "6b289a0d048db2eb8eb4bc465e87e7d3e8129edafefc9b87522d367d37624827"
related: []
---

## What happens

The permit function accepts a signature only if ecrecover returns the owner; it has no ERC-1271 branch. A holder whose account takes real code can no longer sign a permit but can still call approve. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x12b9db644ca8a8e27cd1770adb48513b5f8c5ae5#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

ecr: permit compares ecrecover's result with the owner and has no other check on the owner. stub vs nostub: the same permit call reverts with and without code at the owner that returns the ERC-1271 magic value. appr: approve sets the allowance for the caller. ts and killed read the state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: stub and nostub revert identically, so owner code is never asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
