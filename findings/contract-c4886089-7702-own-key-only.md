---
id: contract-c4886089-7702-own-key-only
format: 2
title: Delegate logic accepts a call signed by its own key, reverts for one other
status: candidate
severity: INFORMATIONAL
justification: An account given the delegation accepts its own key's signed call and reverts for one other key.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4886089b2c34a2bc5b640762c4b381fbd437725'
  code: bytecode
  code_url: https://etherscan.io/address/0xc4886089b2c34a2bc5b640762c4b381fbd437725#code
  copies: 2
  family: 0e04a38e10439af48dd05f04c42144cc
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: code
  code: '0xc4886089b2c34a2bc5b640762c4b381fbd437725'
  is: contract
  bytes: 5923
  says: the delegate address holds 5,923 bytes of contract code
  for:
  - evidence-1
- id: own
  call: '0xa8de30e182981d7e4d6a615bcd21fee1e817d13d'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414c925aec0fd4b1871a6e644b515b4e12f0c409c3a59b273974a19eef9f26b74249028cc74461707f9dd7b02fb95f757172c65f5b41ff58729d43383508bd2b251b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000abc'
  override:
    '0xa8de30e182981d7e4d6a615bcd21fee1e817d13d':
      code: '0xef0100c4886089b2c34a2bc5b640762c4b381fbd437725'
  is: 0x
  says: an account given the delegation accepts the call signed by its own key
  for:
  - justification
  - what
- id: other
  call: '0xa8de30e182981d7e4d6a615bcd21fee1e817d13d'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419534cecaf2157e940a0771a24f9a7bb30145855a15d148b7cecfe0295ee675dc0087183a20070dd19f5426c4b51b941050dda58d03978826ba5f485c7b2fb7df1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000abc'
  override:
    '0xa8de30e182981d7e4d6a615bcd21fee1e817d13d':
      code: '0xef0100c4886089b2c34a2bc5b640762c4b381fbd437725'
  reverts_with: '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000ce697a0e69588e7adbee5908d0000000000000000000000000000000000000000'
  says: the same call signed by one other key reverts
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
- who: r-0xc4886089, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: An account given the delegation accepts its own key''s signed call and reverts
    for one other key. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own returns ok and other reverts ('invalid signature') with the account code overridden to the delegation; code check reads 5,923 bytes; action empty."
  claims: "ca9802960fe3b46498ad18b72e92e475e6b2a7ea49d1e412d0a166e6c79d21f4"
related: []
---

## What happens

Given the delegation, a throwaway account accepts a call signed by its own key at the pinned block. The same call signed by one other key reverts.

## Evidence

- [The delegate's code](https://etherscan.io/address/0xc4886089b2c34a2bc5b640762c4b381fbd437725#code) is 5,923 bytes of unverified runtime code.

## Reviewer notes

### Mechanism

own: with the account's code overridden to the delegation, the call signed by the account's own key returns. other: the same call, same calldata except the signature, signed by one other key reverts. code: the delegate has contract code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: other: one other key was tried; no claim is made about any other key or any other function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
