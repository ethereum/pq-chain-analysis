---
id: contract-a9cf0148-7702-own-key-only
format: 2
title: A delegated account accepts a call signed by its own key
status: candidate
severity: INFORMATIONAL
justification: 'Notice: the differential checks read this behaviour for an account given the delegation.'
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9cf014841b4f3cc6cd8385c84305f3fafb1f480'
  code: bytecode
  code_url: https://etherscan.io/address/0xa9cf014841b4f3cc6cd8385c84305f3fafb1f480#code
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
- id: sel
  selector: '0xa9cf014841b4f3cc6cd8385c84305f3fafb1f480'
  fn: isValidSignature(bytes32,bytes)
  says: the runtime code carries the isValidSignature selector
  for:
  - evidence-1
  - what
- id: own
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x56570de287d73cd1cb6092bb8fdee6173974955fdef345ae579ee9f475ea7432'
  - '0x15c44b3b6ac5e8dac50d7b1b76e2aacb9c1a827c2e0acc0eb073c00e4634e3182e737cd653dcc118de936c7c9805750b5c8fe84ab280868ef832864cac07b7a21b'
  is: '0x1626ba7e'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef0100a9cf014841b4f3cc6cd8385c84305f3fafb1f480'
  says: with the delegation to this address set on the account, a signature by the account's own key gives the magic
    value
  for:
  - justification
  - what
- id: other
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x56570de287d73cd1cb6092bb8fdee6173974955fdef345ae579ee9f475ea7432'
  - '0xec54141d815c4b6064b91a42572dda1bca19f4204c2b07005dce99aa26149bf2788e9607c510f29905c5883888b739045e5f740aec26d1956b4a58a41bc826621b'
  is: '0xffffffff'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef0100a9cf014841b4f3cc6cd8385c84305f3fafb1f480'
  says: 'same call, same hash, with one other key''s signature: not accepted'
  for:
  - justification
  - what
- id: owner
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  fn: owner()(address)
  is: '0x333333320bB4A0345a7a102C49c72B37647Aa088'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef0100a9cf014841b4f3cc6cd8385c84305f3fafb1f480'
  says: on that account owner() reads this value
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0xa9cf0148, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: Notice: the differential checks read this behaviour for an account given
    the delegation. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sel reads 0x1626ba7e in runtime code; own returns magic 0x1626ba7e and other returns 0xffffffff, same hash and account, only the signature differs."
  claims: "aa7c2bcf094fc8ce6e86ecbb59a870fdcea4d307402fbd9d033eb28889c31bb6"
related: []
---

## What happens

An account given the delegation to this address accepts an isValidSignature call signed by its own key and refuses the same call signed by one other key.

## Evidence

- [Contract code](https://etherscan.io/address/0xa9cf014841b4f3cc6cd8385c84305f3fafb1f480#code) is unverified; its bytecode has the isValidSignature selector.

## Reviewer notes

### Mechanism

sel: the isValidSignature selector is in the runtime code. own: an account given the delegation returns the magic value for its own key's signature. other: the same call with one other key's signature returns 0xffffffff. owner: owner() on that account reads the value shown; what it means is not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: other: one other key was tried, not every key.
- Ruled out: owner: its effect on the result is not tested.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
