---
id: liquiditygaugev6-169b6d10-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for an owner whose account takes real code; approving directly still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x169b6d105e05732ef9e0cd1d279dd81283d90aff'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x169b6d105e05732ef9e0cd1d279dd81283d90aff#code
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
- id: recover
  source: '0x169b6d105e05732ef9e0cd1d279dd81283d90aff'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x169b6d105e05732ef9e0cd1d279dd81283d90aff'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance for the caller with no signature
  for:
  - what
- id: killed
  source: '0x169b6d105e05732ef9e0cd1d279dd81283d90aff'
  file: LiquidityGaugeV6.vy
  line: 127
  has: 'is_killed: public(bool)'
  says: is_killed is a public flag
  for:
  - what
- id: killedval
  call: '0x169b6d105e05732ef9e0cd1d279dd81283d90aff'
  fn: is_killed()(bool)
  is: false
  says: is_killed reads false
  for:
  - what
- id: supply
  call: '0x169b6d105e05732ef9e0cd1d279dd81283d90aff'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: valid
  call: '0x169b6d105e05732ef9e0cd1d279dd81283d90aff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 4000000000
  - 27
  - '0x174658e11305ae9ba4f0ef132850f3dbba687f8f22abc139f6bfe12b330308fb'
  - '0x1dcddd68eec81530a232c4c70b46b0bee2971dead5aaf2a86356c139a3f2fa22'
  is: true
  says: permit accepts the owner's own signature
  for:
  - evidence-1
- id: wrong
  call: '0x169b6d105e05732ef9e0cd1d279dd81283d90aff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 4000000000
  - 27
  - '0x58604671735c799be68396a5421dd434719fad203161df78684e2a342d588a6c'
  - '0x324bb500917effb0105fc9226194506be84486d97bc9bbed3eb8c39f943e15a2'
  reverts: true
  says: permit refuses a signature by another key
  for:
  - notes
- id: wrongstub
  call: '0x169b6d105e05732ef9e0cd1d279dd81283d90aff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 4000000000
  - 27
  - '0x58604671735c799be68396a5421dd434719fad203161df78684e2a342d588a6c'
  - '0x324bb500917effb0105fc9226194506be84486d97bc9bbed3eb8c39f943e15a2'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with ERC-1271-answering code at the owner, permit still refuses the other key's signature
  for:
  - justification
  - what
- id: direct
  call: '0x169b6d105e05732ef9e0cd1d279dd81283d90aff'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: the same owner, with that code, approves directly
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x169b6d10, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 call (wrongstub reverts); approve (line 527) needs no signature; supply 0, is_killed false."
  claims: "79e4a1239d56ef76345325169980e77f2d490fdaaa5f4649848b01b85c9d359f"
related: []
---

## What happens

The permit function accepts a signature only when ecrecover returns the owner; it never asks the owner's own code. An owner whose account takes real code loses permit but can still approve directly. Total supply is 0 and is_killed reads false.

## Evidence

- [permit](https://etherscan.io/address/0x169b6d105e05732ef9e0cd1d279dd81283d90aff#code) requires ecrecover to return the owner.

## Reviewer notes

### Mechanism

recover shows permit compares the ecrecover result with the owner. valid and wrong show a signature by the owner passes and one by another key fails; wrongstub shows that code at the owner answering the magic value does not change that. direct shows approve needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: wrongstub shows the owner's code is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
