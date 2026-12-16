---
id: contract-f79a946d-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: candidate
severity: INFORMATIONAL
justification: 'Notice: in the two calls read, the account''s own key''s signature runs the entry and another key''s
  is refused.'
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf79a946da542d16cc044e1b177fd970de05f4b0f'
  code: bytecode
  code_url: https://etherscan.io/address/0xf79a946da542d16cc044e1b177fd970de05f4b0f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: own
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  data: '0xc45a1eac000000000000000000000000000000000000000000000000000000000000100000000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000010030000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041c8b31e714235f7e554f571027482716bd1d7a8e9a281117fe16c536951af6cd104c1b6bb71b21e102452aefd0e843f35f929aba2732d59d53d4c1cd22d8657211c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001003'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef0100f79a946da542d16cc044e1b177fd970de05f4b0f'
    '0x0000000000000000000000000000000000001000':
      code: '0x600160005260206000f3'
    '0x0000000000000000000000000000000000001001':
      code: '0x600160005260206000f3'
  is: 0x
  says: an account given the delegation runs the signed entry with a v=27 signature by its own key and the call
    succeeds
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  data: '0xc45a1eac000000000000000000000000000000000000000000000000000000000000100000000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000010030000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000415dc231d2595350c49c80a242731ddb99193c04202d41a688969971f6c92219362b1581f964ad691a0a970696382a715c3c3c48d55efd166e8192f648c0b281201c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001003'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef0100f79a946da542d16cc044e1b177fd970de05f4b0f'
    '0x0000000000000000000000000000000000001000':
      code: '0x600160005260206000f3'
    '0x0000000000000000000000000000000000001001':
      code: '0x600160005260206000f3'
  reverts_with: '0x42d750dc'
  says: the same call with a signature by another key reverts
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
  note: "tools/verify_card.py, another model, from --prepare: Two differential calls on an account given the delegation differ only in the signature: own key succeeds (is 0x), other key reverts 0x42d750dc; claims are scoped to those two calls."
  claims: "a95f5501ec14eefe36a58393b91d0b883f127939c5481fbddecdf283743036e3"
related: []
---

## What happens

Given an account's delegation to this code, a signed entry runs with a signature by that account's own key. The same call with another key's signature reverts.

## Evidence

- [Code](https://etherscan.io/address/0xf79a946da542d16cc044e1b177fd970de05f4b0f#code) runs the signed entry in the two calls read.

## Reviewer notes

### Mechanism

own: the signed entry succeeds for the account's own key's signature. other: the same call with another key's signature reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
