---
id: liquiditygaugev6-7d89aede-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path stops; the direct approve still works, so a holder can use it first.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d89aedef7d34dc8b0ca2fb532e8b32c5d60af30'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x7d89aedef7d34dc8b0ca2fb532e8b32c5d60af30#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders directly with approve before moving the account to real code; do not rely on permit afterwards.
evidence_level: source
checks:
- id: permit
  source: '0x7d89aedef7d34dc8b0ca2fb532e8b32c5d60af30'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the signed approval entry
  for:
  - what
- id: ecrec
  source: '0x7d89aedef7d34dc8b0ca2fb532e8b32c5d60af30'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the recovered address must equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: killedsrc
  source: '0x7d89aedef7d34dc8b0ca2fb532e8b32c5d60af30'
  file: LiquidityGaugeV6.vy
  line: 127
  has: 'is_killed: public(bool)'
  says: a killed flag is stored
  for:
  - notes
- id: supply
  call: '0x7d89aedef7d34dc8b0ca2fb532e8b32c5d60af30'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x7d89aedef7d34dc8b0ca2fb532e8b32c5d60af30'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: good
  call: '0x7d89aedef7d34dc8b0ca2fb532e8b32c5d60af30'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  - '4102444800'
  - '27'
  - '0x9f87b95ee19e44a352ad40d550187c104bf757ed30af59f7db7166b028c9ce87'
  - '0x2406925e896a488718095ebf41e60ec071242a2da11e6298fe8156ca087f5f25'
  is: 'true'
  says: a valid signature by the owner's key is accepted
  for:
  - what
- id: bad
  call: '0x7d89aedef7d34dc8b0ca2fb532e8b32c5d60af30'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  - '4102444800'
  - '28'
  - '0x0c9f94e9cbf0c6a8ec5409d295b9809bf32d5922a56e42d028f1cfc587c7c804'
  - '0x3e85b78654c254e5ec91f9918a662928795fb5c2bc86aaf9e405a27482bf9b7c'
  reverts: true
  says: a signature by another key is refused
  for:
  - what
- id: badstub
  call: '0x7d89aedef7d34dc8b0ca2fb532e8b32c5d60af30'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  - '4102444800'
  - '28'
  - '0x0c9f94e9cbf0c6a8ec5409d295b9809bf32d5922a56e42d028f1cfc587c7c804'
  - '0x3e85b78654c254e5ec91f9918a662928795fb5c2bc86aaf9e405a27482bf9b7c'
  reverts: true
  override:
    '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same signature is still refused when the owner has code that answers the ERC-1271 magic value
  for:
  - what
- id: approve
  call: '0x7d89aedef7d34dc8b0ca2fb532e8b32c5d60af30'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e'
  is: 'true'
  override:
    '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the owner with that code can approve directly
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
- who: r-0x7d89aede, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:534-573) only asserts ecrecover == _owner, no ERC-1271 call; badstub reverts like bad, approve with that code returns true; supply 0, killed false read."
  claims: "aa90ae4d7576bd9a47945f87e9593d1ce1741019ab99a9bf3de56c23f81137d0"
related: []
---

## What happens

Permit sets an allowance from an ECDSA signature that must recover to the owner. An owner whose account takes real code is not asked through ERC-1271, while approve still works for it. Total supply reads 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x7d89aedef7d34dc8b0ca2fb532e8b32c5d60af30#code) requires ecrecover to equal the owner, with no other signature check.

## Reviewer notes

### Mechanism

ecrec shows the recovered address compared with the owner; badstub vs bad differ only by code at the owner and both revert; good shows a valid signature is accepted; approve shows the direct call works with that code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: badstub reverts like bad although the owner's code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
