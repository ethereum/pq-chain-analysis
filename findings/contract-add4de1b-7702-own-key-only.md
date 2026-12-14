---
id: contract-add4de1b-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: candidate
severity: INFORMATIONAL
justification: An account given this delegation accepted its own key's signature and refused one different key's.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xadd4de1b7c2e1e91255f5fa653e0e336ad556683'
  code: bytecode
  code_url: https://etherscan.io/address/0xadd4de1b7c2e1e91255f5fa653e0e336ad556683#code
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
- id: code
  code: '0xadd4de1b7c2e1e91255f5fa653e0e336ad556683'
  is: contract
  bytes: 3956
  says: the address holds 3,956 bytes of contract code
  for:
  - evidence-1
- id: own
  call: '0x089856c68b351db2fbb0ccb0f8e41c0022a9bed0'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041090fa265451528904021ea517db381eace45134d48710a700ce92e67122a0f7d338b3488793c6c34685a80ce9ca7f41a7d7f34f5438ecbec67a5b307f3b026221b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0x089856c68b351db2fbb0ccb0f8e41c0022a9bed0':
      code: '0xef0100add4de1b7c2e1e91255f5fa653e0e336ad556683'
  says: a delegated account accepts a call signed by its own key
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x089856c68b351db2fbb0ccb0f8e41c0022a9bed0'
  data: '0x6171d1c900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419642242e352b86920403aa12c91a91794fa1021c0fb930bcf1fdee847a16619a0fa31cc8e6c074d924623bf4d46eefb0881eb7c02ede0424f2fe6ed089443b331b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  override:
    '0x089856c68b351db2fbb0ccb0f8e41c0022a9bed0':
      code: '0xef0100add4de1b7c2e1e91255f5fa653e0e336ad556683'
  says: the same call signed by a different key reverts with Invalid signature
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
- who: r-0xadd4de1b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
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
  note: "tools/verify_card.py, another model, from --prepare: own returns 0x and other reverts 'Invalid signature' on the same call with the same delegation override, differing only in the signature; card claims no more than that."
  claims: "5f551433fd0d75a057708e062eb5972c57acc3ab90313f3f3d67f3e0cda5bd91"
related: []
---

## What happens

An account given only this delegation accepts a signature made by its own key and refuses one made by a different key (the one tested).

## Evidence

- [Contract code](https://etherscan.io/address/0xadd4de1b7c2e1e91255f5fa653e0e336ad556683#code) is on chain; two calls on an account given the delegation differ only in the signing key.

## Reviewer notes

### Mechanism

Check own: the signed entry returns for a signature by the account's own key. Check other: the same call signed by one different key reverts with Invalid signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not tested: other keys, other signature values, or an account whose code is not a delegation; check own and check other show only the delegated case with one key each.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
