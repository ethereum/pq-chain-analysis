---
id: contract-533be87a-7702-own-key-only
format: 2
title: Account logic runs a signed call only for the account's own key
status: candidate
severity: INFORMATIONAL
justification: An account given this logic accepts a signed call only from its own key.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x533be87ab07d21f872c6953a4a8d559931445d3a'
  code: bytecode
  code_url: https://etherscan.io/address/0x533be87ab07d21f872c6953a4a8d559931445d3a#code
  copies: 2
  family: 60b319623657236bbbb3affa6754f456
  admin: '0xf6b528ed1789bae772125e559ffd2dda6958fa84'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: code
  code: '0x533be87ab07d21f872c6953a4a8d559931445d3a'
  is: contract
  says: this address holds its own code, not a delegation
  for:
  - what
- id: own
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  data: '0xda0980c7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f49e7e2e76fe0584486d465fc91ee375fa1229e775ec87a3ba44f754dbd2d2c66f272f07c22f6f2732c94a7bc253a11592b765cfe58f35136ca34e44c303202a1b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef0100533be87ab07d21f872c6953a4a8d559931445d3a'
  says: a throwaway account given a delegation to this code accepts a signed call whose signature is by its own
    key
  for:
  - justification
  - what
- id: other
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  data: '0xda0980c7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e2d2af421cfcaae41c1cd735828b0adeabf84f50918f48ab1e6192d9ba8a15593c45188c27224f18878405c3a72cd6e74fd6adad5c46c15e6d5b5d6084cdb2501c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef0100533be87ab07d21f872c6953a4a8d559931445d3a'
  says: the same account and call signed by a different key is refused
  for:
  - justification
  - what
- id: no1271
  selector: '0x533be87ab07d21f872c6953a4a8d559931445d3a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: this code has no ERC-1271 isValidSignature function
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
- who: r-0x533be87a, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: own call succeeds and other (only the signature differs) reverts 0x8baa579f on a delegated account; no1271 shows isValidSignature absent; code check shows own code"
  claims: "3e3df74ff0cd563757ac8fd139718ecc3f8e92d8a17ad7ccf3bfc6007d16504a"
related: []
---

## What happens

This address is account logic, not an account. An account given an EIP-7702 delegation to it runs a signed call only when the signature is by the account's own key. A signature by any other key is refused.

## Evidence

- [The address's code](https://etherscan.io/address/0x533be87ab07d21f872c6953a4a8d559931445d3a#code) has no ERC-1271 isValidSignature function.

## Reviewer notes

### Mechanism

own and other run one call against a throwaway account given the delegation: it accepts its own key's signature and refuses another key's.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: no1271 shows the isValidSignature selector absent from this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
