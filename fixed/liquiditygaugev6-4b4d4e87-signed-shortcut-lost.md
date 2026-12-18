---
id: liquiditygaugev6-4b4d4e87-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost for an owner whose account takes real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b4d4e87cc5cd3995965dada97d7abde376f8426'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x4b4d4e87cc5cd3995965dada97d7abde376f8426#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code; do not rely on a signed
  permit afterwards.
evidence_level: source
checks:
- id: ec
  source: '0x4b4d4e87cc5cd3995965dada97d7abde376f8426'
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
  call: '0x4b4d4e87cc5cd3995965dada97d7abde376f8426'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x4e393dd3084c7c1ec629d670f7326444099490bf'
  - '0x0000000000000000000000000000000000001234'
  - '1'
  - '99999999999'
  - '27'
  - '0x556f3b336a318f57d9565f06d468ed6f0b1a6c996a3d3e8ca632fd07044a8283'
  - '0x5eee673380a6bd0a836930769ca8fb66f61c7a81cb613f8ebcb8e5b313f87b2f'
  is: 'true'
  says: a valid signature by a throwaway owner without code is accepted
  for:
  - notes
- id: badplain
  call: '0x4b4d4e87cc5cd3995965dada97d7abde376f8426'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x4e393dd3084c7c1ec629d670f7326444099490bf'
  - '0x0000000000000000000000000000000000001234'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x5eee673380a6bd0a836930769ca8fb66f61c7a81cb613f8ebcb8e5b313f87b2f'
  reverts: true
  says: a bad signature is refused for an owner without code
  for:
  - justification
  - what
- id: badstub
  call: '0x4b4d4e87cc5cd3995965dada97d7abde376f8426'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x4e393dd3084c7c1ec629d670f7326444099490bf'
  - '0x0000000000000000000000000000000000001234'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x5eee673380a6bd0a836930769ca8fb66f61c7a81cb613f8ebcb8e5b313f87b2f'
  override:
    '0x4e393dd3084c7c1ec629d670f7326444099490bf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same bad signature is refused when the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: direct
  call: '0x4b4d4e87cc5cd3995965dada97d7abde376f8426'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '1'
  from: '0x4e393dd3084c7c1ec629d670f7326444099490bf'
  override:
    '0x4e393dd3084c7c1ec629d670f7326444099490bf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: a direct approve works from an account that has code
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x4b4d4e87cc5cd3995965dada97d7abde376f8426'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x4b4d4e87cc5cd3995965dada97d7abde376f8426'
  fn: is_killed()(bool)
  is: 'false'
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
- who: r-0x4b4d4e87, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == owner (LiquidityGaugeV6.vy:573); badstub with ERC-1271 stub still reverts; direct approve works; supply 0 and is_killed false read."
  claims: "efa4b6779454bb60f88fd40082a01652774235e0eaea579289fbf9045d93ce25"
related: []
---

## What happens

The gauge token's permit accepts a signature only if ECDSA recovers the owner; no ERC-1271 answer from an account with real code is asked for. A holder whose account takes real code loses permit but can still approve directly. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x4b4d4e87cc5cd3995965dada97d7abde376f8426#code) recovers the signer with ecrecover and requires it to equal the owner.

## Reviewer notes

### Mechanism

ec shows the only signature check on the owner is the ecrecover comparison. badplain and badstub are the same call with a bad signature, once without and once with ERC-1271-answering code at the owner: both revert, so no ERC-1271 answer is asked for. valid shows a good signature passes for an owner without code. direct shows approve from the owner works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: badstub reverts although the owner's code answers the magic value.
- Ruled out: Dormancy: supply and killed are read in supply and killed; the path is not shown closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
