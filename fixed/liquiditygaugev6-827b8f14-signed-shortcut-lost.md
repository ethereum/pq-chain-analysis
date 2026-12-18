---
id: liquiditygaugev6-827b8f14-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for an owner whose account takes real code; the holder's own approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x827b8f142a54cc901a626911f4934a75a292f687'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x827b8f142a54cc901a626911f4934a75a292f687#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call from the account before moving it to real code.
evidence_level: source
checks:
- id: sup
  call: '0x827b8f142a54cc901a626911f4934a75a292f687'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: kill
  call: '0x827b8f142a54cc901a626911f4934a75a292f687'
  fn: is_killed()(bool)
  args: []
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0x827b8f142a54cc901a626911f4934a75a292f687'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x252Dae0A4b9d9b80F504F6418acd2d364C0c59cD'
  - '0x0000000000000000000000000000000000000abc'
  - '1'
  - '18446744073709551615'
  - '27'
  - '0xc0dc4edd4b77d394e9c1553c1db2e05a2f31a759b76617dbf620563112653314'
  - '0x61959f233e17cafd7c6f2e8c59e8a79a7ed9159c88fa07fac9cddbfc89436d45'
  says: a valid signature by a throwaway key is accepted for its own address
  is: 'true'
  for:
  - what
- id: nostub
  call: '0x827b8f142a54cc901a626911f4934a75a292f687'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000d1'
  - '0x0000000000000000000000000000000000000abc'
  - '1'
  - '18446744073709551615'
  - '27'
  - '0xc0dc4edd4b77d394e9c1553c1db2e05a2f31a759b76617dbf620563112653314'
  - '0x61959f233e17cafd7c6f2e8c59e8a79a7ed9159c88fa07fac9cddbfc89436d45'
  says: a signature by another key for an owner address is refused
  reverts: true
  for:
  - what
- id: stub
  call: '0x827b8f142a54cc901a626911f4934a75a292f687'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000d1'
  - '0x0000000000000000000000000000000000000abc'
  - '1'
  - '18446744073709551615'
  - '27'
  - '0xc0dc4edd4b77d394e9c1553c1db2e05a2f31a759b76617dbf620563112653314'
  - '0x61959f233e17cafd7c6f2e8c59e8a79a7ed9159c88fa07fac9cddbfc89436d45'
  says: the same call is still refused when the owner address holds code that answers the ERC-1271 magic value
  reverts: true
  override:
    '0x00000000000000000000000000000000000000d1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: approve
  call: '0x827b8f142a54cc901a626911f4934a75a292f687'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000abc'
  - '1'
  from: '0x252Dae0A4b9d9b80F504F6418acd2d364C0c59cD'
  is: 'true'
  says: the holder's own approve call succeeds
  for:
  - action
  - justification
  - what
- id: ecr
  source: '0x827b8f142a54cc901a626911f4934a75a292f687'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit's signature check is the recovered address equal to the owner
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x827b8f14, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature check is ecrecover == _owner (LiquidityGaugeV6.vy:573); ERC-1271 is never called; stub, approve, supply 0 and killed false checks all passed."
  claims: "8b866e0b5c968b3c41d15e0feb37b891aae1af30e279d0ac621fb82c19a94b15"
related: []
---

## What happens

Permit accepts a signature only if it recovers to the owner; an owner that answers ERC-1271 is not asked. Holders whose accounts take real code lose permit; their own approve still works. Total supply is 0, the killed flag reads false, and a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x827b8f142a54cc901a626911f4934a75a292f687#code) compares the recovered address with the owner.

## Reviewer notes

### Mechanism

ecr shows permit compares the recovered address with the owner. valid shows a valid signature is accepted; nostub and stub show the same refused call is unchanged by ERC-1271-answering code at the owner. approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stub: an owner address with code answering the ERC-1271 magic value is not asked, the call reverts as without it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
