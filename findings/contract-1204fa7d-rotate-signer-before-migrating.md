---
id: contract-1204fa7d-rotate-signer-before-migrating
format: 2
title: Signed call checks the signer against a role
status: candidate
severity: INFORMATIONAL
justification: A signature passes for a key that holds the minter role, and a default admin role holder can grant
  that role.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1204fa7d5b07100fec0a09d1c723f332f519ecbe'
  code: bytecode
  code_url: https://etherscan.io/address/0x1204fa7d5b07100fec0a09d1c723f332f519ecbe#code
  proxy_of: '0x061fe7d8486d415e299b359c8d07c43fb0b60a46'
  copies: 1
  upgradeable: 'no'
  admin: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x1204fa7d5b07100fec0a09d1c723f332f519ecbe'
  has: 363d3d373d3d3d363d73061fe7d8486d415e299b359c8d07c43fb0b60a465af43d82803e903d91602b57fd5bf3
  says: the runtime code is an EIP-1167 clone that embeds 0x061fe7d8486d415e299b359c8d07c43fb0b60a46
  for:
  - evidence-1
- id: sel
  bytecode: '0x061fe7d8486d415e299b359c8d07c43fb0b60a46'
  has: e1d73339
  says: the code the clone runs carries the selector e1d73339
  for:
  - what
- id: role-id
  call: '0x1204fa7d5b07100fec0a09d1c723f332f519ecbe'
  fn: MINTER_ROLE()(bytes32)
  is: '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  says: the getter MINTER_ROLE() returns that role id
  for:
  - what
- id: valid
  call: '0x1204fa7d5b07100fec0a09d1c723f332f519ecbe'
  data: '0xe1d7333900000000000000000000000000000000000000000000000000000000000000b200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004106c2722e5d9cd6cbc0b74e3a9bd789e85741e7cef8a33ccf7fde90fde02614d3770a4e4590436cdf536a72379f3f445f543be7f8845b2646df24f135787518661b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
  override:
    '0x1204fa7d5b07100fec0a09d1c723f332f519ecbe':
      stateDiff:
        '0xced15b0d6b34aa734b8899d048559cc4f2248875f0ecb7c6dd79896e91080370': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the call returns for a throwaway key's signature once that key holds the minter role (one slot overridden)
  for:
  - evidence-1
  - justification
  - what
- id: no-role
  call: '0x1204fa7d5b07100fec0a09d1c723f332f519ecbe'
  data: '0xe1d7333900000000000000000000000000000000000000000000000000000000000000b200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004106c2722e5d9cd6cbc0b74e3a9bd789e85741e7cef8a33ccf7fde90fde02614d3770a4e4590436cdf536a72379f3f445f543be7f8845b2646df24f135787518661b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
  reverts_with: 'RMX: Invalid signature'
  says: 'the same call with no override reverts with ''RMX: Invalid signature'''
  for:
  - evidence-1
  - justification
  - what
- id: other-arg
  call: '0x1204fa7d5b07100fec0a09d1c723f332f519ecbe'
  data: '0xe1d7333900000000000000000000000000000000000000000000000000000000000000b200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004106c2722e5d9cd6cbc0b74e3a9bd789e85741e7cef8a33ccf7fde90fde02614d3770a4e4590436cdf536a72379f3f445f543be7f8845b2646df24f135787518661b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
  override:
    '0x1204fa7d5b07100fec0a09d1c723f332f519ecbe':
      stateDiff:
        '0xced15b0d6b34aa734b8899d048559cc4f2248875f0ecb7c6dd79896e91080370': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'RMX: Invalid signature'
  says: 'the same call with one argument changed (the key holds the role) reverts with ''RMX: Invalid signature'''
  for:
  - what
- id: stub-role
  call: '0x1204fa7d5b07100fec0a09d1c723f332f519ecbe'
  data: '0xe1d7333900000000000000000000000000000000000000000000000000000000000000b200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004106c2722e5d9cd6cbc0b74e3a9bd789e85741e7cef8a33ccf7fde90fde02614d3770a4e4590436cdf536a72379f3f445f543be7f8845b2646df24f135787518661b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
  override:
    '0x1204fa7d5b07100fec0a09d1c723f332f519ecbe':
      stateDiff:
        '0xe92f0f7754d7ecf8fe212f8ea6bde58b8865b7911e98f49feefa4543efd64d76': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x00000000000000000000000000000000000000c3':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'RMX: Invalid signature'
  says: 'a role holder with ERC-1271-answering code is not asked: another key''s signature still reverts'
  for:
  - notes
