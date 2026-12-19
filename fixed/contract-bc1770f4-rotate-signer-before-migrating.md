---
id: contract-bc1770f4-rotate-signer-before-migrating
format: 2
title: Vault payouts stop if its admin signer moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless an admin moves its account to real code, and admins can grant the role to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc1770f42575a2f2edab512e7a733bf0b79f7b82'
  code: bytecode
  code_url: https://etherscan.io/address/0xbc1770f42575a2f2edab512e7a733bf0b79f7b82#code
  proxy_of: '0xc4e7327d7ab41862e3c1168cfd4782290051cbc8'
  copies: 3
  family: eda5367f15fb8a2984e8a38420515cdb
  upgradeable: 'yes'
  admin: '0x1b2ab3017b033cb2859968a2528edccdc7b71d07'
value:
  usd: 6
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the admin role to a new signing key and revoke the old one before moving an admin account to real
  code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xc4e7327d7ab41862e3c1168cfd4782290051cbc8'
  has: 610286610281366004612fa1565b61065556
  says: selector 0x1716405a dispatches to the payout function at 0x0655
  for:
  - what
- id: opgate
  bytecode: '0xc4e7327d7ab41862e3c1168cfd4782290051cbc8'
  has: 5b61065d611edc565b7f3a214d47d358626978c67a332adde38b48fab55490d3670dc092119448a644bb61068781611f5d565b
  says: the payout function takes the reentrancy lock and checks role 0x3a214d47 for its caller
  for:
  - what
- id: callerrole
  bytecode: '0xc4e7327d7ab41862e3c1168cfd4782290051cbc8'
  has: 5b611f67813361287556
  says: the role check at 0x1f5d tests the caller (CALLER) against the role
  for:
  - notes
- id: recov
  bytecode: '0xc4e7327d7ab41862e3c1168cfd4782290051cbc8'
  has: 611f6a9050565b73ffffffffffffffffffffffffffffffffffffffff811660009081527fb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d602052604090205490915060ff1661083857
  says: the recovered signer must be a member of DEFAULT_ADMIN_ROLE (mapping slot 0xb7db2dd0) for the payout to
    go on
  for:
  - evidence-1
  - justification
  - what
- id: revstr
  bytecode: '0xc4e7327d7ab41862e3c1168cfd4782290051cbc8'
  has: 5661756c743a20496e76616c6964207369676e61747572650000000000000000
  says: 'the revert reason Vault: Invalid signature'
  for:
  - evidence-1
- id: solvers
  bytecode: '0xc4e7327d7ab41862e3c1168cfd4782290051cbc8'
  has: 5661756c743a20536f6c7665727320616e6420616d6f756e7473206172726179
  says: 'the payout takes arrays of solvers and amounts (revert reason Vault: Solvers and amounts array)'
  for:
  - what
- id: no1271
  selector: '0xc4e7327d7ab41862e3c1168cfd4782290051cbc8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: holder
  call: '0xbc1770f42575a2f2edab512e7a733bf0b79f7b82'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x56eed39635540389b5534dc4e69983f353cf8e2e'
  is: true
  says: 0x56eed396 holds the admin role at the block
  for:
  - evidence-2
- id: eoa
  code: '0x56eed39635540389b5534dc4e69983f353cf8e2e'
  is: empty
  says: the admin account has no code at the block
  for:
  - evidence-2
- id: roleadmin
  call: '0xbc1770f42575a2f2edab512e7a733bf0b79f7b82'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role is administered by itself
  for:
  - action
  - justification
- id: grantok
  call: '0xbc1770f42575a2f2edab512e7a733bf0b79f7b82'
  data: '0x2f2ff15d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x56eed39635540389b5534dc4e69983f353cf8e2e'
  is: 0x
  says: the admin 0x56eed396 can grant the admin role to another key at the block
  for:
  - action
  - evidence-2
  - justification
- id: grantno
  call: '0xbc1770f42575a2f2edab512e7a733bf0b79f7b82'
  fn: grantRole(bytes32,address)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x777777aaBb5226033EF771988d782F6fc5153345'
  reverts_with: '0xe2517d3f'
  says: an account without the admin role cannot grant it (AccessControlUnauthorizedAccount)
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bc1770f4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-17: vault payouts to solvers need an admin''s ECDSA signature, and admins
    can grant the role to a new key. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: implementation bytecode requires the recovered payout signer to hold DEFAULT_ADMIN_ROLE (recov, revstr) with no ERC-1271; hasRole, getRoleAdmin and the grantRole calls settle rotation"
  claims: "d720b37125ff599add33537f3c4ca7d0bd407ae1386b9ab5c1e7187ccc1e93e6"
related: []
---

## What happens

This vault settles a payout list to solvers when an operator calls it with a message signed by an account that holds its admin role. An admin whose account moves to real code no longer signs valid payouts; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xc4e7327d7ab41862e3c1168cfd4782290051cbc8#code) recovers the payout signer and reverts with "Vault: Invalid signature" unless it holds the admin role.
- On the [proxy](https://etherscan.io/address/0xbc1770f42575a2f2edab512e7a733bf0b79f7b82#readProxyContract), account 0x56eed396 holds the admin role, and an admin can grant it to another key.

## Reviewer notes

### Mechanism

Unverified implementation, read from bytecode. Selector 0x1716405a dispatches to the function at 0x0655: it takes the reentrancy lock, requires the caller to hold role 0x3a214d47... (check at 0x1f5d with CALLER), hashes the solvers, tokens and amounts arrays with a nonce and the chain id, prefixes the Ethereum signed message header, recovers the signer with OpenZeppelin ECDSA (precompile 0x01 at 0x2bf4), and requires hasRole(DEFAULT_ADMIN_ROLE, signer): the mapping slot 0xb7db2dd0... is keccak(0x00 . the OpenZeppelin v5 AccessControl storage base); otherwise it reverts with 'Vault: Invalid signature'. It then marks the nonce used and pays each solver its token or ETH. getRoleAdmin(0x00) is 0x00, so an admin grants or revokes the admin role with grantRole and revokeRole; a non-admin's grantRole reverts with AccessControlUnauthorizedAccount. withdraw(address,address,uint256) at 0x1c26 is admin-only and needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation, and the recovered address goes straight to the role lookup (0x0782-0x07d1).
- Ruled out: the order functions (d5370f1d and the view 08da264d) also recover a signature, but compare it with the order's own from address ('Vault: Invalid signature or from'): that is the user's own signed order, a separate shortcut notice, not this stored signer.
- Ruled out: unused implementation: the address is the proxy (EIP-1967 slot points at 0xc4e7327d), holds 6.21 USDC at the block, and recovered admin 0x56eed396 at block 21,794,276 per the study's table.
- Ruled out: a fault that breaks by itself: no fixed gas amount; the precompile call forwards all gas (GAS before STATICCALL at 0x2bf3).

### Questions

- Which accounts hold the admin role (0x00) and the operator role 0x3a214d47d358626978c67a332adde38b48fab55490d3670dc092119448a644bb? Only RoleGranted and RoleRevoked logs show them; 0x56eed39635540389b5534dc4e69983f353cf8e2e holds the admin role at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
