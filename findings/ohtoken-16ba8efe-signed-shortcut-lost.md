---
id: ohtoken-16ba8efe-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses the signed permit; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16ba8efe847ebdfef99d399902ec29397d403c30'
  name: OhToken
  code: verified
  code_url: https://etherscan.io/address/0x16ba8efe847ebdfef99d399902ec29397d403c30#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: name
  call: '0x16ba8efe847ebdfef99d399902ec29397d403c30'
  fn: name()(string)
  is: Oh! Finance
  says: the token's name
  for:
  - what
- id: contract
  source: '0x16ba8efe847ebdfef99d399902ec29397d403c30'
  file: contracts/OhToken.sol
  line: 12
  has: contract OhToken is
  says: the contract is named OhToken
  for:
  - notes
- id: permit
  source: '0x16ba8efe847ebdfef99d399902ec29397d403c30'
  file: contracts/OhToken.sol
  line: 136
  has: 'require(owner == ecrecover(digest, v, r, s), "Permit: Invalid Signature");'
  says: permit compares the owner with the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: good
  call: '0x16ba8efe847ebdfef99d399902ec29397d403c30'
  data: '0xd505accf00000000000000000000000084871dab5b78ebf62f48d4690b94888156c53b1d00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c3991c0a60a1c02d135df9ebb829158763d09ee275d49a73e27f8d5c8939c3c2802446ae9c61dde38abd8147af7eb44ea34e80105eab4c23ccd9ae93b1d83c418'
  is: ''
  says: a valid signature of a throwaway owner is accepted by permit
  for:
  - notes
- id: badplain
  call: '0x16ba8efe847ebdfef99d399902ec29397d403c30'
  data: '0xd505accf00000000000000000000000084871dab5b78ebf62f48d4690b94888156c53b1d00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'Permit: Invalid Signature'
  says: an invalid signature reverts
  for:
  - what
- id: badstub
  call: '0x16ba8efe847ebdfef99d399902ec29397d403c30'
  data: '0xd505accf00000000000000000000000084871dab5b78ebf62f48d4690b94888156c53b1d00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222'
  override:
    '0x84871dab5b78ebf62f48d4690b94888156c53b1d':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'Permit: Invalid Signature'
  says: the same invalid signature reverts the same when the owner's code answers the ERC-1271 magic value
  for:
  - what
- id: direct
  call: '0x16ba8efe847ebdfef99d399902ec29397d403c30'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x84871dab5b78ebf62f48d4690b94888156c53b1d'
  is: true
  says: approve called directly by an account succeeds
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x16ba8efe, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the token''s permit accepts a signature only if ecrecover returns the owner,
    approve works; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner == ecrecover (contracts/OhToken.sol:136); badstub shows an owner answering ERC-1271 is not asked; direct approve succeeds; name and contract name read."
  claims: "12bb2094a24a6f78d51b777c1f598789437888d105b0b8bb9831cccdd2847495"
related: []
---

## What happens

The permit function of the token Oh! Finance accepts a signature only if ecrecover returns the owner; it never asks the owner's own code. A holder whose account takes real code can no longer approve by signature; approve called directly still works.

## Evidence

- [permit](https://etherscan.io/address/0x16ba8efe847ebdfef99d399902ec29397d403c30#code) requires the owner to equal the ecrecover result.

## Reviewer notes

### Mechanism

permit (source check permit) compares the owner with ecrecover. badstub and badplain: the same invalid signature reverts with the same reason with and without answering code at the owner. good: a valid signature is accepted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: badstub shows an owner whose code answers the magic value is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
