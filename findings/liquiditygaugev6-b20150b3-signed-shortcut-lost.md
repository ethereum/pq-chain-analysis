---
id: liquiditygaugev6-b20150b3-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses permit; its own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb20150b3a278165eda4ee06e8f0cd2fdcd65a96f'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xb20150b3a278165eda4ee06e8f0cd2fdcd65a96f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve directly before their account takes real code, as permit will stop working for
  them.
evidence_level: source
checks:
- id: name
  source: '0xb20150b3a278165eda4ee06e8f0cd2fdcd65a96f'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the contract is titled LiquidityGaugeV6
  for:
  - name
- id: recover
  source: '0xb20150b3a278165eda4ee06e8f0cd2fdcd65a96f'
  file: LiquidityGaugeV6.vy
  lines:
  - 534
  - 576
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the ecrecover result with the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xb20150b3a278165eda4ee06e8f0cd2fdcd65a96f'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: permitok
  call: '0xb20150b3a278165eda4ee06e8f0cd2fdcd65a96f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0xda8d6d5d4bee60d2b93dbd2689fedb9a13c8949e34a0a112f431ffd16a766d14'
  - '0x0f0425d66c7ed36b65b2e2350c982597fafde1f3ad0bad984a3994fce0714c45'
  is: true
  says: a valid signature by the owner is accepted
  for:
  - what
- id: permitstub
  call: '0xb20150b3a278165eda4ee06e8f0cd2fdcd65a96f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0xda8d6d5d4bee60d2b93dbd2689fedb9a13c8949e34a0a112f431ffd16a766d14'
  - '0x0f0425d66c7ed36b65b2e2350c982597fafde1f3ad0bad984a3994fce0714c45'
  reverts: true
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with code at the owner that answers the ERC-1271 magic value, the call reverts
  for:
  - action
  - justification
  - what
- id: permitnostub
  call: '0xb20150b3a278165eda4ee06e8f0cd2fdcd65a96f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0xda8d6d5d4bee60d2b93dbd2689fedb9a13c8949e34a0a112f431ffd16a766d14'
  - '0x0f0425d66c7ed36b65b2e2350c982597fafde1f3ad0bad984a3994fce0714c45'
  reverts: true
  says: the same call without that code reverts the same way
  for:
  - what
- id: approve
  call: '0xb20150b3a278165eda4ee06e8f0cd2fdcd65a96f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 5
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: the holder's own approve call succeeds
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
- who: r-0xb20150b3, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...)==_owner (LiquidityGaugeV6.vy:534-576), permitok returns true, permitstub reverts with ERC-1271 code at owner, approve from owner succeeds."
  claims: "3d3a25f0b8bc72da452ebd68e47909c39d49dc01738e0c72ebdf2e980a94fdfe"
related: []
---

## What happens

Permit accepts a valid signature, which it compares by ecrecover with the owner. Total supply reads 0. An owner holding code that answers ERC-1271 is not asked; the call reverts. The holder's own approve call works.

## Evidence

- [permit](https://etherscan.io/address/0xb20150b3a278165eda4ee06e8f0cd2fdcd65a96f#code) compares the ecrecover result with the owner.

## Reviewer notes

### Mechanism

recover shows the permit signature recovered by ecrecover and compared with the owner. permitok shows a valid signature accepted; permitstub and permitnostub show the same call reverting with and without code at the owner that answers ERC-1271. approve shows the direct call working. supply shows the supply read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: permitstub vs permitnostub: code answering ERC-1271 at the owner changes nothing, so the signature is not asked through ERC-1271.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
