---
id: liquiditygaugev6-9a439269-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: An owner loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a439269c2779d5900ccfde02f2fdf8f839e5fd1'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x9a439269c2779d5900ccfde02f2fdf8f839e5fd1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  source: '0x9a439269c2779d5900ccfde02f2fdf8f839e5fd1'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source names this contract
  for:
  - name
- id: recover
  source: '0x9a439269c2779d5900ccfde02f2fdf8f839e5fd1'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ecrecover and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x9a439269c2779d5900ccfde02f2fdf8f839e5fd1'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve acts for the caller without a signature
  for:
  - what
- id: no-1271
  bytecode: '0x9a439269c2779d5900ccfde02f2fdf8f839e5fd1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x9a439269c2779d5900ccfde02f2fdf8f839e5fd1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: supply
  call: '0x9a439269c2779d5900ccfde02f2fdf8f839e5fd1'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x9a439269c2779d5900ccfde02f2fdf8f839e5fd1'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: live
  call: '0x9a439269c2779d5900ccfde02f2fdf8f839e5fd1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x85060A96bc623Ab75d068D7A6AF9F38784865d01'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x4e03c0d2fc87af080d101adb60750470f4f216f7bd083f27aa3d63d3116cdd95'
  - '0x7ab497ea46739787a002b59e168adec602a07a7934f323606bc1f6d670780fe3'
  is: true
  says: permit accepts a valid signature of a throwaway key
  for:
  - what
- id: bad-sig
  call: '0x9a439269c2779d5900ccfde02f2fdf8f839e5fd1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x85060A96bc623Ab75d068D7A6AF9F38784865d01'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x4e03c0d2fc87af080d101adb60750470f4f216f7bd083f27aa3d63d3116cdd95'
  - '0x0000000000000000000000000000000000000000000000000000000000000005'
  reverts: true
  says: the same permit with a wrong signature reverts
  for:
  - notes
- id: stub-bad
  call: '0x9a439269c2779d5900ccfde02f2fdf8f839e5fd1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x85060A96bc623Ab75d068D7A6AF9F38784865d01'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x4e03c0d2fc87af080d101adb60750470f4f216f7bd083f27aa3d63d3116cdd95'
  - '0x0000000000000000000000000000000000000000000000000000000000000005'
  override:
    '0x85060a96bc623ab75d068d7a6af9f38784865d01':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with an ERC-1271 stub that answers the magic value at the owner, the wrong signature still reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x9a439269c2779d5900ccfde02f2fdf8f839e5fd1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  from: '0x85060A96bc623Ab75d068D7A6AF9F38784865d01'
  is: true
  says: the owner's direct approve call succeeds
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9a439269, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == _owner (LiquidityGaugeV6.vy:573); stub-bad shows no 1271 fallback; direct approve works (line 527); live state read: supply 0, killed false, permit accepts."
  claims: "3ced6dae3f216cc9e6b2de89b0700c1003afe3ebd501e61f0071a9a405c15383"
related: []
---

## What happens

The gauge lets an owner approve a spender with an ECDSA-signed permit or with a direct approve call. Total supply is 0 and the killed flag reads false; permit accepts a valid signature. An owner whose account takes real code can no longer use permit; its direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x9a439269c2779d5900ccfde02f2fdf8f839e5fd1#code) requires the recovered address to equal the owner; the owner's own account is not asked.

## Reviewer notes

### Mechanism

recover shows permit recovering the signer with ecrecover and requiring it to equal the owner. live shows a valid signature passing; bad-sig and stub-bad show a wrong signature reverting with and without an ERC-1271-answering stub at the owner. approve shows the direct call working from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: stub-bad reverts like bad-sig, and no-1271 and no-1271-legacy find neither selector in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
