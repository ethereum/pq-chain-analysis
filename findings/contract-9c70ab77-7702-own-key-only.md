---
id: contract-9c70ab77-7702-own-key-only
format: 2
title: Delegated account logic accepts a signed call from its own key
status: candidate
severity: INFORMATIONAL
justification: A delegated account accepts a signed call from its own key and reverts for one other key; real code
  would end that.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c70ab774f28fb7e496964610a9e6eb20019577e'
  code: bytecode
  code_url: https://etherscan.io/address/0x9c70ab774f28fb7e496964610a9e6eb20019577e#code
  copies: 2
  family: 9ea3225659dbb9fb1ab9b7adf04cc8ec
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another signing key, before giving the account real
  code.
evidence_level: bytecode
checks:
- id: own
  call: '0xd0d03a8c2cb8e7ac2925a30205128d7a60c4346e'
  data: '0x6171d1c900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413b6e4a32e7aea4d9f6b0397db0e5c35d31688876b22912b0cd8837ec37a0b7260cc9d4b2dd4e52db2c41d6f18c2f34c18bcd6a412546f09b68fe823b2f8af93e1c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0xd0d03a8c2cb8e7ac2925a30205128d7a60c4346e':
      code: '0xef01009c70ab774f28fb7e496964610a9e6eb20019577e'
  from: '0x2222222222222222222222222222222222222222'
  says: an account given the delegation accepts a call signed by its own key
  for:
  - action
  - justification
  - what
- id: other
  call: '0xd0d03a8c2cb8e7ac2925a30205128d7a60c4346e'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c33a313b1fb97179cf5db23c2b2a8a544f45d5f89cdbe4a0789559a47c990d1f635c940f9670203397db68e23f4c04a4fe2be2412cf9e1fda7f5b616c48dfb781b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  override:
    '0xd0d03a8c2cb8e7ac2925a30205128d7a60c4346e':
      code: '0xef01009c70ab774f28fb7e496964610a9e6eb20019577e'
  from: '0x2222222222222222222222222222222222222222'
  says: the same account reverts on the same call signed by one other key
  for:
  - action
  - justification
  - what
- id: sel
  selector: '0x9c70ab774f28fb7e496964610a9e6eb20019577e'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the runtime code holds the signed-call selector
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0x9c70ab77, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: A delegated account accepts a signed call from its own key and reverts for
    one other key; real code would end that. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own passes (empty batch, own-key signature, delegated code) and other reverts 0x8baa579f with only the signature changed; sel finds 0x6171d1c9 in the runtime code."
  claims: "85c4ab83fec68dc30b1df56f11db798ce3958316242bb032159e10e78879df64"
related: []
---

## What happens

An account given this contract's EIP-7702 delegation accepts a signed call when the signature is by the account's own key, and reverts for one other key.

## Evidence

- [Contract code](https://etherscan.io/address/0x9c70ab774f28fb7e496964610a9e6eb20019577e#code) holds the signed-call selector; no source is published.

## Reviewer notes

### Mechanism

Check own: a throwaway account given the delegation to this code accepts an empty-batch call signed by its own key. Check other: the same call signed by one other key reverts with 0x8baa579f. Check sel: the selector is in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Checks own and other differ in the signing key; the account's code, caller and calldata layout are identical.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
