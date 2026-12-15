---
id: contract-81ab8d8a-7702-own-key-only
format: 2
title: Delegated account runs execute for its own key's signature
status: candidate
severity: INFORMATIONAL
justification: An account given this delegation accepts a call signed by its own key and reverts for one other key's.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81ab8d8ae0849f137b28d114c6d37ffea42a851a'
  code: bytecode
  code_url: https://etherscan.io/address/0x81ab8d8ae0849f137b28d114c6d37ffea42a851a#code
  copies: 1
  admin: '0xfeef75a31a41b1da0dd32e70940c01a9a3c6caa7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation to this logic instead of moving the account to real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x81ab8d8ae0849f137b28d114c6d37ffea42a851a'
  is: contract
  bytes: 2772
  says: the address holds a contract of 2,772 bytes
  for:
  - evidence-1
- id: sel
  selector: '0x81ab8d8ae0849f137b28d114c6d37ffea42a851a'
  fn: execute(address,uint256,bytes,bytes)
  says: the contract has the selector of execute(address,uint256,bytes,bytes)
  for:
  - what
- id: digest
  call: '0x84652855c820aaecc96734ff7c4ba0a1e29a438a'
  data: '0x0b8bde7300000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x84652855c820aaecc96734ff7c4ba0a1e29a438a':
      code: '0xef010081ab8d8ae0849f137b28d114c6d37ffea42a851a'
  is: '0x267604fadfd0150eca0d614fa76c1fe61b33bac7e95c3284749147f699577fdd'
  says: an account holding the delegation to this contract returns a digest for a request to a recipient with no
    value, no data and the counter 0
  for:
  - notes
- id: good
  call: '0x84652855c820aaecc96734ff7c4ba0a1e29a438a'
  data: '0xda0980c700000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ed7b12918a4c4fee7cc614200d161f6986b48206eeb3ea39d190dcfea5c05ec3151e502786bfa6bdf5b1eefe01f63b363bdfd72829becbcdcc9c08ba3aa05a1a1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000bb'
  override:
    '0x84652855c820aaecc96734ff7c4ba0a1e29a438a':
      code: '0xef010081ab8d8ae0849f137b28d114c6d37ffea42a851a'
  is: 0x
  says: on that account, execute with that digest signed by the account's own key runs without reverting, sent from
    an unrelated address
  for:
  - action
  - justification
  - what
- id: bad
  call: '0x84652855c820aaecc96734ff7c4ba0a1e29a438a'
  data: '0xda0980c700000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fabb2d7cf447b474c0417b76c15014d2b4c2e1cb0324360af761b41a3a15d8af6ee11c242bc7eb39ee8f3cca2bab64297e6f36a3bd51159ccf4ce30c6e85300b1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000bb'
  override:
    '0x84652855c820aaecc96734ff7c4ba0a1e29a438a':
      code: '0xef010081ab8d8ae0849f137b28d114c6d37ffea42a851a'
  reverts_with: '0x8baa579f'
  says: on the same account and the same request, the digest signed by another key reverts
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
- who: r-0x81ab8d8a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: An account given this delegation accepts a call signed by its own key and
    reverts for one other key''s. (candidate); the refuter was agree, with no objections. The wording the refuter
    or reviewer remarked on was fixed by the author after that answer and the reviewer accepts it later, so no new
    refuter was run.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: good and bad differential calls on the delegated account change only the signer: own key runs execute, another key reverts; selector and code checks back the rest"
  claims: "6030d0dbadaf021645799013c57fde3ca5606179b65461f4ed3a55ef9739d877"
related: []
---

## What happens

An account given the delegation to this contract accepts an execute call signed by its own key. The same call signed by one other key reverts.

## Evidence

- [Contract code](https://etherscan.io/address/0x81ab8d8ae0849f137b28d114c6d37ffea42a851a#code) at the pinned block.

## Reviewer notes

### Mechanism

digest shows the digest the account returns for a request; good shows execute accepting it signed by the account's key; bad shows one other key's signature reverting.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
