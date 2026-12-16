---
id: contract-8c0b6042-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: candidate
severity: INFORMATIONAL
justification: An account given this logic accepted a signed request from its own key and refused one with a different
  signature.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c0b6042849d608728cd4120015c090b26809cc7'
  code: bytecode
  code_url: https://etherscan.io/address/0x8c0b6042849d608728cd4120015c090b26809cc7#code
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
  call: '0xae20aeb57dcf8278573b46a02322b53b59789e69'
  data: '0xe9ae5c530100000000007821000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000ae20aeb57dcf8278573b46a02322b53b59789e6900000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000411e25d8d5a96db695a1630c38de4a7de031982440f69d021a0e02dfbd973b61d831a479ab394d5825513b8cd7a26ec5c5b75e66c5e3f2fe6d3136c4255732e3321b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0xae20aeb57dcf8278573b46a02322b53b59789e69':
      code: '0xef01008c0b6042849d608728cd4120015c090b26809cc7'
  says: a throwaway account given only the delegation accepts a signed request signed by its own key
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0xae20aeb57dcf8278573b46a02322b53b59789e69'
  data: '0xe9ae5c530100000000007821000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000ae20aeb57dcf8278573b46a02322b53b59789e6900000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000415c2bf833d6995874d982859bad832b158ce9637a64e9c0f8d86690971bc717fd24873256f3bc54bdd8043437dadb0b6e36e4b84da933a56111ae2734cfb2002b1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  override:
    '0xae20aeb57dcf8278573b46a02322b53b59789e69':
      code: '0xef01008c0b6042849d608728cd4120015c090b26809cc7'
  says: the same request with a different signature is refused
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
- who: rb-0x8c0b6042, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential) (candidate, bytecode evidence: unverified code);
    refuter was agree, with no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks own/other differ only in signature bytes (offsets 778-905 of the data); own returns 0x, other reverts 0x8baa579f, on an account overridden to the bare delegation"
  claims: "587c047891433fd6aae852ea303a92cab46a65501dc2afd46b9bf43a1a5081bf"
related: []
---

## What happens

An account given only an EIP-7702 delegation to this address accepts a signed request when the signature is by the account's own key. The same request with a different signature is refused.

## Evidence

- [The code](https://etherscan.io/address/0x8c0b6042849d608728cd4120015c090b26809cc7#code) is unverified bytecode; two calls on an account given the delegation differ only in the signature.

## Reviewer notes

### Mechanism

own and other call execute on a throwaway account whose code is overridden to the delegation to this address; the calls differ only in the signature bytes.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
