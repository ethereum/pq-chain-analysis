---
id: liquiditygaugev6-b7ef2e55-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Notice: once a holder''s account takes real code, permit stops for it while a direct approve still
  works.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7ef2e55ad867c31a5fc09058885d5a1b621beeb'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xb7ef2e55ad867c31a5fc09058885d5a1b621beeb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders whose accounts take real code to call approve themselves instead of signing a permit.
evidence_level: source
checks:
- id: title
  source: '0xb7ef2e55ad867c31a5fc09058885d5a1b621beeb'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the contract is named LiquidityGaugeV6
  for:
  - name
- id: permitfn
  source: '0xb7ef2e55ad867c31a5fc09058885d5a1b621beeb'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: a permit function exists
  for:
  - what
- id: ecr
  source: '0xb7ef2e55ad867c31a5fc09058885d5a1b621beeb'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: valid
  call: '0xb7ef2e55ad867c31a5fc09058885d5a1b621beeb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x31168eb2a792c5be0c987d9a23c1dfe2d1a57bc9bbf464b5c76e1088c0517eb5'
  - '0x0ffd701920533728fe651fbd9c772068959c129a69efc3fbe854063c96d137e9'
  is: 'true'
  says: a valid ECDSA permit signature of a throwaway key is accepted
  for:
  - what
- id: stubrev
  call: '0xb7ef2e55ad867c31a5fc09058885d5a1b621beeb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with ERC-1271-answering code at the owner, a bad signature is still refused
  for:
  - justification
  - what
- id: nostubrev
  call: '0xb7ef2e55ad867c31a5fc09058885d5a1b621beeb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same call without that code is refused too
  for:
  - what
- id: approvedirect
  call: '0xb7ef2e55ad867c31a5fc09058885d5a1b621beeb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  from: '0x5555555555555555555555555555555555555555'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: a caller holding code approves directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xb7ef2e55ad867c31a5fc09058885d5a1b621beeb'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply reads 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb7ef2e55, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) asserts ecrecover == _owner with no ERC-1271 path; valid call returned true, stub-code owner still reverted, approve works from code."
  claims: "41f7ce0a8efe73a75bc9ebf5954e1cc424e1f540de06b3cff54d40343000e0f3"
related: []
---

## What happens

A holder approves a spender by a signed permit or by calling approve. Permit accepts only a signature that recovers to the owner, so an owner holding code that answers ERC-1271 is refused. A valid signature is accepted today; total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0xb7ef2e55ad867c31a5fc09058885d5a1b621beeb#code) compares the recovered address with the owner.

## Reviewer notes

### Mechanism

ecr: the recovered address is compared with the owner. valid: a throwaway key's signature is accepted. stubrev and nostubrev: the same call with a junk signature reverts whether or not the owner address holds code that answers the ERC-1271 magic value. approvedirect: approve succeeds from an address holding that code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not-affected: stubrev and nostubrev show the same refusal, so ERC-1271 is not consulted for the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
