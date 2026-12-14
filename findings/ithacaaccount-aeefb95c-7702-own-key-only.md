---
id: ithacaaccount-aeefb95c-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: confirmed
severity: INFORMATIONAL
justification: 'A migration notice: a 65-byte signature from the account''s own key is accepted, another key''s
  is refused.'
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaeefb95c15330aefa29ef71a432e9f9cf9b3bd0c'
  name: IthacaAccount
  code: verified
  code_url: https://etherscan.io/address/0x63b976ed1428d2f26bc64cdf12643a86ca0f8c00#code
  proxy_of: '0x63b976ed1428d2f26bc64cdf12643a86ca0f8c00'
  copies: 2
  family: a5bd9ea8cb8fe58a2fdfec35e7617521
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before moving the account to real code, arrange another way to authorise requests than its own-key signatures.
evidence_level: source
checks:
- id: own
  call: '0xd2431ca38735c2fd438e2caa23f094191d89675b'
  fn: unwrapAndValidateSignature(bytes32,bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe4156345e894b3a2497fcc9cd7f3df81fb3df05e6988295acdff25f99ee760486f25b7c0ad6006a13bcfa2bb24c6fcaec2f1847e4527a0349de92e4aeca8d9b41b'
  is: 'true'
  override:
    '0xd2431ca38735c2fd438e2caa23f094191d89675b':
      code: '0xef0100aeefb95c15330aefa29ef71a432e9f9cf9b3bd0c'
  says: a throwaway account given the delegation accepts its own key's signature
  for:
  - action
  - justification
  - what
- id: other
  call: '0xd2431ca38735c2fd438e2caa23f094191d89675b'
  fn: unwrapAndValidateSignature(bytes32,bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xd6aed48f318b60a2324162c61e7952de2b169deb1f75e8aaf4654eeeb500e2cd7e0eccc4513ca73402a70c8fb107c35b410576c544c41412a52bae243140fbdc1b'
  is: 'false'
  override:
    '0xd2431ca38735c2fd438e2caa23f094191d89675b':
      code: '0xef0100aeefb95c15330aefa29ef71a432e9f9cf9b3bd0c'
  says: the same call with another key's signature is refused
  for:
  - action
  - justification
  - what
- id: src
  source: '0x63b976ed1428d2f26bc64cdf12643a86ca0f8c00'
  file: src/IthacaAccount.sol
  line: 515
  has: return (ECDSA.recoverCalldata(digest, signature) == address(this), 0);
  says: a 64 or 65 byte signature is valid when it recovers to address(this)
  for:
  - action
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
- who: r-0xaeefb95c, the row's refuter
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
    only from the account''s own key (bytecode-level differential); refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own and other calls on a delegated throwaway account return true/false for 65-byte sigs; src line 515 compares recovery with address(this)"
  claims: "06c26d7cd92dc558efdec8629c5bfac452168db7dacc2e9073b74d0d494ec124"
related: []
---

## What happens

An account given this delegation accepts a 65-byte signature from its own key and refuses another key's signature over the same digest.

## Evidence

- [Source](https://etherscan.io/address/0x63b976ed1428d2f26bc64cdf12643a86ca0f8c00#code) compares the recovered address with address(this).

## Reviewer notes

### Mechanism

own: signature by the account's own key returns true. other: another key's signature over the same digest returns false. src: the line that compares the recovery with address(this).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
