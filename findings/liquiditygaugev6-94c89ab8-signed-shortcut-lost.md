---
id: liquiditygaugev6-94c89ab8-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit uses ecrecover only; a holder can still approve directly, so the holder moves first, no funds
  at stake.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94c89ab828fdf513cea37bd33d552147726ec8ed'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x94c89ab828fdf513cea37bd33d552147726ec8ed#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code; permit then stops for
  it.
evidence_level: source
checks:
- id: ecr
  source: '0x94c89ab828fdf513cea37bd33d552147726ec8ed'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the ecrecover result with the owner
  for:
  - evidence-1
  - justification
  - what
- id: approvesrc
  source: '0x94c89ab828fdf513cea37bd33d552147726ec8ed'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance for the caller with no signature
  for:
  - action
- id: namefile
  source: '0x94c89ab828fdf513cea37bd33d552147726ec8ed'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the verified source is the file LiquidityGaugeV6.vy
  for:
  - name
- id: permitok
  call: '0x94c89ab828fdf513cea37bd33d552147726ec8ed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000000abc'
  - '1000'
  - '99999999999'
  - '28'
  - '0x7b5dfc7b3bd530383b2ebd906f83c920f605b0ce869cba622886ca118bb7a127'
  - '0x7f0dd8ec69f9724294c3e987f5d08e275cfaf49ee57872d4d00e06eb93911ec1'
  is: 'true'
  says: a valid signature of a throwaway key is accepted
  for:
  - justification
  - what
- id: permitbad
  call: '0x94c89ab828fdf513cea37bd33d552147726ec8ed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000000abc'
  - '1000'
  - '99999999999'
  - '28'
  - '0x7b5dfc7b3bd530383b2ebd906f83c920f605b0ce869cba622886ca118bb7a127'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts: true
  says: the same call with the s value changed is refused
  for:
  - what
- id: permitstub
  call: '0x94c89ab828fdf513cea37bd33d552147726ec8ed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000000abc'
  - '1000'
  - '99999999999'
  - '28'
  - '0x7b5dfc7b3bd530383b2ebd906f83c920f605b0ce869cba622886ca118bb7a127'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts: true
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same bad signature is refused when the owner address holds code that returns the ERC-1271 magic value
  for:
  - justification
  - what
- id: approveok
  call: '0x94c89ab828fdf513cea37bd33d552147726ec8ed'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000abc'
  - '1000'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 'true'
  says: a direct approve by the holder succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x94c89ab828fdf513cea37bd33d552147726ec8ed'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x94c89ab828fdf513cea37bd33d552147726ec8ed'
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
- who: r-0x94c89ab8, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); permitstub refuses a bad signature for a magic-value owner; approve at :527 needs no signature; supply 0, killed false read."
  claims: "e327c7f47a42c001af6bcd223ede67ba6863fefbfef12472cce2d6a77c2b37d8"
related: []
---

## What happens

Permit accepts a signature only if ecrecover returns the owner. A bad signature for an owner address holding code that answers the ERC-1271 magic value is still refused. A holder can still call approve directly. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x94c89ab828fdf513cea37bd33d552147726ec8ed#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

ecr shows the only signature check in permit is the ecrecover comparison. permitok accepts a valid signature of a throwaway key, permitbad refuses a changed one, permitstub refuses it again with the owner address given code that answers the magic value. approveok shows the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: permitstub shows a bad signature for an owner with code answering the magic value is refused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
