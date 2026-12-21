---
id: liquiditygaugev6-af5f77b8-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A permit needs an ECDSA signature that recovers to the owner; the holder's direct approve call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf5f77b8873c360daf93a30c96ba6a8a0b925b5b'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xaf5f77b8873c360daf93a30c96ba6a8a0b925b5b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call from the holder's account instead of a permit signature before
  it moves to real code.
evidence_level: source
checks:
- id: name
  source: '0xaf5f77b8873c360daf93a30c96ba6a8a0b925b5b'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source names the contract LiquidityGaugeV6
  for:
  - name
- id: ecr
  source: '0xaf5f77b8873c360daf93a30c96ba6a8a0b925b5b'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the ECDSA-recovered address with the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xaf5f77b8873c360daf93a30c96ba6a8a0b925b5b'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: live
  call: '0xaf5f77b8873c360daf93a30c96ba6a8a0b925b5b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3bdFE0BeB5CaE5D340Ee10c2788ae0EcD02b826c'
  - '0x0000000000000000000000000000000000001234'
  - '5'
  - '18446744073709551615'
  - 27
  - '0x60376ba940a799b76b482973a6ff25eb76164f1d62766ad9a52e722ab39231ca'
  - '0x1be1ebc48890d9d875435d342e511130626cefab774e9a438c9c817b140e70dc'
  is: true
  says: a valid signature of a throwaway owner passes
  for:
  - justification
  - what
- id: badsig
  call: '0xaf5f77b8873c360daf93a30c96ba6a8a0b925b5b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3bdFE0BeB5CaE5D340Ee10c2788ae0EcD02b826c'
  - '0x0000000000000000000000000000000000001234'
  - '5'
  - '18446744073709551615'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x1be1ebc48890d9d875435d342e511130626cefab774e9a438c9c817b140e70dc'
  reverts: true
  says: a bad signature reverts
  for:
  - what
- id: badstub
  call: '0xaf5f77b8873c360daf93a30c96ba6a8a0b925b5b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3bdFE0BeB5CaE5D340Ee10c2788ae0EcD02b826c'
  - '0x0000000000000000000000000000000000001234'
  - '5'
  - '18446744073709551615'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x1be1ebc48890d9d875435d342e511130626cefab774e9a438c9c817b140e70dc'
  override:
    '0x3bdfe0beb5cae5d340ee10c2788ae0ecd02b826c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same bad signature still reverts when the owner holds code that answers the ERC-1271 magic value
  for:
  - what
- id: direct
  call: '0xaf5f77b8873c360daf93a30c96ba6a8a0b925b5b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '5'
  from: '0x3bdFE0BeB5CaE5D340Ee10c2788ae0EcD02b826c'
  override:
    '0x3bdfe0beb5cae5d340ee10c2788ae0ecd02b826c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve works from an account that holds code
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
- who: r-0xaf5f77b8, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) asserts ecrecover == owner; live, badsig, badstub and direct checks all read as stated; only a deadline guards it, so it is live."
  claims: "4717b93d219ba210b186178213ec84f127dfc967efd58c2d1d418ce7d10c1a60"
related: []
---

## What happens

A permit is accepted when its ECDSA signature recovers to the owner, and a bad signature reverts. An owner that holds code answering ERC-1271 does not make a bad signature pass. The same account's direct approve call works. Total supply is 0.

## Evidence

- [permit](https://etherscan.io/address/0xaf5f77b8873c360daf93a30c96ba6a8a0b925b5b#code) compares the ECDSA-recovered address with the owner.

## Reviewer notes

### Mechanism

ecr shows the recovered address is compared with the owner. live shows a valid signature passes; badsig and badstub show a bad signature reverts with or without ERC-1271-answering code at the owner; direct shows approve from that account works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: badstub: ERC-1271-answering code at the owner does not make a bad signature pass.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
