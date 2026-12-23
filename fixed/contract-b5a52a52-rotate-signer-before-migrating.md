---
id: contract-b5a52a52-rotate-signer-before-migrating
format: 2
title: NFT collection's minter key must be rotated before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: A minter key whose account takes real code stops recovering; the admin can grant the role to a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5a52a52c484c7dca846794b723dad6af6108f08'
  code: bytecode
  code_url: https://etherscan.io/address/0xb5a52a52c484c7dca846794b723dad6af6108f08#code
  proxy_of: '0xd16246ba85912bd9c22fc87e956c5f3c0e57a461'
  copies: 123
  family: 61ff3c0240d994ba9932c3cad0ddaad0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the minter role to a new key with grantRole, from the admin account, before the minter's account takes
  real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0xb5a52a52c484c7dca846794b723dad6af6108f08'
  has: 363d3d373d3d3d363d73d16246ba85912bd9c22fc87e956c5f3c0e57a4615af43d82803e903d91602b57fd5bf3
  says: the collection is a minimal proxy that sends every call to the template at 0xd162…a461
  for:
  - what
- id: recover
  bytecode: '0xd16246ba85912bd9c22fc87e956c5f3c0e57a461'
  has: 60015afa
  says: the template calls precompile 0x01 (ecrecover) with all its gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0xd16246ba85912bd9c22fc87e956c5f3c0e57a461'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the template never calls a signer's ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0xd16246ba85912bd9c22fc87e956c5f3c0e57a461'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the template never calls the legacy isValidSignature(bytes,bytes)
  for:
  - evidence-1
  - what
- id: holder
  call: '0xb5a52a52c484c7dca846794b723dad6af6108f08'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x10a68f29b5f9a1d94af3242a6616a834eebda495'
  is: true
  says: this account holds MINTER_ROLE in the collection
  for:
  - evidence-2
  - justification
  - what
- id: admin
  call: '0xb5a52a52c484c7dca846794b723dad6af6108f08'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x10a68f29b5f9a1d94af3242a6616a834eebda495'
  is: true
  says: the same account holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0xb5a52a52c484c7dca846794b723dad6af6108f08'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin of MINTER_ROLE is the default admin role, so its holder can grant it
  for:
  - action
  - justification
- id: grant
  selector: '0xd16246ba85912bd9c22fc87e956c5f3c0e57a461'
  fn: grantRole(bytes32,address)
  says: the template has grantRole
  for:
  - action
  - justification
- id: eoa
  code: '0x10a68f29b5f9a1d94af3242a6616a834eebda495'
  is: empty
  says: the minter account has no code today
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5a52a52, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT collection''s minter key must be rotated before it moves to real code. This NFT collection runs
    a shared template that recovers signers with ECDSA and never asks a signer contract. An account without code
    holds its minter and admin roles. If that key moves to real code it stops recovering; an EIP-7702 delegation
    keeps working. Grant the minter role to a new key with grantRole, from the admin account, before the minter''s
    account takes INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree. Reader (overnight rule):
    whose set to null (no check shows whose money it is).'
related: []
---

## What happens

This NFT collection runs a shared template that recovers signers with ECDSA and never asks a signer contract. An account without code holds its minter and admin roles. If that key moves to real code it stops recovering; an EIP-7702 delegation keeps working.

## Evidence

- [Template code](https://etherscan.io/address/0xd16246ba85912bd9c22fc87e956c5f3c0e57a461#code) calls the ECDSA precompile with all its gas and has no ERC-1271 call.
- [The minter account](https://etherscan.io/address/0x10a68f29b5f9a1d94af3242a6616a834eebda495) has no code and holds both the minter and the admin role here.

## Reviewer notes

### Mechanism

Code unverified; read by stepping the template's runtime bytecode locally against this clone's storage at the block, with the precompile's answer chosen. Function 0x62d2a56f takes a 10-field struct, hashes it (EIP-712 domain separator stored in slot 5), recovers the signer with one call to precompile 0x01 that forwards all gas, mints a token, then requires the signer to hold MINTER_ROLE (mapping at keccak(MINTER_ROLE.0), then keccak(signer.that)); signer with the role (the account below) completes, a recovered account without it reverts. Function 0x740171a5 recovers likewise and requires the signer to own the token (owners array, slot 2). Roles are OpenZeppelin AccessControl: grantRole by the role's admin (MINTER admin is the default admin, 0x00). No staticcall other than the precompile, no isValidSignature selector.

### Checks

- Header facts: this address alone, at block 26,438,999; 123 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: neither isValidSignature selector is in the template code and its only staticcall is to the precompile.
- Ruled out: a second signed path on this contract: 0x740171a5 accepts the token owner's signature for an order that moves the token (read by stepping, not by source), a signed shortcut beside ordinary ERC-721 transfers; a card of its own, not folded here.
- Ruled out: the role-gated function 0xb510391f (caller must hold MINTER_ROLE, no signature): what it does is not read; if it mints directly, the minter keeps a direct path and the issue is a signed shortcut, not a key to rotate.
- Ruled out: the template's setup function 0x439fab91 only accepts the factory 0x61b98acbfc23326cfe296f380b5aa3e5adcc5238 as caller; the collection is already set up (name and supply read).

### Questions

- Does the template's voucher mint (0x62d2a56f) require the recovered signer to hold MINTER_ROLE? Read from bytecode by local stepping only; needs published source or a real mint transaction of this collection.
- Who else holds MINTER_ROLE and the admin role here? Needs RoleGranted/RoleRevoked logs of this address.
- What does 0xb510391f do (a direct mint by the minter would make this a signed shortcut, PQ-19)? Needs published source.
- Which team runs the collection and its factory? The factory's source names tech@ninfa.io, but the template is unverified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
