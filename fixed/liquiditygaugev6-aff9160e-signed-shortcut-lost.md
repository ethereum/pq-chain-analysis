---
id: liquiditygaugev6-aff9160e-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses the signed path; its own approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaff9160ee72818416d34edeba95ed668573d5456'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xaff9160ee72818416d34edeba95ed668573d5456#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use the direct approve call, not permit, before moving an account to real code.
evidence_level: source
checks:
- id: namesrc
  source: '0xaff9160ee72818416d34edeba95ed668573d5456'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source names the contract LiquidityGaugeV6
  for:
  - name
- id: ecdsa
  source: '0xaff9160ee72818416d34edeba95ed668573d5456'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: apprsrc
  source: '0xaff9160ee72818416d34edeba95ed668573d5456'
  file: LiquidityGaugeV6.vy
  line: 514
  has: 'def approve(_spender : address, _value : uint256) -> bool:'
  says: approve needs only the caller
  for:
  - action
- id: stubbad
  call: '0xaff9160ee72818416d34edeba95ed668573d5456'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '18446744073709551615'
  - '27'
  - '0xa3476a9e6a5f40b1e8e94172dbb498ad687e5e4f9bdf08a72795b58a603b5110'
  - '0x13b974395f834faaa2fc2e4a6edb27c6be5a7cb6e558f1693cede942017d60ec'
  says: with code that answers the ERC-1271 magic value at the owner, a wrong signature reverts
  reverts: true
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: plainbad
  call: '0xaff9160ee72818416d34edeba95ed668573d5456'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '18446744073709551615'
  - '27'
  - '0xa3476a9e6a5f40b1e8e94172dbb498ad687e5e4f9bdf08a72795b58a603b5110'
  - '0x13b974395f834faaa2fc2e4a6edb27c6be5a7cb6e558f1693cede942017d60ec'
  says: the same call without that code reverts too
  reverts: true
  for:
  - what
- id: live
  call: '0xaff9160ee72818416d34edeba95ed668573d5456'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '18446744073709551615'
  - '28'
  - '0xa3476a9e6a5f40b1e8e94172dbb498ad687e5e4f9bdf08a72795b58a603b5110'
  - '0x13b974395f834faaa2fc2e4a6edb27c6be5a7cb6e558f1693cede942017d60ec'
  says: a valid signature of the owner is accepted
  is: 'true'
  for:
  - what
- id: apprcall
  call: '0xaff9160ee72818416d34edeba95ed668573d5456'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an owner holding code that answers the magic value can approve directly
  is: 'true'
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xaff9160ee72818416d34edeba95ed668573d5456'
  fn: totalSupply()(uint256)
  says: total supply reads 0
  is: '0'
  for:
  - what
- id: killed
  call: '0xaff9160ee72818416d34edeba95ed668573d5456'
  fn: is_killed()(bool)
  says: the killed flag reads false
  is: 'false'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xaff9160e, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) asserts ecrecover == owner with no ERC-1271 branch; live valid signature accepted, killed flag does not gate permit, approve works."
  claims: "4f93a0063bfba3d8087fdd828b6ba43142f8f348819118968b3e1f4a9841bd89"
related: []
---

## What happens

Permit accepts only an ECDSA signature that recovers to the owner; code at the owner answering ERC-1271 changes nothing. A holder whose account takes real code loses permit; its own approve call still works. Total supply reads 0, the killed flag false; a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0xaff9160ee72818416d34edeba95ed668573d5456#code) requires the recovered address to equal the owner.

## Reviewer notes

### Mechanism

ecdsa: permit compares the recovered address with the owner. stubbad and plainbad: a wrong signature reverts the same with and without ERC-1271-answering code at the owner. live: a valid signature is accepted. apprcall: the holder's own approve works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: stubbad and plainbad give the same revert.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
