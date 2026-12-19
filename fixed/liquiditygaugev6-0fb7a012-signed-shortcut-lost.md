---
id: liquiditygaugev6-0fb7a012-signed-shortcut-lost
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
  address: '0x0fb7a012ee5529af6dfa0566318f3ec37db14f00'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x0fb7a012ee5529af6dfa0566318f3ec37db14f00#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: ecrec
  source: '0x0fb7a012ee5529af6dfa0566318f3ec37db14f00'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x0fb7a012ee5529af6dfa0566318f3ec37db14f00'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit requires the deadline not to have passed
  for:
  - what
- id: supply
  call: '0x0fb7a012ee5529af6dfa0566318f3ec37db14f00'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at this address
  for:
  - what
- id: valid
  call: '0x0fb7a012ee5529af6dfa0566318f3ec37db14f00'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x89fe8f711159cc499676568cdc5fd1869c7499305f5d97ceba25738dde575c61'
  - '0x32dc220ce7d0d13b42e14cfdbe18fe25a96ee6c77e89e6a2315d27f70d33d4c9'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x0fb7a012ee5529af6dfa0566318f3ec37db14f00'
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
  call: '0x0fb7a012ee5529af6dfa0566318f3ec37db14f00'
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
  call: '0x0fb7a012ee5529af6dfa0566318f3ec37db14f00'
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
- id: killed
  call: '0x0fb7a012ee5529af6dfa0566318f3ec37db14f00'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed
  for:
  - what
- id: deposit
  source: '0x0fb7a012ee5529af6dfa0566318f3ec37db14f00'
  file: LiquidityGaugeV6.vy
  line: 414
  has: assert _addr != empty(address)
  says: the only assert in deposit is that the recipient is not the zero address, so it is open
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x0fb7a012, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''dormant'' is wrong; gauge is initialized, not killed, deposits open; say only that
    total supply is 0 at the pinned block (the card was edited after this answer)'
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ECDSA recovery equal to the owner, approve
    works; supply 0, gauge not killed, deposit open; the refuter''s objection (the card called the path dormant
    from total supply 0 alone, but deposit is open or the gauge is live but empty) was fixed by the author with
    checks that read the killed flag.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover==owner (LiquidityGaugeV6.vy:573), junk sig refused with 1271 stub, totalSupply 0, is_killed false, deposit only asserts non-zero recipient (:414)."
  claims: "c7800e8ca06daae9f7a6928c9d992a1763c5cfcf8e3589629eb3970594a30927"
related: []
---

## What happens

The gauge deposit token accepts a permit only if ECDSA recovers the owner; it has no ERC-1271 branch. A holder whose account takes real code can no longer sign a permit, but approve from the holder still works. Supply is 0 and the gauge is not killed; deposit is open, so this path is live but empty.

## Evidence

- [permit](https://etherscan.io/address/0x0fb7a012ee5529af6dfa0566318f3ec37db14f00#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

ecrec: permit accepts only an ECDSA recovery equal to the owner. valid: a signature by a throwaway key passes. stub: the same call with a junk signature reverts with and without an owner whose code answers the magic value. supply: totalSupply is zero. deadline: the only other guard read in permit is the deadline. killed: is_killed is false. deposit: deposit asserts only a non-zero recipient.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: stub shows an owner answering the magic value is not accepted (ecrec shows no other branch).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
