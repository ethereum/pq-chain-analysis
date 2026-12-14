---
id: liquiditygaugev6-4d7884c5-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves to real code loses permit; approve still works for that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d7884c5c055ccb0fd1b6b136ba37bcd1a6e502f'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x4d7884c5c055ccb0fd1b6b136ba37bcd1a6e502f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders directly with approve before moving an account to real code, instead of relying on a permit
  signature.
evidence_level: source
checks:
- id: decl
  source: '0x4d7884c5c055ccb0fd1b6b136ba37bcd1a6e502f'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the declaration of permit
  for:
  - what
- id: src
  source: '0x4d7884c5c055ccb0fd1b6b136ba37bcd1a6e502f'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires ecrecover to return the owner
  for:
  - evidence-1
  - justification
  - what
- id: nostub
  call: '0x4d7884c5c055ccb0fd1b6b136ba37bcd1a6e502f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  - '4102444800'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: permit with a bad signature reverts for an owner without code
  for:
  - what
- id: stub
  call: '0x4d7884c5c055ccb0fd1b6b136ba37bcd1a6e502f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  - '4102444800'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same permit call reverts when the owner has code that answers the ERC-1271 magic value
  for:
  - evidence-1
  - what
- id: direct
  call: '0x4d7884c5c055ccb0fd1b6b136ba37bcd1a6e502f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  from: '0x00000000000000000000000000000000000000aa'
  is: 'true'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve succeeds from an account with that code
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x4d7884c5c055ccb0fd1b6b136ba37bcd1a6e502f'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x4d7884c5c055ccb0fd1b6b136ba37bcd1a6e502f'
  fn: is_killed()(bool)
  args: []
  is: 'true'
  says: the killed flag reads true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x4d7884c5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: weak: the nostub and stub checks both revert on a bad signature, so they do not separate the cases;
    line 573 carries the claim'
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    supply 0, killed flag true; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature check is assert ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); stub reverts with ERC-1271 magic-returning owner code, approve works from it; supply 0, killed true."
  claims: "cf603ba5551542e232e3e22618776d3f91e99d1e7f769f59429bf37eba431564"
related: []
---

## What happens

The permit function accepts an approval signed by the owner only if ecrecover returns the owner. An owner whose account takes real code can no longer sign one; approve from that account still works. Total supply is 0 and no one holds a balance at the block; the killed flag reads true.

## Evidence

- [permit](https://etherscan.io/address/0x4d7884c5c055ccb0fd1b6b136ba37bcd1a6e502f#code) compares the ecrecover result with the owner and has no other signature check.

## Reviewer notes

### Mechanism

decl and src show permit compares the ecrecover result with the owner. nostub and stub are the same call, differing only in whether the owner has code answering the magic value; both revert, so a code owner is not asked. direct shows approve works from an account with that code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: stub reverts although the owner's code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
