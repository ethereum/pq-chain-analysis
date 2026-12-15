---
id: contract-d3b4d700-7702-own-key-only
format: 2
title: Account logic accepts its own key's signature and reverts for one other key
status: candidate
severity: INFORMATIONAL
justification: Given the delegation, an account accepts a call signed by its own key and reverts for one other key.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3b4d700f3ca366e876510802c1cc672c1a5ea5c'
  code: bytecode
  code_url: https://etherscan.io/address/0xd3b4d700f3ca366e876510802c1cc672c1a5ea5c#code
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
  selector: '0xd3b4d700f3ca366e876510802c1cc672c1a5ea5c'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the code has the selector of the batch entry that takes a signature
  for:
  - what
- id: ok
  call: '0xb4199c07d0be0f49ac8e1f7cae23f90a83c50408'
  fn: execute((address,uint256,bytes)[],bytes)()
  args:
  - []
  - '0xfe7c40ee37a511815db7e13b702feeea3e6a34b371c31445091fd7dc4e3884e92477360275e24356dec32e64dfa23ac9e2ac570545bef2130f91d4620ef424291b'
  is: []
  override:
    '0xb4199c07d0be0f49ac8e1f7cae23f90a83c50408':
      code: '0xef0100d3b4d700f3ca366e876510802c1cc672c1a5ea5c'
  says: an account given the delegation to this code accepts an empty batch signed by its own key
  for:
  - evidence-1
  - justification
  - what
- id: bad
  call: '0xb4199c07d0be0f49ac8e1f7cae23f90a83c50408'
  fn: execute((address,uint256,bytes)[],bytes)()
  args:
  - []
  - '0xe26f4e2ac6c57985436a83e18dd3590f1d2d8c6282f76bbdb5b122571dd246f41185a1ff492f8c090cc1e90e53e5ed31c146465c67cf9b6533b6ffd48ca7cefe1c'
  reverts_with: Invalid signature
  override:
    '0xb4199c07d0be0f49ac8e1f7cae23f90a83c50408':
      code: '0xef0100d3b4d700f3ca366e876510802c1cc672c1a5ea5c'
  says: the same call signed by another key reverts with Invalid signature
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
- who: r-0xd3b4d700, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: Given the delegation, an account accepts a call signed by its own key and
    reverts for one other key. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ok and bad checks show an empty batch signed by the delegated account accepted and another key reverting Invalid signature; sel shows the selector."
  claims: "2a86e5506d2c702368f5bcd3d3842b34ed65fc07df53a123fcbd310ca86f3d5c"
related: []
---

## What happens

An account given a delegation to this code accepts a call signed by its own key. The same call signed by one other key reverts with Invalid signature.

## Evidence

- [Code page](https://etherscan.io/address/0xd3b4d700f3ca366e876510802c1cc672c1a5ea5c#code): an account given the delegation accepts a call signed by its own key and reverts for one other key.

## Reviewer notes

### Mechanism

ok and bad give a throwaway account the delegation to this code and call the same entry with an empty list of calls: the signature of the account's own key returns, the signature of one other key reverts. sel shows the entry's selector is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No check here reads an ERC-1271 path, a stored key or a use of this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
