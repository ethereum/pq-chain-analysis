---
id: liquiditygaugev6-6eb6b591-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for such a holder; approve from the holder's own account still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6eb6b5915432c890df1999a491a6929998634bab'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x6eb6b5915432c890df1999a491a6929998634bab#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve by sending the approve call from the account itself, not by signing a permit, once that account
  takes real code.
evidence_level: source
checks:
- id: ecr
  source: '0x6eb6b5915432c890df1999a491a6929998634bab'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: appr
  source: '0x6eb6b5915432c890df1999a491a6929998634bab'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance
  for:
  - evidence-2
- id: good
  call: '0x6eb6b5915432c890df1999a491a6929998634bab'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '4102444800'
  - '27'
  - '0xb99cc4e08475ba749594282ffea070d6b19dedc36b3109dc8a2f8dc75df8f20c'
  - '0x63c503c1efa31d995595fcc9a95736c391c3f3d7fe28702e3d0e28aebac9e65d'
  is: 'true'
  says: a valid signature of a test key is accepted
  for:
  - what
- id: nostub
  call: '0x6eb6b5915432c890df1999a491a6929998634bab'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '4102444800'
  - '28'
  - '0x779cc47d9ef018edca0566b9e40e933da7844c064b9670365127db75b4aec3ff'
  - '0x0588f18f02615071299da8fc20a74cbaefb1794678ee172a4a392f1a801a9e0f'
  reverts: true
  says: a signature of another key is refused for an owner without code
  for:
  - what
- id: stub
  call: '0x6eb6b5915432c890df1999a491a6929998634bab'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '4102444800'
  - '28'
  - '0x779cc47d9ef018edca0566b9e40e933da7844c064b9670365127db75b4aec3ff'
  - '0x0588f18f02615071299da8fc20a74cbaefb1794678ee172a4a392f1a801a9e0f'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call is refused when the owner has code that answers the ERC-1271 magic value
  for:
  - what
- id: direct
  call: '0x6eb6b5915432c890df1999a491a6929998634bab'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 'true'
  says: approve from the holder's own account succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x6eb6b5915432c890df1999a491a6929998634bab'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x6eb6b5915432c890df1999a491a6929998634bab'
  fn: is_killed()(bool)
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
- who: r-0x6eb6b591, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 path (stub reverts); approve stays direct (line 527, direct ok)"
  claims: "5140eea39e25c8178dd1586a45b9ba81f35066307030c2f0473b2cce478bc908"
related: []
---

## What happens

Permit accepts an ECDSA signature from the owner only; a test key's valid signature passes. An owner with code that answers ERC-1271 is not asked. Total supply reads 0; the killed flag reads true. Holders whose accounts take real code lose permit; their own approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x6eb6b5915432c890df1999a491a6929998634bab#code) requires the recovered address to equal the owner.
- [approve](https://etherscan.io/address/0x6eb6b5915432c890df1999a491a6929998634bab#code) sets the allowance of the caller.

## Reviewer notes

### Mechanism

ecr shows the permit signature check compares the recovered address with the owner. good, stub and nostub show a valid signature passes, and a signature of another key fails with or without ERC-1271-answering code at the owner. direct and appr show approve from the holder works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: stub and nostub both revert for a signature of another key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
