---
id: contract-81781c47-rotate-signer-before-migrating
format: 2
title: Signed call checks its signature against one stored signer account
status: candidate
severity: INFORMATIONAL
justification: The signature check follows one stored signer account, which holds no code today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81781c4705eaf51d2d2dbeb5693690be6ddcba38'
  code: bytecode
  code_url: https://etherscan.io/address/0x81781c4705eaf51d2d2dbeb5693690be6ddcba38#code
  proxy_of: '0xf0c445e71731c97bba25f23f8636c3a69e3f4df2'
  copies: 2
  family: e2b81b0abbf72b4c449fa87c6522db05
  upgradeable: 'yes'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 3
impact: liveness
evidence_level: bytecode
checks:
- id: sigslot
  storage: '0x81781c4705eaf51d2d2dbeb5693690be6ddcba38'
  slot: '0x000000000000000000000000000000000000000000000000000000000000012d'
  is: '0x000000000000000000000000604b5a557b74a52bad0d231dd21f6ec82d9f6c23'
  says: the signer slot holds this account
  for:
  - evidence-1
  - what
- id: sigcode
  code: '0x604b5a557b74a52bad0d231dd21f6ec82d9f6c23'
  is: empty
  says: the stored signer account holds no code
  for:
  - justification
  - what
- id: signonce
  nonce: '0x604b5a557b74a52bad0d231dd21f6ec82d9f6c23'
  is: 0
  says: the stored signer account has sent no transaction
  for:
  - what
- id: own
  call: '0x81781c4705eaf51d2d2dbeb5693690be6ddcba38'
  data: '0x2aef47ef00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000193714000000000000000000000000026e2c6d9857488fc5fdb8784e81f7a9168ec8642000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000004181acf58fdfcd9fe3ac7aff66b13fbc61bd311a135ee177f3197a8036a1e6bf7c6c0cb1c8eaa8d7d5264dee5eeb9791fa0f9ab9001a282d9eaefd897411fecb251b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26e2C6d9857488fC5fdb8784e81F7a9168EC8642'
  override:
    '0x81781c4705eaf51d2d2dbeb5693690be6ddcba38':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000012d': '0x00000000000000000000000026e2c6d9857488fc5fdb8784e81f7a9168ec8642'
  is: 0x
  says: with the slot set to a throwaway account, its signature passes the signature check
  for:
  - justification
  - what
- id: other
  call: '0x81781c4705eaf51d2d2dbeb5693690be6ddcba38'
  data: '0x2aef47ef00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000193714000000000000000000000000026e2c6d9857488fc5fdb8784e81f7a9168ec864200000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000418544e5ad01686dcabfd453fcab20cae5580d82cc50b87b6feb6c9dc2218d4c1301bbce62bd0f17dc8f50d7dcdf84d638891cbd2833302ad55064fe69d44637ca1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26e2C6d9857488fC5fdb8784e81F7a9168EC8642'
  override:
    '0x81781c4705eaf51d2d2dbeb5693690be6ddcba38':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000012d': '0x00000000000000000000000026e2c6d9857488fc5fdb8784e81f7a9168ec8642'
  reverts_with: '0x61330e93'
  says: same call and slot, another key's signature reverts
  for:
  - justification
  - what
- id: setstranger
  call: '0x81781c4705eaf51d2d2dbeb5693690be6ddcba38'
  data: '0x6c19e78300000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: 'AccessControl: account 0x00000000000000000000000000000000000000bb is missing role 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  says: a stranger calling the guarded function reverts for a missing role
  for:
  - what
- id: setholder
  call: '0x81781c4705eaf51d2d2dbeb5693690be6ddcba38'
  data: '0x6c19e78300000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x26e2C6d9857488fC5fdb8784e81F7a9168EC8642'
  override:
    '0x81781c4705eaf51d2d2dbeb5693690be6ddcba38':
      stateDiff:
        '0x41b46ca9e35442133bd3718c8ada78f2a76fbe4b54913a80227ef3afd9ffec0c': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: an account holding the role (by override) calls it without reverting
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x81781c47, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signature check follows one stored signer account, which holds no code
    today. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each sentence is backed: sigslot/sigcode/signonce read the signer and its empty code and zero nonce; own/other pass and revert by signature alone; setstranger shows the role revert."
  claims: "c041b0379087daa7bbd6fb2f05735fa42322d3261b1873393e6d20032fba1d28"
related: []
---

## What happens

A call that carries a signature passes the signature check when it is signed by the account in one storage slot of the contract. That account holds no code and has sent no transactions. A function guarded by a role reverts for a caller without it.

## Evidence

- [Contract code](https://etherscan.io/address/0x81781c4705eaf51d2d2dbeb5693690be6ddcba38#code) behind the proxy is unverified.

## Reviewer notes

### Mechanism

own and other differ only in the signature: with the slot (sigslot) set to a key's account, that key's signature passes (own) and another key's reverts (other).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Who holds the role that setstranger and setholder show, and what the guarded function writes, are not read.

### Questions

- Who holds the role that guards the second function, and whether that function replaces the stored signer, is not shown by any read; the card stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
