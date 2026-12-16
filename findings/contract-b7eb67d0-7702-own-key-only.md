---
id: contract-b7eb67d0-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: candidate
severity: INFORMATIONAL
justification: An account given this logic runs a request signed by its own key and refuses one signed by another
  key.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7eb67d0ee60075053cb26fb25973b27df0b57f0'
  code: bytecode
  code_url: https://etherscan.io/address/0xb7eb67d0ee60075053cb26fb25973b27df0b57f0#code
  copies: 2
  family: 3365463390746619d60479157aa1c4a2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: delcode
  code: '0xb7eb67d0ee60075053cb26fb25973b27df0b57f0'
  is: contract
  bytes: 2922
  says: the delegate's code is 2,922 bytes
  for:
  - notes
- id: sel
  selector: '0xb7eb67d0ee60075053cb26fb25973b27df0b57f0'
  fn: executeBatchWithSig((address,uint256,bytes)[],uint256,bytes)
  says: the code carries the selector of a batch call with a signature
  for:
  - notes
- id: accempty
  code: '0xb299c2108c465654ff68b0c8328c5eaaa58c7df3'
  is: empty
  says: the throwaway address holds no code on chain; the calls below give it the delegation
  for:
  - what
- id: ownok
  call: '0xb299c2108c465654ff68b0c8328c5eaaa58c7df3'
  data: '0xd570ea2f0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000174876e7f600000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000002123400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418030c2b92b8e2aee8e38d6a886f621c18ad475f4a76b3fb71722d29bdc16537f2b2df8046963f3623df0cff7f7df3f191babf27935c6c3d3ada4b0cc1d5854941b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xb299c2108c465654ff68b0c8328c5eaaa58c7df3':
      code: '0xef0100b7eb67d0ee60075053cb26fb25973b27df0b57f0'
  is: '0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: given only the delegation, the batch signed by the address's own key runs
  for:
  - evidence-1
  - justification
  - what
- id: othno
  call: '0xb299c2108c465654ff68b0c8328c5eaaa58c7df3'
  data: '0xd570ea2f0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000174876e7f600000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000212340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b1b589c0f346042b6c7ef3fa50958be10c5677c5c8fbf2069e3c1156a03164b171014e58c98b5103d1a8352dbcd6badf197e8f4ca86af17a1247f74dc162fa421b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xb299c2108c465654ff68b0c8328c5eaaa58c7df3':
      code: '0xef0100b7eb67d0ee60075053cb26fb25973b27df0b57f0'
  reverts_with: '0x8baa579f'
  says: given only the delegation, the same batch signed by another key is refused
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
- who: r-0xb7eb67d0, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: ownok runs the batch signed by the delegated address's own key and othno reverts (0x8baa579f) with only the signature changed; delcode and sel back the notes."
  claims: "d46cee31845bb54f034f0227958020330dae119e4a549a4e012277699e153f35"
related: []
---

## What happens

An account given this logic runs a signed batch of calls when the signature is its own key's. The same batch signed by another key is refused.

## Evidence

- [The code](https://etherscan.io/address/0xb7eb67d0ee60075053cb26fb25973b27df0b57f0#code) is unverified; a fresh address given it as a delegation runs a batch signed by its own key and refuses the same batch signed by another key.

## Reviewer notes

### Mechanism

delcode and sel show the delegate's code and the batch-with-signature selector. On a fresh address (accempty) given this delegation, ownok shows a batch signed by that address's own key accepted; othno shows the identical batch signed by another key refused, only the signing key changed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A wider claim than the two differential calls: nothing else was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
