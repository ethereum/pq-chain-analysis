---
id: contract-a7323e45-rotate-signer-before-migrating
format: 2
title: Binance Wallet vault signer must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its own account to real code; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  project: binance
  code: bytecode
  code_url: https://etherscan.io/address/0xa7323e4523959d03600c2c1fc1371320d800f872#code
  proxy_of: '0xc01af02cf17f3dee5857da085d5f58c28375d5d3'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 27
  basis: held
activity: {}
impact: liveness
action: Grant the signer roles to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecr1
  bytecode: '0xc01af02cf17f3dee5857da085d5f58c28375d5d3'
  has: 600160a01b0386165afa
  says: the implementation calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: signers
  call: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d88165cc36d05c9d27d648e5be9f4e7ba97e5b94'
  says: the vault has one order signer
  data: '0x46f0975a'
  for:
  - evidence-1
  - what
- id: r1
  call: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2c34cb21400a722b550fab551b949002fcbc702003790eb088d3048719d642e3'
  - '0xd88165cc36d05c9d27d648e5be9f4e7ba97e5b94'
  is: 'true'
  says: the signer holds role 0x2c34cb21
  for:
  - what
- id: r2
  call: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - '0xd88165cc36d05c9d27d648e5be9f4e7ba97e5b94'
  is: 'true'
  says: the signer holds role 0x2aeb38be
  for:
  - what
- id: owner
  call: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ee7b429ea01f76102f053213463d4e95d5d24ae8'
  says: the vault's owner is 0xee7b429e
  data: '0xaffe39c1'
  for:
  - what
- id: ownernonce
  nonce: '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
  min: 200
  says: the owner is a live account
  for:
  - justification
  - what
- id: revoke1
  call: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  fn: revokeRole(bytes32,address)()
  args:
  - '0x2c34cb21400a722b550fab551b949002fcbc702003790eb088d3048719d642e3'
  - '0xd88165cc36d05c9d27d648e5be9f4e7ba97e5b94'
  from: '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
  is: ''
  says: the owner can revoke the first signer role
  for:
  - action
  - evidence-2
  - what
- id: revoke2
  call: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  fn: revokeRole(bytes32,address)()
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - '0xd88165cc36d05c9d27d648e5be9f4e7ba97e5b94'
  from: '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
  is: ''
  says: the owner can revoke the second signer role
  for:
  - action
  - evidence-2
- id: grant1
  call: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  fn: grantRole(bytes32,address)()
  args:
  - '0x2c34cb21400a722b550fab551b949002fcbc702003790eb088d3048719d642e3'
  - '0x000000000000000000000000000000000000dead'
  from: '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
  is: ''
  says: the owner can grant the first signer role to a new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: use
  tx: '0x6a8ec08c83ee664e593a172f86b1eba577bf33ae2ed38bb3bd20f0a533921466'
  to: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  ok: true
  says: a recent signed order on this vault succeeded
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a7323e45, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Binance Wallet vault signer must be replaced before moving to real code. This Binance Wallet
    vault fills orders from its own inventory when its one signer key signs them with ECDSA. If that key''s account
    moves to real code, orders stop until the owner, a live key, grants the signer roles to a new key. Grant the
    signer roles to a new key and revoke the old one before the signer''s account moves to real code. INFORMATIONAL
    PQ-17 (candidate), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This Binance Wallet vault fills orders from its own inventory when its one signer key signs them with ECDSA. If that key's account moves to real code, orders stop until the owner, a live key, grants the signer roles to a new key.

## Evidence

- The [vault code](https://etherscan.io/address/0xc01af02cf17f3dee5857da085d5f58c28375d5d3#code) calls the ecrecover precompile, and signers() lists one key.
- The [owner](https://etherscan.io/address/0xa7323e4523959d03600c2c1fc1371320d800f872#code) can revoke the signer roles and grant them to another key.

## Reviewer notes

### Mechanism

ERC1967 proxy to unverified UUPS code 0xc01af02c. Order entry points recover the signer with ecrecover and accept it when it holds the signer roles; signers() returns only 0xd88165cc. The owner 0xee7b429e, a live account, can revoke both roles and grant them to another key (calls at the block succeed). The vault is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the order check calls only the ecrecover precompile (bytecode).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
