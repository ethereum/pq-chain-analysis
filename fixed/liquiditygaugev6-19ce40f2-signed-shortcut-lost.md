---
id: liquiditygaugev6-19ce40f2-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path is lost; the holder can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19ce40f24beaa2da6aa0b2383f36e044d755ba03'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x19ce40f24beaa2da6aa0b2383f36e044d755ba03#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by a direct call from the account instead of a permit signature before the account takes
  real code.
evidence_level: source
checks:
- id: permitsrc
  source: '0x19ce40f24beaa2da6aa0b2383f36e044d755ba03'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit passes only if the recovered address equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: approvesrc
  source: '0x19ce40f24beaa2da6aa0b2383f36e044d755ba03'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance for the caller
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x19ce40f24beaa2da6aa0b2383f36e044d755ba03'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x19ce40f24beaa2da6aa0b2383f36e044d755ba03'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: permitok
  call: '0x19ce40f24beaa2da6aa0b2383f36e044d755ba03'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  - '0x0000000000000000000000000000000000000abc'
  - 1
  - 99999999999
  - 27
  - '0xefded899eac292ffe46a36365118168ea50b66a768e9c6adb8ad10667b2df256'
  - '0x30c868f7f62991c18cad2badbdbfa0a154d375fc2bfd37d83a2e4dfee11d5c34'
  is: true
  says: a valid owner signature is accepted by permit
  for:
  - what
- id: stubbad
  call: '0x19ce40f24beaa2da6aa0b2383f36e044d755ba03'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  - '0x0000000000000000000000000000000000000abc'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an invalid signature reverts although the owner has code that answers the ERC-1271 magic value
  for:
  - what
- id: nostubbad
  call: '0x19ce40f24beaa2da6aa0b2383f36e044d755ba03'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  - '0x0000000000000000000000000000000000000abc'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same invalid signature reverts with no code at the owner
  for:
  - what
- id: approveok
  call: '0x19ce40f24beaa2da6aa0b2383f36e044d755ba03'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000abc'
  - 1
  from: '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  is: true
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an owner with code approves by a direct call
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
- who: r-0x19ce40f2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ECDSA recovery equal to the owner, approve
    works; supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,_v,_r,_s) == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 branch; stubbad/nostubbad revert alike; approve (line 527) works from a coded owner"
  claims: "2a01ad762fecc4d588e3f41b731599596d2d8d471c3f9bd441e8f084fd08d3a3"
related: []
---

## What happens

The gauge's permit accepts a signature only if ECDSA recovery returns the owner; it never asks the owner's account. An owner whose account takes real code loses permit; approve by a direct call still works. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x19ce40f24beaa2da6aa0b2383f36e044d755ba03#code) requires the ECDSA recovery to equal the owner.

## Reviewer notes

### Mechanism

permitsrc recovers the signature and compares it with the owner. permitok: a valid signature passes. stubbad and nostubbad: an invalid signature fails identically with and without ERC-1271-answering code at the owner. approveok and approvesrc: direct approve works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stubbad reverts although the owner's code answers the magic value, same as nostubbad.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
