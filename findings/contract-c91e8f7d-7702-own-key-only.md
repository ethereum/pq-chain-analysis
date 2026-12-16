---
id: contract-c91e8f7d-7702-own-key-only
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
  address: '0xc91e8f7df89ca312c13d8fc81153a813037ebef5'
  code: bytecode
  code_url: https://etherscan.io/address/0xc91e8f7df89ca312c13d8fc81153a813037ebef5#code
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
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b7658ff35581f54d4ec798a640c31f3d8e1260351cd07c934abf3d03bd7d53af024a3b401824cf395a8fb67047412130b22f7fa997fdf59bf0042f04c77dccad1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x61f815d58bbef32e1652c50edbbb5cc78f6d94a4':
      code: '0xef0100c91e8f7df89ca312c13d8fc81153a813037ebef5'
  is: 0x
  says: an account given this delegation accepts a request signed by its own key
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x61f815d58bbef32e1652c50edbbb5cc78f6d94a4'
  data: '0x6171d1c900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412ba670e61deb75fff372be36580c2ac63b976d902ad9a92f75a5abf7c75f07a20a30a2684465f7eb58c8c53eab801ace3fe71771e2f6bc36933bbfa1a87341831c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x61f815d58bbef32e1652c50edbbb5cc78f6d94a4':
      code: '0xef0100c91e8f7df89ca312c13d8fc81153a813037ebef5'
  reverts_with: Invalid signature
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
- who: reader-107, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential) (candidate, bytecode evidence: unverified code);
    refuter was unsure, objections: action is empty: the card gives the key holder no step; nothing shows any account
    delegates to this code (unused-implementation could not be checked) (wording, fixed or accepted by the reader).'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks own and other differ only in the signature bytes on a delegated throwaway account: own key returns 0x, other key reverts with Invalid signature, matching the 'what' text."
  claims: "7e76c36992b21585d0f45cb59c42a5c183b3fa26caa57fb81cee313028a824fb"
related: []
---

## What happens

On an account given this delegation, a signed request with an empty call list passes when the account's own key signed it. The same request signed by a different key reverts.

## Evidence

- [Code page](https://etherscan.io/address/0xc91e8f7df89ca312c13d8fc81153a813037ebef5#code) of the delegate; two eth_call runs differ only in the signing key.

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
