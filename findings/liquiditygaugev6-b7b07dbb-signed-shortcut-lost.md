---
id: liquiditygaugev6-b7b07dbb-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses the permit path; its direct approve call
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7b07dbbc5ddc31eb2b6ac15527a99e7ba967f43'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xb7b07dbbc5ddc31eb2b6ac15527a99e7ba967f43#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use the direct approve call instead of a permit signature before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0xb7b07dbbc5ddc31eb2b6ac15527a99e7ba967f43'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the contract's title line
  for:
  - name
- id: ecrec
  source: '0xb7b07dbbc5ddc31eb2b6ac15527a99e7ba967f43'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: guards
  source: '0xb7b07dbbc5ddc31eb2b6ac15527a99e7ba967f43'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: assert block.timestamp <= _deadline
  says: permit checks the owner is non-zero and the deadline before the recovery
  for:
  - notes
- id: apprfn
  source: '0xb7b07dbbc5ddc31eb2b6ac15527a99e7ba967f43'
  file: LiquidityGaugeV6.vy
  line: 514
  has: 'def approve(_spender : address, _value : uint256) -> bool:'
  says: the direct approve function
  for:
  - notes
- id: supply
  call: '0xb7b07dbbc5ddc31eb2b6ac15527a99e7ba967f43'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: live
  call: '0xb7b07dbbc5ddc31eb2b6ac15527a99e7ba967f43'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - 4102444800
  - 27
  - '0x7babdc8cde82ee1414be2166b781a7838639eb882352db68eb3fbc7b9a5795ef'
  - '0x73b3b0f0057f94721deca8aed2854fa6554ecf6bbeb716d08527009b10e8d15b'
  says: a valid signature of a throwaway owner is accepted
  is: 'true'
  for:
  - what
- id: badplain
  call: '0xb7b07dbbc5ddc31eb2b6ac15527a99e7ba967f43'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - 4102444800
  - 28
  - '0x7babdc8cde82ee1414be2166b781a7838639eb882352db68eb3fbc7b9a5795ef'
  - '0x73b3b0f0057f94721deca8aed2854fa6554ecf6bbeb716d08527009b10e8d15b'
  says: a bad signature reverts for an owner without code
  reverts: true
  for:
  - what
- id: badstub
  call: '0xb7b07dbbc5ddc31eb2b6ac15527a99e7ba967f43'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - 4102444800
  - 28
  - '0x7babdc8cde82ee1414be2166b781a7838639eb882352db68eb3fbc7b9a5795ef'
  - '0x73b3b0f0057f94721deca8aed2854fa6554ecf6bbeb716d08527009b10e8d15b'
  says: the same bad signature still reverts when the owner holds code answering the ERC-1271 magic value
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  for:
  - action
  - justification
  - what
- id: stub
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0x1626ba7e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the stub code returns the ERC-1271 magic value
  for:
  - what
- id: approve
  call: '0xb7b07dbbc5ddc31eb2b6ac15527a99e7ba967f43'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 'true'
  says: the holder's direct approve call succeeds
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
- who: r-0xb7b07dbb, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); badstub reverts with ERC-1271 stub owner, live passes, approve works; no killed/pause guard in permit."
  claims: "d8ac8155eed6d22a28f929c5c57a8afe538f0fc2ea894cb1b3ccb4649a35d8cd"
related: []
---

## What happens

The permit function approves a spender only when ecrecover returns the owner. An owner address that holds code answering ERC-1271 is not asked: a bad signature still reverts. A valid signature is accepted today and total supply reads 0; the holder's direct approve works.

## Evidence

- [permit](https://etherscan.io/address/0xb7b07dbbc5ddc31eb2b6ac15527a99e7ba967f43#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

ecrec shows the recovery compared with the owner; guards shows the deadline and owner checks before it; badplain and badstub differ only in code at the owner and both revert; live passes for a valid signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: badstub reverts with an owner whose code returns the magic value (stub).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
