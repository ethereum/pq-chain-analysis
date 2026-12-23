---
id: liquiditygaugev6-89679971-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit, while approve by the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8967997184afb72341389c24a15406d971fd1d9c'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x8967997184afb72341389c24a15406d971fd1d9c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve the spender with approve from the holder's own account before moving that account to real code.
evidence_level: source
checks:
- id: ecr
  source: '0x8967997184afb72341389c24a15406d971fd1d9c'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires ecrecover to return the owner
  for:
  - evidence-1
  - justification
  - what
- id: good
  call: '0x8967997184afb72341389c24a15406d971fd1d9c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 4102444800
  - 28
  - '0x0b436b6d5e3da45aedf029ba79b9ba1ab720ec42d7d397a75426be566519b9e2'
  - '0x568b2be1a44cc0720cdf559ef5556b0ea1a0faa7ce6659636b49648cc563dcd7'
  is: true
  says: a valid signature by the owner key is accepted
  for:
  - justification
- id: stub
  call: '0x8967997184afb72341389c24a15406d971fd1d9c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 4102444800
  - 28
  - '0x08144535daaf59b06ead26ddfe2f1b8da8c380dd9ade1d4c465401f5982f1465'
  - '0x77a4cfe6403003102ec989de1ba900d98c8a2de6b293d4f72eda0e8e2b3055d7'
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: an owner whose code answers the ERC-1271 magic value is refused
  for:
  - evidence-1
  - justification
  - what
- id: nostub
  call: '0x8967997184afb72341389c24a15406d971fd1d9c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 4102444800
  - 28
  - '0x08144535daaf59b06ead26ddfe2f1b8da8c380dd9ade1d4c465401f5982f1465'
  - '0x77a4cfe6403003102ec989de1ba900d98c8a2de6b293d4f72eda0e8e2b3055d7'
  reverts: true
  says: the same call with no code at the owner reverts the same way
  for:
  - what
- id: approve
  call: '0x8967997184afb72341389c24a15406d971fd1d9c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: the holder's direct approve succeeds
  for:
  - action
  - justification
  - what
- id: approve-src
  source: '0x8967997184afb72341389c24a15406d971fd1d9c'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the holder's allowance with no signature
  for:
  - action
  - what
- id: supply
  call: '0x8967997184afb72341389c24a15406d971fd1d9c'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x8967997184afb72341389c24a15406d971fd1d9c'
  fn: is_killed()(bool)
  is: false
  says: the killed flag is false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x89679971, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 branch; approve sets allowance for msg.sender (line 527); supply 0, is_killed false were read."
  claims: "90feafd4d7db55819b16bfb295c745f0109b6d7f4a9ce5ec947de869fad2013e"
related: []
---

## What happens

The permit function accepts a signature only when ecrecover returns the owner; an owner whose code answers ERC-1271 is refused. A holder whose account takes real code loses permit; approve by the holder still works. Total supply reads 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x8967997184afb72341389c24a15406d971fd1d9c#code) compares ecrecover's result with the owner and has no other signature check.

## Reviewer notes

### Mechanism

ecr: permit's only signature test is the ecrecover comparison. good: a valid signature by an owner key is accepted. stub: an owner with ERC-1271-answering code and a signature by another key reverts, as does nostub, the same call without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stub and nostub give the same revert: no ERC-1271 branch is reached for an owner with code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
