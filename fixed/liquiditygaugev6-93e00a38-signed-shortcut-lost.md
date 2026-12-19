---
id: liquiditygaugev6-93e00a38-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; approve still works for that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x93e00a383fe73aeaff0643cc8ddd93e5f12a4e31'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x93e00a383fe73aeaff0643cc8ddd93e5f12a4e31#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve directly, not sign permits, before moving their accounts to real code.
evidence_level: source
checks:
- id: recover
  source: '0x93e00a383fe73aeaff0643cc8ddd93e5f12a4e31'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only if ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x93e00a383fe73aeaff0643cc8ddd93e5f12a4e31'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e83794a7052D16cf284896ED14770Dd53E3Ec5a'
  - '0x00000000000000000000000000000000000b0b01'
  - 1000
  - 4102444800
  - 27
  - '0xa9cd12afb2befad3401f15ba830219bce658d6433435055a43535a1d9051f71f'
  - '0x4d2bdba1a938589b239a66416b158e5b6de5e78f7d3a9c209d79b64ac123dc20'
  is: true
  says: a valid signature by an owner key with no code is accepted by permit
  for:
  - what
- id: bad-plain
  call: '0x93e00a383fe73aeaff0643cc8ddd93e5f12a4e31'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e83794a7052D16cf284896ED14770Dd53E3Ec5a'
  - '0x00000000000000000000000000000000000b0b01'
  - 1000
  - 4102444800
  - 27
  - '0x7c94eddcdf305e590081e69e4e0c7fb5a51ef7aba7be001dd1332933cacc3956'
  - '0x5f608ccf37d663ab93b3af915106084345b907f0812da096921c80c2b7d25061'
  reverts: true
  says: a signature by another key is refused for an owner with no code
  for:
  - notes
- id: bad-stub
  call: '0x93e00a383fe73aeaff0643cc8ddd93e5f12a4e31'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e83794a7052D16cf284896ED14770Dd53E3Ec5a'
  - '0x00000000000000000000000000000000000b0b01'
  - 1000
  - 4102444800
  - 27
  - '0x7c94eddcdf305e590081e69e4e0c7fb5a51ef7aba7be001dd1332933cacc3956'
  - '0x5f608ccf37d663ab93b3af915106084345b907f0812da096921c80c2b7d25061'
  override:
    '0x7e83794a7052d16cf284896ed14770dd53e3ec5a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same bad signature is still refused when the owner address holds code that answers ERC-1271 with the
    magic value
  for:
  - what
- id: supply
  call: '0x93e00a383fe73aeaff0643cc8ddd93e5f12a4e31'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x93e00a383fe73aeaff0643cc8ddd93e5f12a4e31'
  fn: is_killed()(bool)
  is: true
  says: the killed flag reads true
  for:
  - what
- id: approve
  call: '0x93e00a383fe73aeaff0643cc8ddd93e5f12a4e31'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000b0b01'
  - 1000
  from: '0x7e83794a7052D16cf284896ED14770Dd53E3Ec5a'
  override:
    '0x7e83794a7052d16cf284896ed14770dd53e3ec5a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve called by an owner address that holds code returns true
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x93e00a38, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); bad sig reverts with ERC-1271 stub; approve from code owner returns true; supply 0, is_killed true, valid permit accepted."
  claims: "425047aea7ae1f74dc675deb85d23624a833d8b0e471c46e476c6c1539bb6d44"
related: []
---

## What happens

permit takes a signature only if ecrecover returns the owner; a bad signature for an owner holding code is refused. Total supply reads 0 and the killed flag reads true; permit still accepts a valid signature. Under EIP-8151 a holder whose account takes real code loses permit; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x93e00a383fe73aeaff0643cc8ddd93e5f12a4e31#code) requires `ecrecover(digest, _v, _r, _s) == _owner`.
- [approve](https://etherscan.io/address/0x93e00a383fe73aeaff0643cc8ddd93e5f12a4e31#code) called by an owner address that holds code returns true.

## Reviewer notes

### Mechanism

recover shows permit comparing the ecrecover result with the owner. valid shows a valid owner signature accepted; bad-plain and bad-stub show the same bad signature refused with and without ERC-1271-answering code at the owner. approve shows the direct call working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: bad-stub and bad-plain differ only in code at the owner: an owner that answers ERC-1271 is not asked, so the path is not rescued by ERC-1271.
- Ruled out: valid shows the path executes with the killed flag true: it does not close the permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
