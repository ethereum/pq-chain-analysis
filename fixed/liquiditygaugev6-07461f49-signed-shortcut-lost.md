---
id: liquiditygaugev6-07461f49-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit recovers only with ecrecover; an owner whose account takes real code loses it but can still
  approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07461f49783102b9063e2e79b5f47d4ee0b0d789'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x07461f49783102b9063e2e79b5f47d4ee0b0d789#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve directly instead of by permit before moving the account to real code.
evidence_level: source
checks:
- id: ecr
  source: '0x07461f49783102b9063e2e79b5f47d4ee0b0d789'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: good
  call: '0x07461f49783102b9063e2e79b5f47d4ee0b0d789'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '4102444800'
  - '27'
  - '0xf5ad81a8c177b64a33dab99bd79b476ba8bbe345aeca19d2b1bb9a6b35e7778f'
  - '0x2530f9ac6c63156c2ea77a685fd321fc1aaf1e40aecab3f7e4d08bf6f692dbfd'
  is: 'true'
  says: a valid signature by a throwaway owner passes permit with no code at the owner
  for:
  - what
- id: badstub
  call: '0x07461f49783102b9063e2e79b5f47d4ee0b0d789'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '4102444800'
  - '27'
  - '0xf5ad81a8c177b64a33dab99bd79b476ba8bbe345aeca19d2b1bb9a6b35e7778f'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: 'with a stub at the owner that answers the ERC-1271 magic value, a wrong signature still reverts: the owner
    is not asked'
  for:
  - justification
  - what
- id: badplain
  call: '0x07461f49783102b9063e2e79b5f47d4ee0b0d789'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '4102444800'
  - '27'
  - '0xf5ad81a8c177b64a33dab99bd79b476ba8bbe345aeca19d2b1bb9a6b35e7778f'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same wrong signature reverts with no code at the owner
  for:
  - what
- id: approve
  call: '0x07461f49783102b9063e2e79b5f47d4ee0b0d789'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  from: '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: the owner can still approve directly while its account has the stub code
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x07461f49783102b9063e2e79b5f47d4ee0b0d789'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: 'total supply is 0 at the block: nobody holds the token yet'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x07461f49, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ecrecover result equal to the owner,
    approve works; dormant (total supply 0); refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); a stub at the owner does not change a wrong signature's revert; approve works; permit runs at the block; totalSupply is 0."
  claims: "bd7438f97abaa31105e852a0b3b8d27f1c1366e92053bd273bfa3f8a94873763"
related: []
---

## What happens

permit sets an allowance only when ecrecover returns the owner; the owner's account is never asked through ERC-1271. An owner whose account takes real code loses signed approvals, but approve called by the owner still works. Nobody holds the token yet: total supply is 0.

## Evidence

- [permit](https://etherscan.io/address/0x07461f49783102b9063e2e79b5f47d4ee0b0d789#code) accepts the signature only if ecrecover returns the owner.

## Reviewer notes

### Mechanism

ecr: permit compares the ecrecover result to the owner. badstub and badplain: a wrong signature reverts the same way with and without a stub answering the ERC-1271 magic value at the owner, so no ERC-1271 call decides it. good: a valid signature passes. approve: the direct approval works from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: badstub shows the owner's answer does not change the result of a wrong signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
