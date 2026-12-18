---
id: contract-317f3ede-7702-own-key-only
format: 2
title: Account logic that accepts only the account's own signature
status: confirmed
severity: INFORMATIONAL
justification: It accepts a signature only from the account running it, so it is a notice for key holders.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x317f3ede4ea1f6b5ca2afab74e5d667ed4f598f8'
  code: bytecode
  code_url: https://etherscan.io/address/0x317f3ede4ea1f6b5ca2afab74e5d667ed4f598f8#code
  copies: 2
  family: 753085813f8a638f85a1dd76fd90e404
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the account on its EIP-7702 delegation instead of moving it to real code.
evidence_level: bytecode
checks:
- id: own
  call: '0x62d283fe6939c01fc88f02c6d2c9a547cc3e2656'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000411c405b55f53e625eede9d28adda854868687291e4f7b0995f8d0c5f4900c13065d96a116e2a88a1ac265c50d02f6325ec74c8aca96aeaa62581f6cc4c7c008631c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x62d283fe6939c01fc88f02c6d2c9a547cc3e2656':
      code: '0xef0100317f3ede4ea1f6b5ca2afab74e5d667ed4f598f8'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: an account given the delegation answers the ERC-1271 magic value for a hash signed by its own key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0x62d283fe6939c01fc88f02c6d2c9a547cc3e2656'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000411a5b044c63484919276b83773673d279ac11c99b2dce24d1629a25db14af2965729ae9aa67615aa4562cfc8d1274d0ff4600e937b1c0b38c9337bb216fea24201c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x62d283fe6939c01fc88f02c6d2c9a547cc3e2656':
      code: '0xef0100317f3ede4ea1f6b5ca2afab74e5d667ed4f598f8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same call with a hash signed by a different key returns zero
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0x317f3ede4ea1f6b5ca2afab74e5d667ed4f598f8'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000411c405b55f53e625eede9d28adda854868687291e4f7b0995f8d0c5f4900c13065d96a116e2a88a1ac265c50d02f6325ec74c8aca96aeaa62581f6cc4c7c008631c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the delegate address itself, called with the first key's signature, returns zero
  for:
  - justification
  - what
- id: sel
  selector: '0x317f3ede4ea1f6b5ca2afab74e5d667ed4f598f8'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the isValidSignature(bytes32,bytes) selector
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
- who: r-0x317f3ede, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: own/other/direct calls show magic value only for the delegated account's own key, zero for another key and for a direct call; sel shows the selector."
  claims: "a79d8128c8bac22b8a9e1227c5a3ce885d1d0e9cf24f823dff5cc33e5c48fa5c"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: Code gives the magic value for the account's own signature and zero for another key's. All 4 checks re-ran ok on the node at block 26,438,999."
  claims: "e437f8a29cc1970916a87396b8a95e176158849cf8efe07692c341b3bb6829b1"
related: []
---

## What happens

The code answers the signature check with the magic value only when the signature comes from the account running it.

## Evidence

- [Code](https://etherscan.io/address/0x317f3ede4ea1f6b5ca2afab74e5d667ed4f598f8#code) gives the magic value for the account's own signature and zero for another key's.

## Reviewer notes

### Mechanism

own: with the delegation, the account's own signature gives the magic value. other: a different key's signature gives zero. direct: the delegate address called directly gives zero.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a signature from another key is not accepted (other).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
