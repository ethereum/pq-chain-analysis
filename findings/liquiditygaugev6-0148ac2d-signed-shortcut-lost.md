---
id: liquiditygaugev6-0148ac2d-signed-shortcut-lost
format: 2
title: Gauge permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the permit signature path is lost; approve still works, and no token is in circulation yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0148ac2d0ffabb7634ffac5e7b770a34773e92ed'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x0148ac2d0ffabb7634ffac5e7b770a34773e92ed#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve directly, not permit, before moving the account to real code.
evidence_level: source
checks:
- id: ec
  source: '0x0148ac2d0ffabb7634ffac5e7b770a34773e92ed'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit's signature check is ecrecover compared with the owner
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x0148ac2d0ffabb7634ffac5e7b770a34773e92ed'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the code
  for:
  - evidence-1
- id: stub
  call: '0x0148ac2d0ffabb7634ffac5e7b770a34773e92ed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x6666666666666666666666666666666666666666'
  - 1
  - 2000000000
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts: true
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: permit reverts for an owner whose code answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: ctl
  call: '0x0148ac2d0ffabb7634ffac5e7b770a34773e92ed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x6666666666666666666666666666666666666666'
  - 1
  - 2000000000
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts: true
  says: the same permit call reverts for an owner with no code
  for:
  - notes
- id: approve-src
  source: '0x0148ac2d0ffabb7634ffac5e7b770a34773e92ed'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance for the caller with no signature
  for:
  - action
- id: approve-call
  call: '0x0148ac2d0ffabb7634ffac5e7b770a34773e92ed'
  fn: approve(address,uint256)(bool)
  args:
  - '0x6666666666666666666666666666666666666666'
  - 1
  from: '0x5555555555555555555555555555555555555555'
  is: true
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve succeeds from an owner whose code answers the ERC-1271 magic value
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x0148ac2d0ffabb7634ffac5e7b770a34773e92ed'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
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
- who: r-0x0148ac2d, the row's refuter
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
    works; dormant (total supply 0); refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature check is ecrecover == _owner (LiquidityGaugeV6.vy:573); a code-bearing owner answering 1271 still reverts, approve works, totalSupply is 0 (dormant)."
  claims: "60c30edea90f5f28db2ed3cdf2666e56edee3e6e414c9ca3760f3e2e7a9dfc9d"
related: []
---

## What happens

The gauge token's permit accepts a signature only if ECDSA recovery returns the owner. An owner account with real code that answers ERC-1271 is not asked; permit still reverts, while approve works. Total supply is 0 at the block, so no one holds the token yet and the path is dormant.

## Evidence

- [permit](https://etherscan.io/address/0x0148ac2d0ffabb7634ffac5e7b770a34773e92ed#code) requires ecrecover to equal the owner and has no ERC-1271 call.

## Reviewer notes

### Mechanism

ec shows permit's only signature check is an ecrecover compared with the owner. no1271 shows the isValidSignature selector is absent from the code. stub and ctl show the same permit call reverts with and without an ERC-1271-answering account at the owner. approve-src and approve-call show approve needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 branch: no1271 finds none; stub shows an answering owner is not consulted.
- Ruled out: Live use: supply shows total supply 0, so the path is dormant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
