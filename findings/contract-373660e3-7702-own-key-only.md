---
id: contract-373660e3-7702-own-key-only
format: 2
title: Account logic accepts a signed request only when the account itself signed
status: confirmed
severity: INFORMATIONAL
justification: A call signed by the account's own key passes; one signed by another key reverts.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x373660e3a21889950646f86fa1b9ad2cc36545ff'
  code: bytecode
  code_url: https://etherscan.io/address/0x373660e3a21889950646f86fa1b9ad2cc36545ff#code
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
  code: '0x373660e3a21889950646f86fa1b9ad2cc36545ff'
  is: contract
  bytes: 5586
  says: the address holds 5,586 bytes of contract code
  for:
  - what
- id: own
  call: '0xe986d5ba8fae717709c50c72e1d43ffe8e1c3493'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e5981008966c55de40a6816fe5f41e703ad18c07e83373a539c06d803f823e1972f9a82d4753bda62b7e668ad15e74022a71c1a9a4144810cd5abb90965216161c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xe986d5ba8fae717709c50c72e1d43ffe8e1c3493':
      code: '0xef0100373660e3a21889950646f86fa1b9ad2cc36545ff'
  is: 0x
  says: an account given this code as an EIP-7702 delegate accepts a signed call carrying its own key's signature
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0xe986d5ba8fae717709c50c72e1d43ffe8e1c3493'
  data: '0x6171d1c9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004145a96dde586b90cfdf56b39d4c1702d6443f630af026ada2b3112ba7a5cc84082c48d30d07687f022590ea6d73e6e26cfda7f3e5771b4a55060b5afe5b165a801c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xe986d5ba8fae717709c50c72e1d43ffe8e1c3493':
      code: '0xef0100373660e3a21889950646f86fa1b9ad2cc36545ff'
  reverts_with: Invalid sig
  says: the same call signed by another key reverts with Invalid sig
  for:
  - evidence-1
  - justification
  - what
- id: moved
  call: '0x4bc8be02478f2786ced0fb3e1ae210da0aeffb30'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e5981008966c55de40a6816fe5f41e703ad18c07e83373a539c06d803f823e1972f9a82d4753bda62b7e668ad15e74022a71c1a9a4144810cd5abb90965216161c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x4bc8be02478f2786ced0fb3e1ae210da0aeffb30':
      code: '0xef0100373660e3a21889950646f86fa1b9ad2cc36545ff'
  reverts_with: Invalid sig
  says: the signature of the first account's key, sent to a second delegated account, reverts with Invalid sig
  for:
  - evidence-1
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
- who: r-0x373660e3, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: Differential calls on an account given the delegate: own key's signature returns 0x, another key's and the own signature sent to another account revert with Invalid sig; claims stay within that."
  claims: "b16930c72a7f486f96155de234ac4238e3cf771cddd33fb920c070d3c5930933"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: Code at the address run by a delegated account takes its own key's signature and reverts for another key's. All 4 checks re-ran ok on the node at block 26,438,999."
  claims: "682da5e999db7ac2d0add8d20a555fd5128d1191c0656e724624a4a024784d57"
related: []
---

## What happens

Given to an account as its EIP-7702 delegate, this code runs a signed call when the signature is the account's own. A signature from another key reverts with Invalid sig, and so does the account's own signature sent to a different delegated account.

## Evidence

- [Code at the address](https://etherscan.io/address/0x373660e3a21889950646f86fa1b9ad2cc36545ff#code) run by a delegated account takes its own key's signature and reverts for another key's.

## Reviewer notes

### Mechanism

own: a signed call to an account that was given this delegate returns with no data. other: the same call signed by another key reverts with Invalid sig. moved: the own key's signature sent to another delegated account reverts with Invalid sig.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Real use: nothing here reads whether any account runs this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
