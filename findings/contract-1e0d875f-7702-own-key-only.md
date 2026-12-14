---
id: contract-1e0d875f-7702-own-key-only
format: 2
title: Account logic accepts signatures only from the account's own key
status: candidate
severity: INFORMATIONAL
justification: An account given this logic refuses any signature that is not its own key's.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e0d875f640b6ae1493dab94852b81b055f86ecf'
  code: bytecode
  code_url: https://etherscan.io/address/0x1e0d875f640b6ae1493dab94852b81b055f86ecf#code
  copies: 2
  family: d3f874282dc14ff1984f60571cd45b1f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Move an account that uses this logic to logic that accepts another signer before it takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x1e0d875f640b6ae1493dab94852b81b055f86ecf'
  is: contract
  says: the address holds contract code
  for:
  - evidence-1
- id: sel
  selector: '0x1e0d875f640b6ae1493dab94852b81b055f86ecf'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: own
  call: '0x3d726003916c62ca22c24fedc63fa3e3777a9b31'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x5d1e41064ea9d5911849114cd380c917255c6775959e14dd1e289b4181c8beac1a4310e3eb69bfd0c9054b421772010dc392331e798a49bd48cf6e2b9c16c0a31b'
  override:
    '0x3d726003916c62ca22c24fedc63fa3e3777a9b31':
      code: '0xef01001e0d875f640b6ae1493dab94852b81b055f86ecf'
  is: '0x1626ba7e'
  says: signature by the account's own key is accepted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0x3d726003916c62ca22c24fedc63fa3e3777a9b31'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2e5225f44c0d3d1cedfe4771c4f3bf8fb556e3a7fdca19e27ff18966d3d930121f92783247f2c688436178a363a4b2109f0dea9930f3ad2b93916099366ce25d1b'
  override:
    '0x3d726003916c62ca22c24fedc63fa3e3777a9b31':
      code: '0xef01001e0d875f640b6ae1493dab94852b81b055f86ecf'
  is: '0xffffffff'
  says: signature by another key is refused
  for:
  - action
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
- who: r-0x1e0d875f, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: own/other calls on a 7702-delegated throwaway account return 0x1626ba7e for its own key and 0xffffffff for another; selector and code checks back evidence-1"
  claims: "2839423630328bda843383e2f37d572bf70383c344b4b68a14c52d97bb858f85"
related: []
---

## What happens

This logic checks a signature against the key of the account it runs in. An account given this code through an EIP-7702 delegation accepts its own key's signature and refuses another key's.

## Evidence

- [The deployed logic](https://etherscan.io/address/0x1e0d875f640b6ae1493dab94852b81b055f86ecf#code) is unverified; the same call returns the ERC-1271 magic value for the account's own key and no match for another key.

## Reviewer notes

### Mechanism

own and other run isValidSignature on a throwaway account whose code is replaced by a delegation to this address; the two calls differ only in the signing key.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a stored owner: the throwaway account has no storage, and its own key is accepted (own).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
