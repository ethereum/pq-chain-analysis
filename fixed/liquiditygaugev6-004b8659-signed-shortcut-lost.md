---
id: liquiditygaugev6-004b8659-signed-shortcut-lost
format: 2
title: Gauge token permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; the direct approve still works
  for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x004b865973cabce8691cd0b9f5910246203a9eb4'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x004b865973cabce8691cd0b9f5910246203a9eb4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: ecrec
  source: '0x004b865973cabce8691cd0b9f5910246203a9eb4'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x004b865973cabce8691cd0b9f5910246203a9eb4'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit requires the deadline not to have passed
  for:
  - what
- id: supply
  call: '0x004b865973cabce8691cd0b9f5910246203a9eb4'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at this address
  for:
  - what
- id: valid
  call: '0x004b865973cabce8691cd0b9f5910246203a9eb4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x5627579d776d73a06ee0ed69da85ff3e8f10efa55c173a04fbb761e22ac86828'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x004b865973cabce8691cd0b9f5910246203a9eb4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  says: a junk signature is refused with no code at the owner
  for:
  - justification
  - what
- id: stub
  call: '0x004b865973cabce8691cd0b9f5910246203a9eb4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same junk signature is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x004b865973cabce8691cd0b9f5910246203a9eb4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: approve from the holder itself is accepted
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x004b8659, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge token''s permit accepts only an ECDSA recovery equal to the owner
    (no ERC-1271 branch) while approve from the holder still works; dormant (total supply 0); refuter agreed, no
    objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 branch; stub reverts with magic-value owner, approve works, totalSupply 0 backs dormant"
  claims: "70a36b761bf050513ff81b9241fd902c90a015ce6cc00f581b8cae024c00306e"
related: []
---

## What happens

The gauge deposit token accepts a permit only if ECDSA recovers the owner; it has no ERC-1271 branch. A holder whose account takes real code can no longer sign a permit, but approve from the holder still works. No token exists yet at this address, so the path is dormant.

## Evidence

- [permit](https://etherscan.io/address/0x004b865973cabce8691cd0b9f5910246203a9eb4#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

ecrec: permit accepts only an ECDSA recovery equal to the owner. valid: a signature by a throwaway key passes. stub: the same call with a junk signature reverts with and without an owner whose code answers the magic value. supply: totalSupply is zero. deadline: the only other guard read is the deadline.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: stub shows an owner answering the magic value is not accepted (ecrec shows no other branch).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
