---
id: contract-f835aedd-7702-own-key-only
format: 2
title: Delegated account accepts an empty call signed by its key, reverts for another
status: candidate
severity: INFORMATIONAL
justification: 'Migration notice: an empty-calls request signed by the account''s own key passes; one signed by
  one other key reverts.'
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf835aedd42b313c41e941be3e657c156f9715997'
  code: bytecode
  code_url: https://etherscan.io/address/0xf835aedd42b313c41e941be3e657c156f9715997#code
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
  call: '0xff4795ad5cd834c8aa9d41f485980156d82c2752'
  data: '0x26a306fb0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d04983cd5e3fc31e5e904a837d9dd92cc61ab871cf6a3387dab05c2d742cadeb06e8333a03aa084c3e79bdf12a0a30053993af1d3f798c5054eef2b3c12fccff1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xff4795ad5cd834c8aa9d41f485980156d82c2752':
      code: '0xef0100f835aedd42b313c41e941be3e657c156f9715997'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a delegated throwaway account runs the signed call when its own key signed
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0xff4795ad5cd834c8aa9d41f485980156d82c2752'
  data: '0x26a306fb0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f808948bea52e6682535e898d83f4c99e94aa51225bd76d5d64a030634dafbd62364f8102a5555c0ee4e0bea4ba07af850e4ae76e6d6720f27129215ef101f971c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xff4795ad5cd834c8aa9d41f485980156d82c2752':
      code: '0xef0100f835aedd42b313c41e941be3e657c156f9715997'
  reverts_with: 'SponsoredExecutor: bad sig'
  says: the identical call signed by one other key reverts with the contract's message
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
- who: r-0xf835aedd, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: Migration notice: an empty-calls request signed by the account''s own key
    passes; one signed by one other key reverts. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks own/other run the same empty-calls call (length word 0) under the same delegation override; only the signature differs: own returns, other reverts with 'SponsoredExecutor: bad sig'."
  claims: "9a4ffeadf0421536be386465e0b12a1b37873efe5991742ee1e688069df72183"
related: []
---

## What happens

An account given the delegation to this code accepts a call with an empty calls array signed by its own key, and reverts for a call signed by one other key (SponsoredExecutor: bad sig).

## Evidence

- [Code page](https://etherscan.io/address/0xf835aedd42b313c41e941be3e657c156f9715997#code): the same empty-calls call signed by the account's own key, and by one other key.

## Reviewer notes

### Mechanism

own: a call with an empty calls array signed by the account's own key passes; other: the identical call signed by one other key reverts with SponsoredExecutor: bad sig.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
