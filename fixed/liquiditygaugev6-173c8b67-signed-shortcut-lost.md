---
id: liquiditygaugev6-173c8b67-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit recovers with ecrecover only; the holder's own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x173c8b67823a4f7d80cb4d2b4ef375c2137d70cd'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x173c8b67823a4f7d80cb4d2b4ef375c2137d70cd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve from the account itself, not with a permit signature, once its account takes
  real code.
evidence_level: source
checks:
- id: ec
  source: '0x173c8b67823a4f7d80cb4d2b4ef375c2137d70cd'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose ecrecover result equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: good
  call: '0x173c8b67823a4f7d80cb4d2b4ef375c2137d70cd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000005678'
  - 100
  - 99999999999
  - 28
  - '0x892357ddf0742ef47e4cb05b1d66bc137678ce9868e6de2d3196b4a28406b14c'
  - '0x2ddacccc6f6beb121b745a68d487cba7f01cb1274e7a3bc7965988f2a834113c'
  is: true
  says: a valid signature of the owner key is accepted
  for:
  - justification
  - what
- id: badstub
  call: '0x173c8b67823a4f7d80cb4d2b4ef375c2137d70cd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000005678'
  - 100
  - 99999999999
  - 27
  - '0x6965dd6512422a4f38f0968bda308e636204533d528a3459d78497d96f6903db'
  - '0x673a64d99e89190d3140e9cbd7b0fff8aba861374c0d6f7143a6abdfd4020c27'
  reverts: true
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a signature of another key is refused although the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: badplain
  call: '0x173c8b67823a4f7d80cb4d2b4ef375c2137d70cd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000005678'
  - 100
  - 99999999999
  - 27
  - '0x6965dd6512422a4f38f0968bda308e636204533d528a3459d78497d96f6903db'
  - '0x673a64d99e89190d3140e9cbd7b0fff8aba861374c0d6f7143a6abdfd4020c27'
  reverts: true
  says: the same signature is refused with no code at the owner
  for:
  - what
- id: approve
  call: '0x173c8b67823a4f7d80cb4d2b4ef375c2137d70cd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000005678'
  - 100
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the holder's direct approve succeeds from an account with code
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x173c8b67823a4f7d80cb4d2b4ef375c2137d70cd'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x173c8b67823a4f7d80cb4d2b4ef375c2137d70cd'
  fn: is_killed()(bool)
  is: false
  says: is_killed reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x173c8b67, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ECDSA recovery equal to the owner, approve
    works; supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) asserts ecrecover == _owner; badstub/badplain both revert, so no ERC-1271 branch; approve works; supply 0, is_killed false state live/dormant."
  claims: "907f65b35e091aca84fcde7dd78c915e22d364c416e202424c9f526a9382833f"
related: []
---

## What happens

The gauge's permit accepts a signature only if ecrecover returns the owner, and never asks the owner's own code. A holder whose account takes real code loses permit; approve from the holder still works. Total supply is 0 and no one holds a balance at the block; is_killed reads false.

## Evidence

- [permit](https://etherscan.io/address/0x173c8b67823a4f7d80cb4d2b4ef375c2137d70cd#code) requires ecrecover of the digest to equal the owner.

## Reviewer notes

### Mechanism

ec: permit requires ecrecover == _owner. good: a valid signature from the owner key is accepted. badstub and badplain: a signature of another key is refused with and without an ERC-1271-answering stub at the owner, so the stub is never asked. approve: the holder's direct approve works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: badstub vs badplain: the stub at the owner changes nothing, so no ERC-1271 branch is reached.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