- id: grant
  logs: '0x1204fa7d5b07100fec0a09d1c723f332f519ecbe'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  from: 19313006
  to: 19313006
  has: 000000000000000000000000ba6cf9a243609be5b506bde0c94ab6a3afebf8b7
  says: a RoleGranted log for the minter role id in block 19,313,006 names 0xba6cf9a243609be5b506bde0c94ab6a3afebf8b7
  for:
  - what
- id: holds
  call: '0x1204fa7d5b07100fec0a09d1c723f332f519ecbe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xba6cf9a243609be5b506bde0c94ab6a3afebf8b7'
  is: 'true'
  says: hasRole of the minter role id for that account reads true at the block
  for:
  - what
- id: holder-code
  code: '0xba6cf9a243609be5b506bde0c94ab6a3afebf8b7'
  is: empty
  says: that account has no code
  for:
  - what
- id: holder-nonce
  nonce: '0xba6cf9a243609be5b506bde0c94ab6a3afebf8b7'
  is: 0
  says: that account has sent no transaction
  for:
  - what
- id: role-admin
  call: '0x1204fa7d5b07100fec0a09d1c723f332f519ecbe'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role of the minter role id is the zero role id
  for:
  - what
- id: admin-holds
  call: '0x1204fa7d5b07100fec0a09d1c723f332f519ecbe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
  is: 'true'
  says: the account 0x8d98… holds the zero role id
  for:
  - what
- id: grant-ok
  call: '0x1204fa7d5b07100fec0a09d1c723f332f519ecbe'
  fn: grantRole(bytes32,address)()
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x00000000000000000000000000000000000000c3'
  from: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
  is: 0x
  says: grantRole of the minter role id from that account does not revert
  for:
  - justification
  - what
- id: grant-refused
  call: '0x1204fa7d5b07100fec0a09d1c723f332f519ecbe'
  fn: grantRole(bytes32,address)()
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x00000000000000000000000000000000000000c3'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: the same call from an account without the zero role reverts with 'is missing role' for the zero role id
  for:
  - justification
  - what
- id: paused
  call: '0x1204fa7d5b07100fec0a09d1c723f332f519ecbe'
  fn: paused()(bool)
  is: 'false'
  says: paused() reads false
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x1204fa7d, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signature passes for a key that holds the minter role, and a default admin
    role holder can grant that role. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: selector (sel), one-slot differential valid/no-role (role id on the signing key only), holder read (grant, holds, holder-code, holder-nonce), grant path (role-admin, admin-holds, grant-ok, grant-refused). The card states what it reads from unverified code and leaves other holders as an open question of a candidate."
  claims: "b941622d085ee153844635b67023260c5cd09d0a4b795e713595f83944a398c6"
related: []
---

## What happens

A call with selector e1d73339 returns for a signature by a key holding the minter role, and reverts with 'RMX: Invalid signature' without it. An account that holds the role has no code and has sent no transaction. A default admin role holder can grant the role.

## Evidence

- [Clone code page](https://etherscan.io/address/0x1204fa7d5b07100fec0a09d1c723f332f519ecbe#code): the call returns for a minter-role signer and reverts for one without the role.

## Reviewer notes

### Mechanism

clone: the address runs an EIP-1167 clone's target. valid, no-role, other-arg: the call passes with the role on the signing key and reverts 'RMX: Invalid signature' without it or with a changed argument. stub-role: an address with code answering the magic value that holds the role does not make a signature by another key pass. grant, holds, holder-code, holder-nonce: the account read. grant-ok, grant-refused, role-admin, admin-holds: the zero role id holder can call grantRole. paused: reads false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stub-role: a role holder with code answering the ERC-1271 magic value is not asked; the signature of another key still reverts.
- Ruled out: Role holders other than the one read were not scanned; the card names only the account the grant log shows.
- Ruled out: Whether the role id's recovery uses ECDSA in the code was not read from source (unverified code): only the differential calls above.

### Questions

- Other holders of the minter role were not read; only the grant in the creation block was.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
