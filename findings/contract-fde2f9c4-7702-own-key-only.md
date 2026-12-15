---
id: contract-fde2f9c4-7702-own-key-only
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
  address: '0xfde2f9c4744434bd024024b66c1919170d04aa44'
  code: bytecode
  code_url: https://etherscan.io/address/0xfde2f9c4744434bd024024b66c1919170d04aa44#code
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
  data: '0x6171d1c900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413e1664c5e4db82a2fcc0058f0f510221971121935f59a1f18ef645b2240b606251b0f261f2890db3c7b8fb2bbac751b3ea6d9c6751fae5c1ed0bb6436017850d1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef0100fde2f9c4744434bd024024b66c1919170d04aa44'
  is: 0x
  says: an account given this delegation accepts a request signed by its own key
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041af9278aa01652e5faeb9903d38fc87b2140acc9563b24257afc11ebfb2f8c5701257da34b819886e788aa38c3b76fbc04171db024ef92b726716dc2ad7e5bc831b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef0100fde2f9c4744434bd024024b66c1919170d04aa44'
  reverts_with: '0x8baa579f'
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
- who: r-0xfde2f9c4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor: own sig has v=28 and other v=27, so claims hold for that pair only; not a fault'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks own and other differ only in the signature; own returns 0x, other reverts 0x8baa579f at block 26438999 on an account given only this delegation; all sentences match."
  claims: "c5f24a54be754871d1baa78b5fe08e097c7b843430f0518dbbe535200d29ae70"
related: []
---

## What happens

On an account given this delegation, a signed request with an empty call list passes when the account's own key signed it. The same request signed by a different key reverts.

## Evidence

- [Code page](https://etherscan.io/address/0xfde2f9c4744434bd024024b66c1919170d04aa44#code) of the delegate; two eth_call runs differ only in the signing key.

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
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
