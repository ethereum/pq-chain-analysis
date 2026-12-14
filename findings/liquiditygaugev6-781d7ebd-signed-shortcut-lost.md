---
id: liquiditygaugev6-781d7ebd-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses permit; approve from the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x781d7ebd6ad296d09f63e178779d2973f4feb50c'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x781d7ebd6ad296d09f63e178779d2973f4feb50c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve from the holder's own account instead of permit before moving that account to real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x781d7ebd6ad296d09f63e178779d2973f4feb50c'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x781d7ebd6ad296d09f63e178779d2973f4feb50c'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x781d7ebd6ad296d09f63e178779d2973f4feb50c'
  fn: is_killed()(bool)
  args: []
  is: false
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0x781d7ebd6ad296d09f63e178779d2973f4feb50c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0x00000000000000000000000000000000000b0b01'
  - 1000
  - 99999999999
  - 27
  - '0x7ebb3aaaf74e841510e7c51ddb0b3ff1801bfb5b13e0830774c86aec5aa1594c'
  - '0x2b7c24595d83dad8850251242cef8928018ca57a9f1369667caeaa2d03b313ae'
  is: true
  says: a valid signature of a throwaway key is accepted
  for:
  - what
- id: badnostub
  call: '0x781d7ebd6ad296d09f63e178779d2973f4feb50c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0x00000000000000000000000000000000000b0b01'
  - 2000
  - 99999999999
  - 27
  - '0x7ebb3aaaf74e841510e7c51ddb0b3ff1801bfb5b13e0830774c86aec5aa1594c'
  - '0x2b7c24595d83dad8850251242cef8928018ca57a9f1369667caeaa2d03b313ae'
  reverts: true
  says: a signature for other values reverts when the owner has no code
  for:
  - what
- id: badstub
  call: '0x781d7ebd6ad296d09f63e178779d2973f4feb50c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0x00000000000000000000000000000000000b0b01'
  - 2000
  - 99999999999
  - 27
  - '0x7ebb3aaaf74e841510e7c51ddb0b3ff1801bfb5b13e0830774c86aec5aa1594c'
  - '0x2b7c24595d83dad8850251242cef8928018ca57a9f1369667caeaa2d03b313ae'
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call reverts when the owner has code that answers the ERC-1271 magic value
  for:
  - what
- id: approve
  call: '0x781d7ebd6ad296d09f63e178779d2973f4feb50c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000b0b01'
  - 1000
  from: '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve from an owner whose account has code succeeds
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
- who: r-0x781d7ebd, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature check is ecrecover == owner (LiquidityGaugeV6.vy:573); badstub reverts with an ERC-1271 stub, valid is accepted, approve from the holder succeeds."
  claims: "c98c24f96badae11df155c6a9e3188444be8c8852cf0df786acddac32a174375"
related: []
---

## What happens

Permit sets an allowance from the owner's signature, checked with ecrecover and no other signature check. Total supply is 0 and the killed flag reads false; a valid signature is accepted. A holder whose account takes real code can no longer sign one; approve from the holder still works.

## Evidence

- [permit](https://etherscan.io/address/0x781d7ebd6ad296d09f63e178779d2973f4feb50c#code) accepts the signature only if ecrecover returns the owner.

## Reviewer notes

### Mechanism

ecrec shows permit compares the ecrecover result with the owner. badnostub and badstub revert the same way with and without ERC-1271-answering code at the owner, so no such branch is asked. valid shows a valid signature is accepted; approve shows the holder's direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: badstub reverts like badnostub, with code at the owner that returns the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
