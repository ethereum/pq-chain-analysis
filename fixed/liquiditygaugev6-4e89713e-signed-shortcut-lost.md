---
id: liquiditygaugev6-4e89713e-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for such a holder; approve by the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e89713e0a9971089447d2bee24b736f00672fea'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x4e89713e0a9971089447d2bee24b736f00672fea#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by a direct approve call, not by permit, before moving the account to real code.
evidence_level: source
checks:
- id: ecr
  source: '0x4e89713e0a9971089447d2bee24b736f00672fea'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit's signature check is an ecrecover compared with the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x4e89713e0a9971089447d2bee24b736f00672fea'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x4e89713e0a9971089447d2bee24b736f00672fea'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0x4e89713e0a9971089447d2bee24b736f00672fea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2d8eE9Ca44d9b40ec5B38a2C783c478E921FFC88'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '99999999999'
  - '28'
  - '0xafddb862df8e2bb4878f2f02e86ea8cf6cb953c973940e3dc7754886d3fb01b4'
  - '0x4eb4f2f79655a8fdeff3c45c40ef936b23124b0d86cec0c9b01e77ce73d171f0'
  is: 'true'
  says: permit executes for a valid signature of a throwaway owner
  for:
  - what
- id: wrong
  call: '0x4e89713e0a9971089447d2bee24b736f00672fea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '99999999999'
  - '28'
  - '0xafddb862df8e2bb4878f2f02e86ea8cf6cb953c973940e3dc7754886d3fb01b4'
  - '0x4eb4f2f79655a8fdeff3c45c40ef936b23124b0d86cec0c9b01e77ce73d171f0'
  reverts: true
  says: the same signature for another owner reverts
  for:
  - what
- id: nostub
  call: '0x4e89713e0a9971089447d2bee24b736f00672fea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '99999999999'
  - '28'
  - '0xafddb862df8e2bb4878f2f02e86ea8cf6cb953c973940e3dc7754886d3fb01b4'
  - '0x4eb4f2f79655a8fdeff3c45c40ef936b23124b0d86cec0c9b01e77ce73d171f0'
  reverts: true
  says: an owner with no code and an unmatched signature reverts
  for:
  - justification
  - what
- id: stub
  call: '0x4e89713e0a9971089447d2bee24b736f00672fea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '99999999999'
  - '28'
  - '0xafddb862df8e2bb4878f2f02e86ea8cf6cb953c973940e3dc7754886d3fb01b4'
  - '0x4eb4f2f79655a8fdeff3c45c40ef936b23124b0d86cec0c9b01e77ce73d171f0'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call reverts when the owner has code that returns the ERC-1271 magic value
  for:
  - action
  - justification
  - what
- id: direct
  call: '0x4e89713e0a9971089447d2bee24b736f00672fea'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x2d8eE9Ca44d9b40ec5B38a2C783c478E921FFC88'
  is: 'true'
  says: approve by an owner works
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
- who: r-0x4e89713e, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover == _owner (LiquidityGaugeV6.vy:573) is read; stub reverts like nostub; approve works; supply 0 and is_killed false state the path as dormant."
  claims: "f1d03e30b0375f2b68a206c5f12f29f04586f0ca3cddd13a36d53e1049b9e5cc"
related: []
---

## What happens

Permit approves a spender from the owner's ECDSA signature, which must recover to the owner. An owner whose account takes real code is not asked through ERC-1271, so its permit stops; its own approve call works. Total supply is 0 and no one holds a balance; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x4e89713e0a9971089447d2bee24b736f00672fea#code) requires the ECDSA recovery to equal the owner.

## Reviewer notes

### Mechanism

ecr shows the recovery compared with the owner. valid shows permit passes for a throwaway owner's valid signature; wrong shows it reverts for another owner. stub and nostub are the same permit call for an owner that answers the ERC-1271 magic value and for one that does not: both revert. direct shows approve from an owner works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: stub reverts like nostub, so code at the owner changes nothing for permit.
- Ruled out: a live path today: supply reads 0 (supply), so the path is dormant until someone holds a balance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
