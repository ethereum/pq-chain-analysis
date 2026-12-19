---
id: liquiditygaugev6-b0011e53-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; the holder's own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0011e53b508a7e00e654f08eeead129600cb920'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xb0011e53b508a7e00e654f08eeead129600cb920#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by calling approve directly before moving the account to real code, instead of signing
  a permit.
evidence_level: source
checks:
- id: src-name
  source: '0xb0011e53b508a7e00e654f08eeead129600cb920'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the contract's title line names LiquidityGaugeV6
  for:
  - name
- id: src-ecrecover
  source: '0xb0011e53b508a7e00e654f08eeead129600cb920'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: src-approve
  source: '0xb0011e53b508a7e00e654f08eeead129600cb920'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
- id: permit-valid
  call: '0xb0011e53b508a7e00e654f08eeead129600cb920'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - 4102444800
  - 28
  - '0x847bc16463228c1e06cf7076635a2fbf22d675796f27b8ef2191ca3d403d3759'
  - '0x51924e064d92fdc2ae25966aec6e32a3814d0982960267ad251afb0f00f88811'
  says: a permit signed by the owner's key passes
  is: true
  for:
  - what
- id: permit-plain-bad
  call: '0xb0011e53b508a7e00e654f08eeead129600cb920'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - 4102444800
  - 28
  - '0xcc017c59f7b2d526426ed64b63bd0d6b9c4a88fe3e3fcc217dd9ac370b996947'
  - '0x29958f8627cbdb0c8889c18007c52e27f12705ef510bb6f8c58b67ada5dd57a2'
  says: a permit signed by another key reverts for the same owner
  reverts: true
  for:
  - what
- id: permit-stub-bad
  call: '0xb0011e53b508a7e00e654f08eeead129600cb920'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - 4102444800
  - 28
  - '0xcc017c59f7b2d526426ed64b63bd0d6b9c4a88fe3e3fcc217dd9ac370b996947'
  - '0x29958f8627cbdb0c8889c18007c52e27f12705ef510bb6f8c58b67ada5dd57a2'
  says: the same call reverts when the owner holds code that answers the ERC-1271 magic value
  reverts: true
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: approve-direct
  call: '0xb0011e53b508a7e00e654f08eeead129600cb920'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - 1
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: the holder's direct approve call succeeds
  for:
  - action
  - justification
- id: supply
  call: '0xb0011e53b508a7e00e654f08eeead129600cb920'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xb0011e53b508a7e00e654f08eeead129600cb920'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb0011e53, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573) with no 1271 branch; permit-stub-bad reverts, approve-direct passes; permit has no killed guard, only deadline."
  claims: "629561635581cd677e97bc96b069ef20fa1061194521c21e3bcc53b21bb8d1e8"
related: []
---

## What happens

permit accepts a signature when the recovered address equals the owner. An owner holding code that answers ERC-1271 is not asked: a wrong signature still reverts. Total supply reads 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xb0011e53b508a7e00e654f08eeead129600cb920#code) compares the recovered address with the owner.

## Reviewer notes

### Mechanism

src-ecrecover compares the recovered address with the owner; permit-valid shows a valid signature passes; permit-stub-bad and permit-plain-bad differ only in code at the owner and both revert.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: permit-stub-bad reverts with an owner that answers the magic value, as permit-plain-bad does without it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
