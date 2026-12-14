---
id: contract-11c22299-7702-own-key-only
format: 2
title: Account logic that accepts a signed request only from the account's own key
status: candidate
severity: INFORMATIONAL
justification: Given to an account as a delegation, it accepts that account's own signature and refuses another
  key's.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11c222991bfb46a14653babf3bea028405cbd584'
  code: bytecode
  code_url: https://etherscan.io/address/0x11c222991bfb46a14653babf3bea028405cbd584#code
  copies: 2
  family: 31074e65d00dc670c316e56e6f81892b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep this logic as an EIP-7702 delegation; do not give the account this code as real code.
evidence_level: bytecode
checks:
- id: own
  call: '0xd5d74081d8ee86e2f336b44c331936fe0e69180e'
  data: '0xb5893d42000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000412389d5af69e951493540e61f4386ec006f61090e58117d32f97e43e89098a8b25c74db42d59f836f1c0023afeac046b8c5611e7fb3eb1515ef4f1b77cc4ad1161c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0xd5d74081d8ee86e2f336b44c331936fe0e69180e':
      code: '0xef010011c222991bfb46a14653babf3bea028405cbd584'
  says: a signed call with the account's own key does not revert on the account given the delegation
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0xd5d74081d8ee86e2f336b44c331936fe0e69180e'
  data: '0xb5893d4200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041dbe058e67fd6ef8867d95c7cc77bd8c455d19ee165dff6f66b3638074d10467c769c07f26798314cd57c388c9793044eeab3a67df8e00554334b918c91b5ddfc1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x30cd7471'
  override:
    '0xd5d74081d8ee86e2f336b44c331936fe0e69180e':
      code: '0xef010011c222991bfb46a14653babf3bea028405cbd584'
  says: the same call signed by another key reverts on the same account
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
- who: r-0x11c22299, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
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
  note: "tools/verify_card.py, another model, from --prepare: Checks own/other differ only in the signature: own returns 0x, other reverts 0x30cd7471 on an account delegated to this code, so the signed path is live and the claims match."
  claims: "ddb0cb83b31de279155dbb4d976c9e83a810b00b767d44917c005553c72f6ddd"
related: []
---

## What happens

This code accepts a signed request only when the signature comes from the account that runs it. Given as a delegation to a test account, a call with that account's signature does not revert and another key's signature reverts.

## Evidence

- [Code page](https://etherscan.io/address/0x11c222991bfb46a14653babf3bea028405cbd584#code) of the unverified account logic.

## Reviewer notes

### Mechanism

Checks own and other call one signed entry on a throwaway account whose code is a delegation to this address; only the signing key differs: own passes, other reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Source is not verified; the claim is about this one signed entry only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
