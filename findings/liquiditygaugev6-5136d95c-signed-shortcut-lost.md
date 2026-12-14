---
id: liquiditygaugev6-5136d95c-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit takes only an ECDSA owner; the holder's own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5136d95caabdb1a7eba2a8d168a4bcf8fc54a2e2'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x5136d95caabdb1a7eba2a8d168a4bcf8fc54a2e2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not a permit signature, before moving their
  account to real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x5136d95caabdb1a7eba2a8d168a4bcf8fc54a2e2'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x5136d95caabdb1a7eba2a8d168a4bcf8fc54a2e2'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance for the caller with no signature
  for:
  - notes
- id: valid
  call: '0x5136d95caabdb1a7eba2a8d168a4bcf8fc54a2e2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x95A460a18Ddc3AD338CB669d6069aF7F15aF21f8'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xe7c061d3b15f5127a8f6662b53395c1db21738625d873ca289b37ad9801b74fe'
  - '0x382ceb34cf9095ce9e48508005da204e6bc67147275160e715cadc7f6717a7d7'
  is: 'true'
  says: permit succeeds for a signature made by the owner's own key
  for:
  - notes
- id: bad
  call: '0x5136d95caabdb1a7eba2a8d168a4bcf8fc54a2e2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x95A460a18Ddc3AD338CB669d6069aF7F15aF21f8'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x94a6e100eacc96aa45911ca4ac65e945b547b971adc5794e4538a30165ecae70'
  - '0x1bcd215d57beb96f4fee23034227157387db39a87c73b805ebe8b68d1a658b98'
  reverts: true
  says: permit reverts for a signature made by another key
  for:
  - what
- id: badstub
  call: '0x5136d95caabdb1a7eba2a8d168a4bcf8fc54a2e2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x95A460a18Ddc3AD338CB669d6069aF7F15aF21f8'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x94a6e100eacc96aa45911ca4ac65e945b547b971adc5794e4538a30165ecae70'
  - '0x1bcd215d57beb96f4fee23034227157387db39a87c73b805ebe8b68d1a658b98'
  reverts: true
  override:
    '0x95a460a18ddc3ad338cb669d6069af7f15af21f8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call still reverts when the owner's account has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: direct
  call: '0x5136d95caabdb1a7eba2a8d168a4bcf8fc54a2e2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x95A460a18Ddc3AD338CB669d6069aF7F15aF21f8'
  is: 'true'
  says: the holder's own approve call succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x5136d95caabdb1a7eba2a8d168a4bcf8fc54a2e2'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x5136d95caabdb1a7eba2a8d168a4bcf8fc54a2e2'
  fn: is_killed()(bool)
  args: []
  is: 'true'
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
- who: r-0x5136d95c, the row's refuter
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
    supply 0, killed flag true; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); badstub reverts with an ERC-1271 stub; valid permit succeeds at the block, so the path is live; supply 0 and killed read."
  claims: "31d57e09a9d634184e0b6c854c350a0704abedad1959c0c3f3ddbe62505820cf"
related: []
---

## What happens

Permit approves a spender only when ecrecover returns the owner, with no ERC-1271 branch: it reverts even if the owner's code answers the magic value. A holder whose account takes real code loses permit; approve still works. Total supply is 0 and no one holds a balance; the killed flag reads true.

## Evidence

- [permit](https://etherscan.io/address/0x5136d95caabdb1a7eba2a8d168a4bcf8fc54a2e2#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

ecrec shows the only signature test in permit is ecrecover against the owner. valid passes for the owner's key; bad and badstub revert identically, so owner code answering the magic value changes nothing. direct shows approve needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch in permit: badstub reverts with the stub in place.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
