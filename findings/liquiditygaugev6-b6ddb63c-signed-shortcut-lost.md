---
id: liquiditygaugev6-b6ddb63c-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit works only for an ECDSA signature by the owner; a holder can first move to real code and still
  approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6ddb63c6e16b84c9db628dc6c2f6fee2355caab'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xb6ddb63c6e16b84c9db628dc6c2f6fee2355caab#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, once your account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb6ddb63c6e16b84c9db628dc6c2f6fee2355caab'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  source: '0xb6ddb63c6e16b84c9db628dc6c2f6fee2355caab'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the contract's title line
  for:
  - name
- id: validsig
  call: '0xb6ddb63c6e16b84c9db628dc6c2f6fee2355caab'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3bdFE0BeB5CaE5D340Ee10c2788ae0EcD02b826c'
  - '0x0000000000000000000000000000000000001234'
  - 1000
  - 4102444800
  - 28
  - '0x19cbb102ce74b0e6926c253f1222e0b9df1bfa5e4e9b43e5b5ee96964c193182'
  - '0x6ec7004a5a28334b55037538293cdd4a94a6e2aebe3601cb7004224391a8f029'
  is: true
  says: a valid owner signature is accepted
  for:
  - justification
  - what
- id: nostub
  call: '0xb6ddb63c6e16b84c9db628dc6c2f6fee2355caab'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3bdFE0BeB5CaE5D340Ee10c2788ae0EcD02b826c'
  - '0x0000000000000000000000000000000000001234'
  - 1000
  - 4102444800
  - 28
  - '0x19cbb102ce74b0e6926c253f1222e0b9df1bfa5e4e9b43e5b5ee96964c193182'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: a bad signature reverts for an owner with no code
  for:
  - justification
  - what
- id: stub
  call: '0xb6ddb63c6e16b84c9db628dc6c2f6fee2355caab'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3bdFE0BeB5CaE5D340Ee10c2788ae0EcD02b826c'
  - '0x0000000000000000000000000000000000001234'
  - 1000
  - 4102444800
  - 28
  - '0x19cbb102ce74b0e6926c253f1222e0b9df1bfa5e4e9b43e5b5ee96964c193182'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  override:
    '0x3bdfe0beb5cae5d340ee10c2788ae0ecd02b826c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same bad signature still reverts when the owner holds code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0xb6ddb63c6e16b84c9db628dc6c2f6fee2355caab'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - 1000
  from: '0x3bdFE0BeB5CaE5D340Ee10c2788ae0EcD02b826c'
  is: true
  says: the holder's direct approve call works
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xb6ddb63c6e16b84c9db628dc6c2f6fee2355caab'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xb6ddb63c6e16b84c9db628dc6c2f6fee2355caab'
  fn: is_killed()(bool)
  args: []
  is: false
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
- who: r-0xb6ddb63c, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); stub check shows no ERC-1271 path; direct approve works; supply 0 and killed false were read."
  claims: "13edb428f7e5c3c665890b0cb930498f8fc545807906b1417d34b40e9939eb1d"
related: []
---

## What happens

The gauge lets a holder approve a spender by a direct call or by an ECDSA permit signature. The permit accepts only a signature that recovers to the owner; an owner with real code is not asked. Total supply reads 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xb6ddb63c6e16b84c9db628dc6c2f6fee2355caab#code) requires the ECDSA recovery to equal the owner.

## Reviewer notes

### Mechanism

ecdsa shows the recovered address must equal the owner. validsig shows a valid owner signature is accepted. stub and nostub give the same bad signature with and without code at the owner that answers the ERC-1271 magic value: both revert. approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 branch: stub and nostub revert alike, so an owner with code is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
