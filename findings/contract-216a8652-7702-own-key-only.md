---
id: contract-216a8652-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: candidate
severity: INFORMATIONAL
justification: The account's own key passed and a different key reverted; a notice for its key holder.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x216a86523b6620085ee00c84aaeb42b9dbb815f9'
  code: bytecode
  code_url: https://etherscan.io/address/0x216a86523b6620085ee00c84aaeb42b9dbb815f9#code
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
  call: '0x61f815d58bbef32e1652c50edbbb5cc78f6d94a4'
  data: '0xf58b8f7800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000569e75fc77c1a856f6daaf9e69d8a9566ca34aa47f9133711ce065a571af0cfd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000418f094f22af687dba64f56e0810e616e89ffcab79c6851fda62a4494a8aad60da56a7dadf27011073aebbd2148a63e2d51d39225b0d08721a66ba0bc026a9ed0a1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x61f815d58bbef32e1652c50edbbb5cc78f6d94a4':
      code: '0xef0100216a86523b6620085ee00c84aaeb42b9dbb815f9'
  is: 0x
  says: an account given this delegation accepts a request signed by its own key
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x61f815d58bbef32e1652c50edbbb5cc78f6d94a4'
  data: '0xf58b8f7800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000569e75fc77c1a856f6daaf9e69d8a9566ca34aa47f9133711ce065a571af0cfd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000410d4e5a1a4668c312cfc7b48b92e3f11ddfcaf9fa71e49a44da714b36887d804460cdfb64df717cdc585ace357621816c830df7dfc5765394ad84b369fadfa92e1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x61f815d58bbef32e1652c50edbbb5cc78f6d94a4':
      code: '0xef0100216a86523b6620085ee00c84aaeb42b9dbb815f9'
  reverts_with: InvalidSigner
  says: the same request signed by a different key reverts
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
- who: rb-0x216a8652, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: title ''against the account itself'' rested on the key differential alone; check other-account adds
    the account differential'
- who: reader-107, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts the own key''s signed
    request and refuses a different signature (bytecode-level differential, found with a local fork trace); the
    refuter agreed; its one note, that the title needs an account differential, is answered by the card''s own other-account
    check.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks own and other differ only in the 65-byte signature on a delegation-only account; own returns, other reverts InvalidSigner, so the card's two-run claim holds."
  claims: "e7da6fa0246abe46b2afb543d8af629b7964a0e5b01e5444ab24237fdf314a5e"
related: []
---

## What happens

On an account given this delegation, a signed request with an empty call list passes when the account's own key signed it. The same request signed by a different key reverts.

## Evidence

- [Code page](https://etherscan.io/address/0x216a86523b6620085ee00c84aaeb42b9dbb815f9#code) of the delegate; two eth_call runs differ only in the signing key.

## Reviewer notes

### Mechanism

Checks own and other call the same entry on a throwaway account given only this delegation, with an empty call list: the signature of that account's own key returns, a different key's signature reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not read: the setter or owner paths, and any ERC-1271 branch; the card claims only the two runs.

### Questions

- Who holds the delegating accounts and what they hold is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
