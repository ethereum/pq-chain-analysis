---
id: contract-b2324eb3-7702-own-key-only
format: 2
title: Delegated account accepts calls signed by its own key
status: confirmed
severity: INFORMATIONAL
justification: An account given the delegation accepts a call signed by its own key and reverts for one other key.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2324eb384a85fbe3580365fbd272fa14b03a749'
  code: bytecode
  code_url: https://etherscan.io/address/0xb2324eb384a85fbe3580365fbd272fa14b03a749#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders of accounts given this code that it accepts a signed call from the account's own key and reverts
  for one other key.
evidence_level: bytecode
checks:
- id: ok1
  call: '0xfc3419ee15a79fd687e59a869e480686fbd7dac9'
  fn: executeBatch((address,uint256,bytes)[],uint256,uint256,bytes)()
  args:
  - []
  - '0'
  - '99999999999'
  - '0x3bac1e916ed9a836c2fa379e46f8315595b107c83bfb6ba021450575f9126c8713bdcb78b70ce82c821e2c5162870ab83b0a17ae5a5458315d596592ec8ad2981c'
  override:
    '0xfc3419ee15a79fd687e59a869e480686fbd7dac9':
      code: '0xef0100b2324eb384a85fbe3580365fbd272fa14b03a749'
  says: a throwaway account given the delegation accepts the signed request from its own key
  is: ''
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad1
  call: '0xfc3419ee15a79fd687e59a869e480686fbd7dac9'
  fn: executeBatch((address,uint256,bytes)[],uint256,uint256,bytes)
  args:
  - []
  - '0'
  - '99999999999'
  - '0x3972b1c4ab790f472f2a684b1b87315f3f02467dd5f1d0d0c3719b644c9a38e5228d4a7c95ad888d3fd49c2dfd4bf6263e49da54eb3b7f881d845ef4b6840a6e1c'
  override:
    '0xfc3419ee15a79fd687e59a869e480686fbd7dac9':
      code: '0xef0100b2324eb384a85fbe3580365fbd272fa14b03a749'
  says: the same request signed by another key reverts on that account
  reverts_with: '0xa0aa7d9a'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel
  selector: '0xb2324eb384a85fbe3580365fbd272fa14b03a749'
  fn: executeBatch((address,uint256,bytes)[],uint256,uint256,bytes)
  says: the code carries the selector of the signed batch entry
  for:
  - what
- id: no1271
  selector: '0xb2324eb384a85fbe3580365fbd272fa14b03a749'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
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
- who: r-0xb2324eb3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: An account given the delegation accepts a call signed by its own key and
    reverts for one other key. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ok1 passes and bad1 reverts (0xa0aa7d9a) on a delegated account differing only in signature; sel and no1271 back the selector claims; action restates those."
  claims: "ae250e5aa304af9c164f0dfb351b0d42299700fc6b78aae9b6c4895ddaa713c3"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: Code page: on a delegated test account, its own key's signature passes and another key's reverts. All 4 checks re-ran ok on the node at block 26,438,999."
  claims: "ad1ce0a6d384628e578634cd1e84ee84d04ff908e3b298829777fd1c62436792"
related: []
---

## What happens

An account given the delegation to this code accepts a call signed by its own key. It reverts for one other key's signature, and the code has no ERC-1271 selector.

## Evidence

- [Code page](https://etherscan.io/address/0xb2324eb384a85fbe3580365fbd272fa14b03a749#code): on a delegated test account, its own key's signature passes and another key's reverts.

## Reviewer notes

### Mechanism

ok1 and bad1 differ only in the signing key of the same request on a throwaway account given the delegation: its own key succeeds, the other key reverts. sel shows the entry's selector; no1271 shows the ERC-1271 selector is absent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: no1271 shows the selector 0x1626ba7e is absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
