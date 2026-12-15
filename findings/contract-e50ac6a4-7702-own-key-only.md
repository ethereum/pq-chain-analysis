---
id: contract-e50ac6a4-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: candidate
severity: INFORMATIONAL
justification: Signature accepted only for the account's own key in the differential; matters only if the account
  moves to real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe50ac6a4d710dfd67e37c66295fc8c1143b009e5'
  code: bytecode
  code_url: https://etherscan.io/address/0xe50ac6a4d710dfd67e37c66295fc8c1143b009e5#code
  copies: 2
  family: 6aa71ee6f0b6db3d47138fed80e72cf7
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Check how the account will sign before moving it to real code, because this logic checks the signature against
  the account itself.
evidence_level: bytecode
checks:
- id: own
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  data: '0xdc4e56a80000000000000000000000001563915e194d8cfba1943570603f7606a31155080000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041d9f3d4679e88699e5031b9dbecd885ae64f76075ccaf7253b73b9ee6678bfa9632ba0c72f0b29b0c6a0b5be75ba0949f1313f5578381d124b325c40c85a6fc661c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef0100e50ac6a4d710dfd67e37c66295fc8c1143b009e5'
  is: 0x
  says: an account given the delegation accepts a request signed by its own key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  data: '0xdc4e56a80000000000000000000000001563915e194d8cfba1943570603f7606a31155080000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041c648fc193f8f5f3d8abb0897c8dbfdcf2caf1af9d34d29cfb6e9d6ccdb17a8ad1e05b88f4fbfa5500b5528086b5f1f27019e358addfa6af286e3479874873f411b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef0100e50ac6a4d710dfd67e37c66295fc8c1143b009e5'
  reverts_with: Invalid signature
  says: the same request signed by another key is refused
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
  rating: LOW
  pattern: PQ-20
reviews:
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential) (candidate, bytecode evidence: unverified code);
    refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Differential own (ok, returns 0x) vs other (reverts 'Invalid signature'), only the signature changed, backs the claims; the card states only the 7702 case."
  claims: "ca0323013636222a8e4dcb6dde251491292d74d1d00b2e9431b80241a04912d4"
related: []
---

## What happens

On an account given this code as an EIP-7702 delegation, a request signed by the account's own key goes through. The same request signed by another key is refused with Invalid signature.

## Evidence

- [Code page](https://etherscan.io/address/0xe50ac6a4d710dfd67e37c66295fc8c1143b009e5#code) of the contract the delegation points to.

## Reviewer notes

### Mechanism

Check own: an account given the delegation answers the signed call without reverting when the signature is the account's own key's. Check other: with the signature from a different key, and nothing else changed, it reverts with Invalid signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Real code at the account was not tried; only the EIP-7702 delegation case is differential.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
