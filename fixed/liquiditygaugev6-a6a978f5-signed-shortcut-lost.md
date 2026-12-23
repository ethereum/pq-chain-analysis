---
id: liquiditygaugev6-a6a978f5-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code can no longer use permit; its own approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6a978f506579bbe6008bfb69d6574c102eb1f29'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa6a978f506579bbe6008bfb69d6574c102eb1f29#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve directly from the account, instead of by permit signature, before moving it to real code.
evidence_level: source
checks:
- id: psrc
  source: '0xa6a978f506579bbe6008bfb69d6574c102eb1f29'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: asrc
  source: '0xa6a978f506579bbe6008bfb69d6574c102eb1f29'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
- id: pok
  call: '0xa6a978f506579bbe6008bfb69d6574c102eb1f29'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x00000000000000000000000000000000000000b1'
  - '1000'
  - '4000000000'
  - '27'
  - '0x867e730062628bb9027d5a6d7301bd7926d99a047fdd500d69c50bbda341e098'
  - '0x395f789019291b802f93c76b1a7136f143277a0ddfc286618f1521d33b44a2f6'
  is: 'true'
  says: a valid signature by the owner's key is accepted
  for:
  - what
- id: stoff
  call: '0xa6a978f506579bbe6008bfb69d6574c102eb1f29'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000c1'
  - '0x00000000000000000000000000000000000000b1'
  - '1000'
  - '4000000000'
  - '27'
  - '0xccb3667ce5286988487b093f3c7f1b6097494833c294e625fe54b424bd3db4ec'
  - '0x66ee07195af72607ec64bbb1cf685c007254faa67f5e5bd6294042d1133459fb'
  reverts: true
  says: a signature by another key for an owner without code reverts
  for:
  - what
- id: ston
  call: '0xa6a978f506579bbe6008bfb69d6574c102eb1f29'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000c1'
  - '0x00000000000000000000000000000000000000b1'
  - '1000'
  - '4000000000'
  - '27'
  - '0xccb3667ce5286988487b093f3c7f1b6097494833c294e625fe54b424bd3db4ec'
  - '0x66ee07195af72607ec64bbb1cf685c007254faa67f5e5bd6294042d1133459fb'
  override:
    '0x00000000000000000000000000000000000000c1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call with ERC-1271-answering code at the owner still reverts
  for:
  - what
- id: acall
  call: '0xa6a978f506579bbe6008bfb69d6574c102eb1f29'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b1'
  - '1000'
  from: '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  is: 'true'
  says: approve from the holder succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xa6a978f506579bbe6008bfb69d6574c102eb1f29'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xa6a978f506579bbe6008bfb69d6574c102eb1f29'
  fn: is_killed()(bool)
  args: []
  is: 'false'
  says: killed flag reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa6a978f5, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit at LiquidityGaugeV6.vy:573 asserts ecrecover == owner; ston shows ERC-1271 code is not asked; pok shows live today; approve (line 527) is the direct path."
  claims: "ebfaa7d6732353479b9dc9aae93178eb11563a7c91e0214524fea99014ed4b5f"
related: []
---

## What happens

The gauge's permit accepts an ECDSA signature only if it recovers to the owner; an owner holding real code is not asked. A valid signature is accepted today. The owner's own approve call needs no signature. Total supply reads 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xa6a978f506579bbe6008bfb69d6574c102eb1f29#code) compares the recovered address to the owner.

## Reviewer notes

### Mechanism

psrc shows the signature check is a comparison of the recovered address to the owner. stoff and ston run the same call, one without and one with code at the owner that answers the ERC-1271 magic value; both revert, so that code is not asked. pok shows a valid signature passes; acall shows the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: ston reverts like stoff.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
