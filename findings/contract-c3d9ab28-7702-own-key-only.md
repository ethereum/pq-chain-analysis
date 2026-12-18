---
id: contract-c3d9ab28-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: confirmed
severity: INFORMATIONAL
justification: 'Notice: signed requests are accepted only for a signature recovered to the account itself.'
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3d9ab28cd54aa9a8efbe682c0fe7d809dd596a2'
  code: bytecode
  code_url: https://etherscan.io/address/0xc3d9ab28cd54aa9a8efbe682c0fe7d809dd596a2#code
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
  code: '0xc3d9ab28cd54aa9a8efbe682c0fe7d809dd596a2'
  is: contract
  bytes: 2411
  says: the address holds 2,411 bytes of real code
  for:
  - evidence-1
- id: own
  call: '0x24f5b9d741ece2a5f4ad0970e6c15c6a463b666c'
  data: '0x685f00c8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416a6eab7a548ab0eed7d55c343c25b8eb0d8845a0350deb3345b8ae18cfed12e926fc0909c5b22ddcc35e643556ae2cbd3337623588a604ce3f0c0ebe8bd0f6481c00000000000000000000000000000000000000000000000000000000000000'
  is: ''
  override:
    '0x24f5b9d741ece2a5f4ad0970e6c15c6a463b666c':
      code: '0xef0100c3d9ab28cd54aa9a8efbe682c0fe7d809dd596a2'
  says: with the delegation to this code, the request signed by the account's own key does not revert
  for:
  - justification
  - what
- id: other
  call: '0x24f5b9d741ece2a5f4ad0970e6c15c6a463b666c'
  data: '0x685f00c8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f741e6b5d4fda62e1638dd6af05a764ab395e8ee6e926a54aff7782d0e06f29213ad08ca29d0467851e8097482130b6d6f8f64f0031eae3c8695b9a040651b2f1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: bad sig
  override:
    '0x24f5b9d741ece2a5f4ad0970e6c15c6a463b666c':
      code: '0xef0100c3d9ab28cd54aa9a8efbe682c0fe7d809dd596a2'
  says: with the same delegation, the same request signed by another key reverts with bad sig
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Check own returns 0x (no revert) and check other reverts with 'bad sig' for the same request with only the signature changed, under the 0xef0100 delegation to this code; code check reads 2,411 bytes."
  claims: "96e95a706bca953590d9fe844f02d6f925f9d269ce6f5d9c3d8b863d5901bfaf"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: Code page is the unverified code that both calls ran. All 3 checks re-ran ok on the node at block 26,438,999."
  claims: "b154fa2bef17d278dfe6868412382d19ae6c336de68a7bc342bb78a7a91028c5"
related: []
---

## What happens

An account given this code as its delegation accepts a signed request signed with its own key. The same request signed with another key is refused with the reason bad sig.

## Evidence

- [Code page](https://etherscan.io/address/0xc3d9ab28cd54aa9a8efbe682c0fe7d809dd596a2#code) is the unverified code that both calls ran.

## Reviewer notes

### Mechanism

Check own: an account holding the delegation to this address, called with a request with no calls and the nonce 0 signed by that account's own key, does not revert. Check other: the same request signed by a different key reverts with bad sig.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not tied: how a real account uses this code is not read; only the two calls above.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
