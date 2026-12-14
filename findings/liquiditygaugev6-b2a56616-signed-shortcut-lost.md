---
id: liquiditygaugev6-b2a56616-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only an ECDSA signature that recovers to the owner; the direct approve call is unaffected.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2a56616037e1b3830f7f10f77b91b109ab2c44e'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xb2a56616037e1b3830f7f10f77b91b109ab2c44e#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use the direct approve call, not a permit signature, once your account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xb2a56616037e1b3830f7f10f77b91b109ab2c44e'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the contract's declaration names it LiquidityGaugeV6
  for:
  - name
- id: permitdef
  source: '0xb2a56616037e1b3830f7f10f77b91b109ab2c44e'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the contract has a permit function
  for:
  - what
- id: recover
  source: '0xb2a56616037e1b3830f7f10f77b91b109ab2c44e'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only if ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: approvedef
  source: '0xb2a56616037e1b3830f7f10f77b91b109ab2c44e'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
- id: supply
  call: '0xb2a56616037e1b3830f7f10f77b91b109ab2c44e'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xb2a56616037e1b3830f7f10f77b91b109ab2c44e'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: gname
  call: '0xb2a56616037e1b3830f7f10f77b91b109ab2c44e'
  fn: name()(string)
  is: Curve.fi frxsroyETH Gauge Deposit
  says: name() returns this text
  for:
  - notes
- id: good
  call: '0xb2a56616037e1b3830f7f10f77b91b109ab2c44e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x26f045e9e2f7c748fece8fc04d46a33e982babb8'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '18446744073709551615'
  - '27'
  - '0xb1dc61773170a916815b6e83ef5e15f1d54f541d1897e536bee7330a1dc162fb'
  - '0x07249da8feacc9c72f227afc0deea6ec229c049fbd8c8d2b42723c68ca303afc'
  says: permit returns true for a valid signature of the owner address
  is: 'true'
  for:
  - what
- id: badplain
  call: '0xb2a56616037e1b3830f7f10f77b91b109ab2c44e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x26f045e9e2f7c748fece8fc04d46a33e982babb8'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '18446744073709551615'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: permit reverts for a bad signature when the owner holds no code
  reverts: true
  for:
  - what
- id: badstub
  call: '0xb2a56616037e1b3830f7f10f77b91b109ab2c44e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x26f045e9e2f7c748fece8fc04d46a33e982babb8'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '18446744073709551615'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same bad signature still reverts when the owner holds code that answers the ERC-1271 magic value
  reverts: true
  override:
    '0x26f045e9e2f7c748fece8fc04d46a33e982babb8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: stubanswers
  call: '0x26f045e9e2f7c748fece8fc04d46a33e982babb8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x00'
  is: '0x1626ba7e'
  override:
    '0x26f045e9e2f7c748fece8fc04d46a33e982babb8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub code at the owner address answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: direct
  call: '0xb2a56616037e1b3830f7f10f77b91b109ab2c44e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x26f045e9e2f7c748fece8fc04d46a33e982babb8'
  - '1000'
  from: '0x26f045e9e2f7c748fece8fc04d46a33e982babb8'
  is: 'true'
  says: the holder's own approve call succeeds with no signature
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
- who: r-0xb2a56616, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit's only guards are owner!=0 and deadline (LiquidityGaugeV6.vy:558-559), then ecrecover==owner (573); good, badstub and direct checks back every sentence"
  claims: "f74e56317050d18aa04b068b635891e7c679073af68de5981b2b40d136536874"
related: []
---

## What happens

The gauge's permit approves a spender if ecrecover returns the owner; a valid signature is accepted. An owner holding code that answers ERC-1271 is still refused with a bad signature: permit never asks it. Approve called by the holder still works. Total supply reads 0; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xb2a56616037e1b3830f7f10f77b91b109ab2c44e#code) approves only when ecrecover returns the owner.

## Reviewer notes

### Mechanism

recover: permit compares ecrecover's result with the owner. good: a valid signature passes. badplain and badstub: the same bad signature reverts with and without code answering the magic value (stubanswers) at the owner. direct: approve needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch in permit: badstub reverts although stubanswers shows the stub answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
