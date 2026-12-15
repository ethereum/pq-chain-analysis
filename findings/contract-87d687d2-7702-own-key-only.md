---
id: contract-87d687d2-7702-own-key-only
format: 2
title: Account logic accepting a call signed by its own key, not another key's
status: candidate
severity: INFORMATIONAL
justification: An account given the delegation accepts a call signed by its own key and reverts for one other key.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87d687d227284e4e107a8bb554f75193448faae8'
  code: bytecode
  code_url: https://etherscan.io/address/0x87d687d227284e4e107a8bb554f75193448faae8#code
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
  call: '0x3428eaba851d2f130bcf417d193035b255a50ce3'
  data: '0x74b506ec00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417c9ac7bdb27d4be3ff94f457e15acbcb0072d7f547d1f48009c465b0be22de18270d2a8ebac23c49ac525a2b77461ec8a0b2442d8177c386a6b948aaeb4c2b8c1b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0x3428eaba851d2f130bcf417d193035b255a50ce3':
      code: '0xef010087d687d227284e4e107a8bb554f75193448faae8'
  says: an account given the delegation to this code accepts a call with one instruction, signed by its own key
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x3428eaba851d2f130bcf417d193035b255a50ce3'
  data: '0x74b506ec00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041334a8118158899a1f88b15c37335ccfc44a9e20e1583e4145a66f61f49a86ae45b552bab96a4f1ece60965fcb0c4ac61866ce76dfa15945817d1346626d736701c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x5cd5d233'
  override:
    '0x3428eaba851d2f130bcf417d193035b255a50ce3':
      code: '0xef010087d687d227284e4e107a8bb554f75193448faae8'
  says: the same call, signed by one other key, reverts
  for:
  - evidence-2
  - justification
  - what
- id: sel-exec
  selector: '0x87d687d227284e4e107a8bb554f75193448faae8'
  fn: execute((address,uint256,bytes)[],uint256,uint256,bytes)
  says: the code has the selector of an execute function that takes a list of calls and a signature
  for:
  - what
- id: code
  code: '0x87d687d227284e4e107a8bb554f75193448faae8'
  is: contract
  says: the address holds contract code that is not a delegation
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
- who: r-0x87d687d2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: An account given the delegation accepts a call signed by its own key and
    reverts for one other key. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own and other differ only in the 65-byte signature over a one-call batch; own returns, other reverts 0x5cd5d233 under the delegation; selector and code checks back the rest."
  claims: "97d165e68ad8fc39529353a18c3009f6eb88f1648e72e0508c858bd946395b06"
related: []
---

## What happens

An account given the delegation to this code accepts an execute call with one instruction, signed by its own key. The same call signed by one other key reverts.

## Evidence

- [Contract code](https://etherscan.io/address/0x87d687d227284e4e107a8bb554f75193448faae8#code): a call signed by the account's own key passes under a delegation.
- [Contract code](https://etherscan.io/address/0x87d687d227284e4e107a8bb554f75193448faae8#code): the same call signed by one other key reverts.

## Reviewer notes

### Mechanism

own: the call signed by the throwaway account's own key returns without revert on an account given the delegation. other: the same call signed by one other key reverts. sel-exec: the execute selector is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
