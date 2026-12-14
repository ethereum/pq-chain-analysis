---
id: liquiditygaugev6-6034d87c-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves its account to real code can no longer sign a permit; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6034d87cd118dcbd0bc00b5160860fa60731372c'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x6034d87cd118dcbd0bc00b5160860fa60731372c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve from the account instead of a permit signature before moving the account to
  real code.
evidence_level: source
checks:
- id: permitsrc
  source: '0x6034d87cd118dcbd0bc00b5160860fa60731372c'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the permit function
  for:
  - evidence-1
- id: rec
  source: '0x6034d87cd118dcbd0bc00b5160860fa60731372c'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires ecrecover to return the owner
  for:
  - evidence-1
  - justification
  - what
- id: approvesrc
  source: '0x6034d87cd118dcbd0bc00b5160860fa60731372c'
  file: LiquidityGaugeV6.vy
  line: 514
  has: def approve(
  says: the approve function
  for:
  - action
- id: supply
  call: '0x6034d87cd118dcbd0bc00b5160860fa60731372c'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x6034d87cd118dcbd0bc00b5160860fa60731372c'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0x6034d87cd118dcbd0bc00b5160860fa60731372c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x346ae8b932f5680dab9f7cc52ad885d18b5d4e97780bcdb3fa626087988ccd0d'
  - '0x140eb7b025f861d7b81c6116e4b55cc6fe8659c12df1ebf742b2797d0e0ee28f'
  is: 'true'
  says: permit accepts a valid signature of a throwaway key
  for:
  - what
- id: badval
  call: '0x6034d87cd118dcbd0bc00b5160860fa60731372c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - '6'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x346ae8b932f5680dab9f7cc52ad885d18b5d4e97780bcdb3fa626087988ccd0d'
  - '0x140eb7b025f861d7b81c6116e4b55cc6fe8659c12df1ebf742b2797d0e0ee28f'
  reverts: true
  says: the same signature for another value is refused
  for:
  - notes
- id: plain
  call: '0x6034d87cd118dcbd0bc00b5160860fa60731372c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x346ae8b932f5680dab9f7cc52ad885d18b5d4e97780bcdb3fa626087988ccd0d'
  - '0x140eb7b025f861d7b81c6116e4b55cc6fe8659c12df1ebf742b2797d0e0ee28f'
  reverts: true
  says: permit for an owner address with no code and another key's signature reverts
  for:
  - notes
- id: stubfail
  call: '0x6034d87cd118dcbd0bc00b5160860fa60731372c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x346ae8b932f5680dab9f7cc52ad885d18b5d4e97780bcdb3fa626087988ccd0d'
  - '0x140eb7b025f861d7b81c6116e4b55cc6fe8659c12df1ebf742b2797d0e0ee28f'
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call with owner code that returns the ERC-1271 magic value still reverts
  for:
  - justification
  - what
- id: approve
  call: '0x6034d87cd118dcbd0bc00b5160860fa60731372c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 'true'
  says: approve from a holder succeeds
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
- who: r-0x6034d87c, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); owner code returning the ERC-1271 magic value still reverts (stubfail vs plain); approve works."
  claims: "1a8d4918a0b2fcbf42e93eca9f493f9f848cf5a2f861ce80fe9c002690be7ae3"
related: []
---

## What happens

The gauge's permit accepts a signature only if ecrecover returns the owner; it has no ERC-1271 branch. A holder whose account takes real code can no longer sign a permit; approve from the holder still works. Total supply is 0, the killed flag reads false, and a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x6034d87cd118dcbd0bc00b5160860fa60731372c#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

permit (permitsrc) requires ecrecover to equal the owner (rec). With code answering the ERC-1271 magic value at the owner, the same permit call still reverts (stubfail, plain). approve works from a holder (approve).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the call with owner code answering the magic value (stubfail) reverts like the call without it (plain).
- Ruled out: Dormant path: a valid signature is accepted (valid) and a changed value is refused (badval).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
