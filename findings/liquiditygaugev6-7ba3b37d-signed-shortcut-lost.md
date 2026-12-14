---
id: liquiditygaugev6-7ba3b37d-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit is lost for a holder whose account takes real code; the holder's own approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ba3b37d5eb53c3597abd88f9bb96eca3cd671be'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x7ba3b37d5eb53c3597abd88f9bb96eca3cd671be#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve with the holder's own call before moving the account to real code; do not rely on permit afterwards.
evidence_level: source
checks:
- id: supply
  call: '0x7ba3b37d5eb53c3597abd88f9bb96eca3cd671be'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0, so no one holds a balance
  for:
  - what
- id: killed
  call: '0x7ba3b37d5eb53c3597abd88f9bb96eca3cd671be'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: nm
  call: '0x7ba3b37d5eb53c3597abd88f9bb96eca3cd671be'
  fn: name()(string)
  is: Curve.fi Ausdc/DM Gauge Deposit
  says: name() returns this text
  for:
  - notes
- id: recover
  source: '0x7ba3b37d5eb53c3597abd88f9bb96eca3cd671be'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the recovered address with the owner
  for:
  - evidence-1
  - justification
  - what
- id: live
  call: '0x7ba3b37d5eb53c3597abd88f9bb96eca3cd671be'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '18446744073709551616'
  - '28'
  - '0xaabe874b0adb62aeae24cc21f9538d6baca6d0b62a180a6d484af27720f96200'
  - '0x55c5715ca57bc91a6c1e97a823f5ddda45834b8d80881976906feb3a9929726c'
  is: 'true'
  says: permit accepts a valid signature of a key with no code
  for:
  - what
- id: live-stub
  call: '0x7ba3b37d5eb53c3597abd88f9bb96eca3cd671be'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '18446744073709551616'
  - '28'
  - '0xaabe874b0adb62aeae24cc21f9538d6baca6d0b62a180a6d484af27720f96200'
  - '0x55c5715ca57bc91a6c1e97a823f5ddda45834b8d80881976906feb3a9929726c'
  is: 'true'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with ERC-1271-answering code at the owner, the same valid signature is still accepted today
  for:
  - notes
- id: bad
  call: '0x7ba3b37d5eb53c3597abd88f9bb96eca3cd671be'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '18446744073709551616'
  - '28'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts: true
  says: a wrong signature from an owner with no code reverts
  for:
  - notes
- id: bad-stub
  call: '0x7ba3b37d5eb53c3597abd88f9bb96eca3cd671be'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '18446744073709551616'
  - '28'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts: true
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same wrong signature still reverts when the owner has code that answers the ERC-1271 magic value, so
    the owner is not asked
  for:
  - action
  - justification
  - what
- id: direct
  call: '0x7ba3b37d5eb53c3597abd88f9bb96eca3cd671be'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: the holder's own approve succeeds with the same code at the owner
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
- who: r-0x7ba3b37d, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) only checks ecrecover == _owner; bad-stub reverts with ERC-1271 code at the owner; live accepts; supply 0, is_killed false read."
  claims: "103045d1a090273a2945c41800732e522ac7ef7aced94e7d04e78d3e56c8521e"
related: []
---

## What happens

Total supply is 0 and no one holds a balance; the killed flag reads false. A valid permit signature is accepted today. Permit takes only the recovered address; an owner with code answering ERC-1271 is not asked. The holder's own approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x7ba3b37d5eb53c3597abd88f9bb96eca3cd671be#code) compares the recovered address with the owner.

## Reviewer notes

### Mechanism

recover shows the recovered address is compared with the owner. live and live-stub show a valid signature is accepted; bad and bad-stub show a wrong signature reverts with or without code at the owner. direct shows approve works for the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: bad-stub: an owner with code that answers the ERC-1271 magic value is not asked; a wrong signature still reverts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
