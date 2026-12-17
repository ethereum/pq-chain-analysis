---
id: contract-d882a79d-7702-own-key-only
format: 2
title: Signed request must recover to the account that runs the code
status: candidate
severity: INFORMATIONAL
justification: The signature is tied to the account running the code, as the differential calls show.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd882a79d410eb54571f98a040b7d4363f7984ca9'
  code: bytecode
  code_url: https://etherscan.io/address/0xd882a79d410eb54571f98a040b7d4363f7984ca9#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: code
  code: '0xd882a79d410eb54571f98a040b7d4363f7984ca9'
  is: contract
  bytes: 8834
  says: the address holds a contract of 8,834 bytes
  for:
  - notes
- id: valid
  call: '0x0db5a606dede85a75346edfce646075fd56bd6bc'
  data: '0x92e7694f000000000000000000000000A0b86991c6218b36c1d19D4a2e9Eb0cE3606eB480000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000412066c8b616bc4eda3c5947424b3b2218cc085865cb5fc114138349c8c7b40611080eb0d9daeecedd22a6169ea95ffcdb1698d67643476bc8b99f97d6e4e071041c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x0db5a606dede85a75346edfce646075fd56bd6bc':
      code: '0xef0100d882a79d410eb54571f98a040b7d4363f7984ca9'
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x75d2919687b7e4249459c99a865d3e8929538348a489386b2c9800126494bafe': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: with a delegation to this address given to a throwaway account, the request signed by that account's key
    returns
  is: 0x
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x0db5a606dede85a75346edfce646075fd56bd6bc'
  data: '0x92e7694f000000000000000000000000A0b86991c6218b36c1d19D4a2e9Eb0cE3606eB480000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041db4c238608e55e43574e49894571bf996732e9441607bd612e4351f8cefe1bd93d086d4933198dc843d0ce7ac1d065a27ee1f198973069391bda6f33a15b8b321b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x0db5a606dede85a75346edfce646075fd56bd6bc':
      code: '0xef0100d882a79d410eb54571f98a040b7d4363f7984ca9'
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x75d2919687b7e4249459c99a865d3e8929538348a489386b2c9800126494bafe': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: the same request signed by a different key reverts with 0x8baa579f
  reverts_with: '0x8baa579f'
  for:
  - evidence-1
  - justification
  - what
- id: changed
  call: '0x0db5a606dede85a75346edfce646075fd56bd6bc'
  data: '0x92e7694f000000000000000000000000A0b86991c6218b36c1d19D4a2e9Eb0cE3606eB480000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000412066c8b616bc4eda3c5947424b3b2218cc085865cb5fc114138349c8c7b40611080eb0d9daeecedd22a6169ea95ffcdb1698d67643476bc8b99f97d6e4e071041c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x0db5a606dede85a75346edfce646075fd56bd6bc':
      code: '0xef0100d882a79d410eb54571f98a040b7d4363f7984ca9'
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x75d2919687b7e4249459c99a865d3e8929538348a489386b2c9800126494bafe': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: the valid signature with one argument changed reverts with 0x8baa579f
  reverts_with: '0x8baa579f'
  for:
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
- who: r-0xd882a79d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: The signature is tied to the account running the code, as the differential
    calls show. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: valid (own key returns) vs other (different key reverts 0x8baa579f) vs changed (one argument, reverts) differentials on a delegated account back every sentence."
  claims: "2cc9ae4109894f0b471e529e40116b803965ef24afba84010d0fd2ae7b6ff3b7"
related: []
---

## What happens

For an account given a delegation to this address, the signed request returns when the account's own key signs it. It reverts when another key signs it, or when one argument differs from the signed one.

## Evidence

- [Bytecode page](https://etherscan.io/address/0xd882a79d410eb54571f98a040b7d4363f7984ca9#code): the request signed by the account's key returns; another key's signature reverts.

## Reviewer notes

### Mechanism

valid: the request signed by the throwaway account's key returns. other: the same request signed by a different key reverts. changed: the valid signature with one argument changed reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.

### Questions

- Which accounts use this address as a delegate, and whether guards beyond the arguments these calls exercised exist, is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
