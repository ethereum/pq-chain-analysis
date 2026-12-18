---
id: contract-167977ac-7702-own-key-only
format: 2
title: Signed requests run only if the account's own key signed them
status: confirmed
severity: INFORMATIONAL
justification: 'A notice: the logic takes the account''s own key and no other signer.'
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x167977acb52a49f55279d6ab7e48c954a4eced9b'
  code: bytecode
  code_url: https://etherscan.io/address/0x167977acb52a49f55279d6ab7e48c954a4eced9b#code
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
  code: '0x167977acb52a49f55279d6ab7e48c954a4eced9b'
  is: contract
  bytes: 4044
  says: The address holds 4,044 bytes of runtime code
  for:
  - evidence-1
- id: own
  call: '0xafdce073dd35fe65d916fec788d755024188e0cf'
  data: '0xd2c88a7c00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004104d64728cfe4eb0395ed0c5b8e233264f04270dda4460bc6078bea9633a94aac3a92fc2dccb30a0eb8a1075dcc47e4b5b023d4ec8099f4221ed8423bb859a71d1c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0xafdce073dd35fe65d916fec788d755024188e0cf':
      code: '0xef0100167977acb52a49f55279d6ab7e48c954a4eced9b'
  says: On a throwaway account given the delegation, a request signed by that account's own key returns without
    error
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0xafdce073dd35fe65d916fec788d755024188e0cf'
  data: '0xd2c88a7c00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041dda55d209027bae6e0c3c10ec8bb9590b77cb86420f408acc6e251871dc17a491a388ecdb6f8b2d96cfbdd398ad592ec62ff1b946383958032451954804fe0e81c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  override:
    '0xafdce073dd35fe65d916fec788d755024188e0cf':
      code: '0xef0100167977acb52a49f55279d6ab7e48c954a4eced9b'
  says: The same request with the same digest signed by a different key reverts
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
- who: r-0x167977ac, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: Checks own and other (same digest, only the signing key differs) show the signed call passes for the account's own key and reverts 0x8baa579f for another key; the code check backs the size."
  claims: "a7f1cbdf8f72fcfb894cfab28e0c5670af5c88afe354dcef57ae2ae9542cd7b9"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The code accepts a request signed by the account's own key and reverts when another key signs the same one. All 3 checks re-ran ok on the node at block 26,438,999."
  claims: "b5e69fc1c41b804e0507160722c208a218e7f05f54c67334f788b7fa59a267fb"
related: []
---

## What happens

This code runs a signed request only when the signature comes from the account running it. A request signed by any other key reverts.

## Evidence

- [The code](https://etherscan.io/address/0x167977acb52a49f55279d6ab7e48c954a4eced9b#code) accepts a request signed by the account's own key and reverts when another key signs the same one.

## Reviewer notes

### Mechanism

Checks own and other differ only in the signing key, on a throwaway account given the delegation; code reads the code size.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Source is not verified; nothing is claimed beyond the differential checks own and other.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
