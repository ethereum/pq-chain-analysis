---
id: contract-d7aae75c-7702-own-key-only
format: 2
title: Delegate code that checks signatures against its own account's key
status: candidate
severity: INFORMATIONAL
justification: An account given this logic accepts a signature by its own key and refuses one other key's.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7aae75cd440f9a896ade592df6cc9c26c8cc26a'
  code: bytecode
  code_url: https://etherscan.io/address/0xd7aae75cd440f9a896ade592df6cc9c26c8cc26a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the account on its delegation to this code instead of moving it to real code.
evidence_level: bytecode
checks:
- id: sel
  fn: isValidSignature(bytes32,bytes)
  says: the runtime code carries the ERC-1271 isValidSignature selector
  selector: '0xd7aae75cd440f9a896ade592df6cc9c26c8cc26a'
  for:
  - evidence-1
  - what
- id: own
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x6a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef0100d7aae75cd440f9a896ade592df6cc9c26c8cc26a'
  is: '0x1626ba7e'
  says: an account given the delegation returns the ERC-1271 magic value for a signature by its own key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x3e7848e4354902a57ea51ebdc58cbff57cb71e71f7ae530013552b543b8eab6c53425f52e6897953984584d4f7aed28df7f7359f57abe0121463d99df4fdd53b1c'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef0100d7aae75cd440f9a896ade592df6cc9c26c8cc26a'
  is: '0xffffffff'
  says: the same account and call return 0xffffffff for a signature by one other key
  for:
  - action
  - justification
  - what
- id: stub
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x3e7848e4354902a57ea51ebdc58cbff57cb71e71f7ae530013552b543b8eab6c53425f52e6897953984584d4f7aed28df7f7359f57abe0121463d99df4fdd53b1c'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef0100d7aae75cd440f9a896ade592df6cc9c26c8cc26a'
    '0x3c44cdddb6a900fa2b585dd299e03d12fa4293bc':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0xffffffff'
  says: with the other key's address also holding code that returns the magic value, the same call still returns
    0xffffffff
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
- who: r-0xd7aae75c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: An account given this logic accepts a signature by its own key and refuses
    one other key''s. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Selector read; own call returns 0x1626ba7e, other-key call 0xffffffff with only the signer changed; stub sits at 0x3c44..., the address the other signature recovers to."
  claims: "26040adb348fd24c504ed3864883c16b1b0042d1fd550c27a13d5502b2044cb0"
related: []
---

## What happens

This unverified code answers ERC-1271 signature checks. An account given a delegation to it returns the magic value for a signature by its own key. For a signature by one other key it returns 0xffffffff, also when that key's address holds code answering the magic value.

## Evidence

- [Bytecode](https://etherscan.io/address/0xd7aae75cd440f9a896ade592df6cc9c26c8cc26a#code) carries the isValidSignature selector; the delegated account accepts its own key's signature.

## Reviewer notes

### Mechanism

sel: the selector is in the runtime code. own and other: one account given the delegation, the same hash, only the signing key differs. stub: the other key's address also holds code returning the magic value, result unchanged.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stub: a second key whose address holds code returning the magic value still gets 0xffffffff in this call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
