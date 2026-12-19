---
id: liquiditygaugev6-580f6771-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit takes only an ECDSA signature; a holder can still approve directly, so a notice only.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x580f6771fb44400c2a138cf695757f3714841dde'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x580f6771fb44400c2a138cf695757f3714841dde#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve the spender with a direct approve call instead of a permit signature before moving the account to
  real code.
evidence_level: source
checks:
- id: ecr
  source: '0x580f6771fb44400c2a138cf695757f3714841dde'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit's signature check is ecrecover compared with the owner
  for:
  - evidence-1
  - justification
  - what
- id: approvesrc
  source: '0x580f6771fb44400c2a138cf695757f3714841dde'
  file: LiquidityGaugeV6.vy
  lines:
  - 527
  - 528
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly
  for:
  - action
- id: validsig
  call: '0x580f6771fb44400c2a138cf695757f3714841dde'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x43eB444b9Cc2ba6C2B96c7E226547e252f6d3a8e'
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  - '4102444800'
  - '27'
  - '0x226601b70008e5f960424fdbd33baf7c98ef5295e257550b1ba3823e4cedf6a0'
  - '0x46cdcbcacbbe37dc30fdac3937a8d32eb91d9aaeb973b03d4c3e791803e1e928'
  is: 'true'
  says: a valid permit signature by a throwaway owner is accepted
  for:
  - justification
  - what
- id: badnostub
  call: '0x580f6771fb44400c2a138cf695757f3714841dde'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x43eB444b9Cc2ba6C2B96c7E226547e252f6d3a8e'
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  - '4102444800'
  - '28'
  - '0x5c205e4e490283dd42d608fcbff0ac95ea72ef47eeaf763ee0d100c5e326b4b0'
  - '0x3649b43a52368ed2690b15b4433ea9ab0fe117581d922b3323b99ae1e6f2b868'
  reverts: true
  says: a signature by another key is refused for the owner
  for:
  - notes
- id: badstub
  call: '0x580f6771fb44400c2a138cf695757f3714841dde'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x43eB444b9Cc2ba6C2B96c7E226547e252f6d3a8e'
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  - '4102444800'
  - '28'
  - '0x5c205e4e490283dd42d608fcbff0ac95ea72ef47eeaf763ee0d100c5e326b4b0'
  - '0x3649b43a52368ed2690b15b4433ea9ab0fe117581d922b3323b99ae1e6f2b868'
  override:
    '0x43eb444b9cc2ba6c2b96c7e226547e252f6d3a8e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call is still refused when the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x580f6771fb44400c2a138cf695757f3714841dde'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  from: '0x43eB444b9Cc2ba6C2B96c7E226547e252f6d3a8e'
  is: 'true'
  says: the owner can approve directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x580f6771fb44400c2a138cf695757f3714841dde'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x580f6771fb44400c2a138cf695757f3714841dde'
  fn: is_killed()(bool)
  args: []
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
- who: r-0x580f6771, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit's only check is ecrecover == _owner (LiquidityGaugeV6.vy:573); badstub refuses a wrong signature despite a 1271 stub, validsig accepts, approve works directly; supply 0, killed false."
  claims: "e23009b9cea32e8980221ff016d3246cb0bb188bfe83dae949ee321ef2f1ffa9"
related: []
---

## What happens

Permit sets an allowance when an ECDSA signature recovers to the owner; there is no other signature check. An owner with real code gets no other route in permit, while a direct approve still works. Total supply reads 0, the killed flag reads false and a valid signature is accepted: permit is live.

## Evidence

- [permit](https://etherscan.io/address/0x580f6771fb44400c2a138cf695757f3714841dde#code) accepts the signature only when ecrecover returns the owner.

## Reviewer notes

### Mechanism

ecr shows the only signature check in permit. validsig: a valid owner signature is accepted. badstub: a signature by another key is refused even when the owner has code answering the ERC-1271 magic value. approve and approvesrc: a direct approve works from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: badstub shows a stubbed owner with a wrong signature is still refused, the same as without the stub (badnostub).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
