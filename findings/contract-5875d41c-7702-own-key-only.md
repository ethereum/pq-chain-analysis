---
id: contract-5875d41c-7702-own-key-only
format: 2
title: Delegated account accepts its own key's signature, not another's
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an account takes this logic as real code; it can keep the delegation.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5875d41c1261002786005199dab0cbfc396c680f'
  code: bytecode
  code_url: https://etherscan.io/address/0x5875d41c1261002786005199dab0cbfc396c680f#code
  copies: 2
  family: 2f642f98e02ffc62ccd8037b1ebf02ed
  upgradeable: 'no'
  admin: '0xc248edad808faa531e7fd0b64ea5f97d122f0ab5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation instead of taking this logic as real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x5875d41c1261002786005199dab0cbfc396c680f'
  is: contract
  bytes: 5002
  says: the address holds 5,002 bytes of runtime code
  for:
  - evidence-1
- id: sel
  selector: '0x5875d41c1261002786005199dab0cbfc396c680f'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the ERC-1271 isValidSignature selector
  for:
  - what
- id: own
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0x1626ba7eaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000412bb53e516cc84ff133fcc4375ad466d8fff90c38b53bd841a1f15648f6e3bfd30060b9f1cc61e91b8b352d28f295ac5d463f1988d3b5551bdbe5f0501d9b5ce71b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef01005875d41c1261002786005199dab0cbfc396c680f'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: an account given a delegation to this code (one throwaway key) answers the ERC-1271 magic value to a signature
    made by its own key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0x1626ba7eaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004148cf35339ae19c2cb7c8dbe85ce3a48053a8697dc87eafa0f6c49179284277665dd958ece0f8fc60d2e37446ab4a5b9e38d6afc3f2b9321d4a6592283b612eab1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef01005875d41c1261002786005199dab0cbfc396c680f'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same account and hash, with a signature made by another key, gets 0xffffffff, not the magic value
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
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
- who: r-0x5875d41c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: Breaks only if an account takes this logic as real code; it can keep the
    delegation. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own and other calls on the delegated account (code 0xef0100||delegate) return the ERC-1271 magic value and 0xffffffff; only the signature differs; selector and code read."
  claims: "b5ff5e4b8bc3abbf599b231d961485f3c1889a6b572f1be0a40aac235d1cfa08"
related: []
---

## What happens

Given an EIP-7702 delegation to this code, an account answers the ERC-1271 success value to a signature by its own key and 0xffffffff to one by another key. As real code, the account's own signature would no longer recover under EIP-8151.

## Evidence

- [The code](https://etherscan.io/address/0x5875d41c1261002786005199dab0cbfc396c680f#code) answers the success value for a signature by the delegated account's own key.
- [The same code](https://etherscan.io/address/0x5875d41c1261002786005199dab0cbfc396c680f#code) refuses a signature by another key over the same hash.

## Reviewer notes

### Mechanism

own and other: one call, one variable (the key that signed). code and sel: the runtime code and its selector.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
