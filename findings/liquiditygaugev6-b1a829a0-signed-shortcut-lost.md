---
id: liquiditygaugev6-b1a829a0-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The permit path accepts only an ECDSA recovery of the owner; the holder's own approve call still
  works; supply reads 0.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1a829a05e618f7c4f50cb86f8f64fb86e42de5a'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xb1a829a05e618f7c4f50cb86f8f64fb86e42de5a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve by a direct call instead of a permit signature before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0xb1a829a05e618f7c4f50cb86f8f64fb86e42de5a'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source's title line names the contract
  for:
  - name
- id: recover
  source: '0xb1a829a05e618f7c4f50cb86f8f64fb86e42de5a'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ecrecover result to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: valid
  call: '0xb1a829a05e618f7c4f50cb86f8f64fb86e42de5a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - 5
  - 4102444800
  - 28
  - '0x48d7ba094eddf5d0993d504552b62f6c45987d2285cfdacca775406edff943d2'
  - '0x6a8bfab6cc997c82438f5d1448ed846f963a6b69988892e3ce1505c1f80effb2'
  is: true
  says: a valid owner signature is accepted by permit (nonce 0, far deadline)
  for:
  - what
- id: bad-sig
  call: '0xb1a829a05e618f7c4f50cb86f8f64fb86e42de5a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - 5
  - 4102444800
  - 28
  - '0x6a8bfab6cc997c82438f5d1448ed846f963a6b69988892e3ce1505c1f80effb2'
  - '0x48d7ba094eddf5d0993d504552b62f6c45987d2285cfdacca775406edff943d2'
  reverts: true
  says: the same call with r and s swapped (a wrong signature) reverts
  for:
  - justification
  - what
- id: bad-sig-stub
  call: '0xb1a829a05e618f7c4f50cb86f8f64fb86e42de5a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - 5
  - 4102444800
  - 28
  - '0x6a8bfab6cc997c82438f5d1448ed846f963a6b69988892e3ce1505c1f80effb2'
  - '0x48d7ba094eddf5d0993d504552b62f6c45987d2285cfdacca775406edff943d2'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the identical call reverts when the owner address holds code that returns the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0xb1a829a05e618f7c4f50cb86f8f64fb86e42de5a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 5
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: the holder's direct approve call returns true
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xb1a829a05e618f7c4f50cb86f8f64fb86e42de5a'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: total supply reads 0
  for:
  - justification
  - what
- id: killed
  call: '0xb1a829a05e618f7c4f50cb86f8f64fb86e42de5a'
  fn: is_killed()(bool)
  args: []
  is: true
  says: the killed flag reads true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb1a829a0, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); valid signature accepted, wrong one reverts even with ERC-1271 stub owner code, direct approve works."
  claims: "605c895c8e1b648eb7745ac6d5578e3ffc74106ab554fa682017b909f251353c"
related: []
---

## What happens

Permit sets an allowance when the recovered signer equals the owner; a wrong signature reverts even if the owner address holds code that answers ERC-1271. An owner whose account takes real code loses permit; its own approve call still works. Total supply reads 0 and the killed flag reads true.

## Evidence

- [permit](https://etherscan.io/address/0xb1a829a05e618f7c4f50cb86f8f64fb86e42de5a#code) requires the recovered address to equal the owner.

## Reviewer notes

### Mechanism

recover: the permit signature check compares the recovered address with the owner. valid: a valid owner signature is accepted. bad-sig and bad-sig-stub: the same wrong signature reverts whether or not the owner address holds code answering the ERC-1271 magic value. approve: the holder's direct approve returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for owners with code: bad-sig-stub shows a wrong signature still reverts when the owner holds code that answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
