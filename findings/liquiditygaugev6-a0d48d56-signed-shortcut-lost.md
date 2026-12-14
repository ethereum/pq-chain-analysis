---
id: liquiditygaugev6-a0d48d56-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; the holder's own approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0d48d56b28cd13d4f6bedecd1dff9e9c746b2f3'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa0d48d56b28cd13d4f6bedecd1dff9e9c746b2f3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve directly from the account, or sign permits before moving the account to real code.
evidence_level: source
checks:
- id: sup
  call: '0xa0d48d56b28cd13d4f6bedecd1dff9e9c746b2f3'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: kill
  call: '0xa0d48d56b28cd13d4f6bedecd1dff9e9c746b2f3'
  fn: is_killed()(bool)
  args: []
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: ec
  source: '0xa0d48d56b28cd13d4f6bedecd1dff9e9c746b2f3'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dl
  source: '0xa0d48d56b28cd13d4f6bedecd1dff9e9c746b2f3'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit's other guard is the deadline
  for:
  - notes
- id: good
  call: '0xa0d48d56b28cd13d4f6bedecd1dff9e9c746b2f3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  - 27
  - '0x71858b8b9fb48bf10f3689686812cb0f7cc85ac24cf4863c741f952b561f4e5e'
  - '0x1bed02c84d9c5b5b4ce3a24915bd73295da939b480f3b1417e3727457d92f714'
  is: 'true'
  says: a valid signature of a throwaway key, as owner, makes permit return true
  for:
  - what
- id: bad
  call: '0xa0d48d56b28cd13d4f6bedecd1dff9e9c746b2f3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  - 28
  - '0xf7410ee041c92598914e35668205d07f249fa3c02f51fee203770375daa99074'
  - '0x1862b692b83629121e9be1446da4848b58bb870b9dca264e3acd3baf47f00caa'
  reverts: true
  says: a signature by another key makes the same permit call revert
  for:
  - notes
- id: badstub
  call: '0xa0d48d56b28cd13d4f6bedecd1dff9e9c746b2f3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  - 28
  - '0xf7410ee041c92598914e35668205d07f249fa3c02f51fee203770375daa99074'
  - '0x1862b692b83629121e9be1446da4848b58bb870b9dca264e3acd3baf47f00caa'
  reverts: true
  says: the same call still reverts when the owner address holds code that answers the ERC-1271 magic value
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - evidence-1
  - what
- id: magic
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the stub code at the owner address answers the ERC-1271 magic value
  for:
  - what
- id: appr
  call: '0xa0d48d56b28cd13d4f6bedecd1dff9e9c746b2f3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 'true'
  says: the holder's direct approve returns true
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
- who: r-0xa0d48d56, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit compares ecrecover only with _owner (LiquidityGaugeV6.vy:573); badstub with an ERC-1271 stub still reverts, good passes, approve works, supply 0, killed false."
  claims: "6e0c2dcf1b9c7d47c2c75631c285c02e14da7bec84672a08ac4aa804b11f4c59"
related: []
---

## What happens

Permit accepts a signature only when ecrecover returns the owner; it never asks the owner's account. A holder whose account takes real code loses permit, while its direct approve still works. Total supply is 0 and the killed flag reads false; a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0xa0d48d56b28cd13d4f6bedecd1dff9e9c746b2f3#code) compares the recovered address with the owner and has no other signature check.

## Reviewer notes

### Mechanism

ec shows the recovered address is compared only with the owner; dl shows the deadline guard. bad and badstub differ only by code at the owner that answers the magic value (magic), and both revert. good shows the path runs; appr shows the direct twin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: badstub reverts with the magic-answering stub present.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
