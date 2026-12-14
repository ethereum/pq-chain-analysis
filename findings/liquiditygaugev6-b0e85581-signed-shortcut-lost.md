---
id: liquiditygaugev6-b0e85581-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only an ECDSA signature; approve is the same act by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0e855815490140d0b323f3bf853c5680c184e12'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xb0e855815490140d0b323f3bf853c5680c184e12#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by the direct approve call, not by permit, before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0xb0e855815490140d0b323f3bf853c5680c184e12'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the contract's title line
  for:
  - name
- id: permit-src
  source: '0xb0e855815490140d0b323f3bf853c5680c184e12'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0xb0e855815490140d0b323f3bf853c5680c184e12'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - what
- id: supply
  call: '0xb0e855815490140d0b323f3bf853c5680c184e12'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0xb0e855815490140d0b323f3bf853c5680c184e12'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag is false
  for:
  - what
- id: permit-ok
  call: '0xb0e855815490140d0b323f3bf853c5680c184e12'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000000abc'
  - '1'
  - '99999999999'
  - '27'
  - '0x994cb538a1cc98c32a113508cf2e23569587edbc39b5a78958f4d0267f3a68de'
  - '0x06f4635b18b2539d33ff3df797f6e82f1a70d5979b616605f936ce028f4702ad'
  is: 'true'
  says: a valid signature by a throwaway key's owner address is accepted
  for:
  - what
- id: noerc
  call: '0xb0e855815490140d0b323f3bf853c5680c184e12'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x0000000000000000000000000000000000000abc'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with an owner address that holds code answering the ERC-1271 magic value, a bad signature still reverts
  for:
  - action
  - justification
  - what
- id: noerc-plain
  call: '0xb0e855815490140d0b323f3bf853c5680c184e12'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x0000000000000000000000000000000000000abc'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same call with no code at the owner reverts too
  for:
  - what
- id: direct
  call: '0xb0e855815490140d0b323f3bf853c5680c184e12'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000abc'
  - '1'
  from: '0x5555555555555555555555555555555555555555'
  is: 'true'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an address that holds code can approve by a direct call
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
- who: r-0xb0e85581, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (LiquidityGaugeV6.vy:573), no killed guard, permit-ok accepts a valid signature; approve (line 527) is the direct twin."
  claims: "aa58b26323e2d98d70cb5a2637d6e012efb1ad3dbaef2df09b99fc885f8bfe06"
related: []
---

## What happens

Permit sets an allowance when the recovered signer equals the owner; an owner that holds code is not asked. The holder's own approve call needs no signature. Total supply reads 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xb0e855815490140d0b323f3bf853c5680c184e12#code) requires the recovered signer to equal the owner.

## Reviewer notes

### Mechanism

permit-src shows the recovery compared with the owner; permit-ok shows a valid signature is accepted; noerc and noerc-plain show an owner address holding code that answers the magic value gets the same revert as one without; direct shows approve works from such an address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: noerc and noerc-plain revert alike with the owner holding code or not (one variable changed).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
