---
id: liquiditygaugev6-8df0b326-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for such a holder; the holder's own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8df0b326afe459589a521a583cc9dede84e90812'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x8df0b326afe459589a521a583cc9dede84e90812#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve with a direct approve call instead of a permit signature before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0x8df0b326afe459589a521a583cc9dede84e90812'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source names the contract LiquidityGaugeV6
  for:
  - name
- id: sig
  source: '0x8df0b326afe459589a521a583cc9dede84e90812'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the recovered address with the owner
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x8df0b326afe459589a521a583cc9dede84e90812'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x4e808E32029820B49c8E25F0da7260Ad02769C7F'
  - '0x0be83f693465adADCD88C570173866FD4A073Dc1'
  - '1'
  - '99999999999'
  - '28'
  - '0xf0cb7128be28f86193b08bcbf8fb030c50f53e48ceb17b428358655af85f2c38'
  - '0x4b3c9a2ca194e991b036be68cc5b8e7d090113224f92f3fd5bcbfc460beeae7a'
  is: 'true'
  says: a permit signed by the owner's own key is accepted
  for:
  - evidence-1
- id: stub
  call: '0x8df0b326afe459589a521a583cc9dede84e90812'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x0be83f693465adADCD88C570173866FD4A073Dc1'
  - '0x0be83f693465adADCD88C570173866FD4A073Dc1'
  - '1'
  - '99999999999'
  - '28'
  - '0xf0cb7128be28f86193b08bcbf8fb030c50f53e48ceb17b428358655af85f2c38'
  - '0x4b3c9a2ca194e991b036be68cc5b8e7d090113224f92f3fd5bcbfc460beeae7a'
  override:
    '0x0be83f693465adadcd88c570173866fd4a073dc1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: a signature by another key is refused for an owner whose code answers the ERC-1271 magic value
  for:
  - evidence-2
  - what
- id: approve
  call: '0x8df0b326afe459589a521a583cc9dede84e90812'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0be83f693465adADCD88C570173866FD4A073Dc1'
  - '1'
  from: '0x4e808E32029820B49c8E25F0da7260Ad02769C7F'
  is: 'true'
  says: the holder's own approve call succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x8df0b326afe459589a521a583cc9dede84e90812'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x8df0b326afe459589a521a583cc9dede84e90812'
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
- who: r-0x8df0b326, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 call; stub reverts, direct approve returns true, supply 0 and is_killed false read."
  claims: "dbe02fbc574aade21c9cb68bf28702c7625a3cbabe3d0dfe5274d15c4e52b27c"
related: []
---

## What happens

The gauge's permit approves a spender when ecrecover returns the owner; an owner whose code answers ERC-1271 is not asked. A holder whose account takes real code can no longer sign a permit; its own approve call works. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x8df0b326afe459589a521a583cc9dede84e90812#code) accepts a signature when ecrecover returns the owner.
- [permit](https://etherscan.io/address/0x8df0b326afe459589a521a583cc9dede84e90812#code) reverts for an owner whose code answers the ERC-1271 magic value.

## Reviewer notes

### Mechanism

sig shows the recovery compared with the owner; valid shows a signature by the owner's key accepted; stub shows an owner whose code answers the magic value refused with another key's signature; approve shows the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: stub reverts although the owner's code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
