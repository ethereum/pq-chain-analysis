---
id: vault-df5cb977-rotate-signer-before-migrating
format: 2
title: Spice vault stops signing if its admin's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the admin moves its account to real code; the admin can hand the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf5cb9772f21c303df7c64bff9dc24d8abc9cb3b'
  name: Vault
  project: spice-finance
  code: verified
  code_url: https://etherscan.io/address/0xcaa9c61cc9f8f1774a01543faceb9c3c263489c0#code
  proxy_of: '0xcaa9c61cc9f8f1774a01543faceb9c3c263489c0'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 3
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Grant the admin role to a new ECDSA key and revoke the old one before the admin's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xcaa9c61cc9f8f1774a01543faceb9c3c263489c0'
  file: contracts/vaults/Vault.sol
  line: 526
  has: (address signer, ECDSA.RecoverError err) = ECDSA.tryRecover(
  says: isValidSignature recovers the signer of the hash with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xcaa9c61cc9f8f1774a01543faceb9c3c263489c0'
  file: contracts/vaults/Vault.sol
  line: 532
  has: signer == getRoleMember(DEFAULT_ADMIN_ROLE, 0)
  says: the recovered signer must be the first holder of the admin role
  for:
  - evidence-1
  - justification
  - what
- id: reject
  source: '0xcaa9c61cc9f8f1774a01543faceb9c3c263489c0'
  file: contracts/vaults/Vault.sol
  line: 537
  has: return 0xffffffff;
  says: any other signer is rejected
  for:
  - evidence-1
  - what
- id: grant
  source: '0xcaa9c61cc9f8f1774a01543faceb9c3c263489c0'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 150
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a holder of a role's admin role can grant it
  for:
  - action
  - justification
- id: revoke
  source: '0xcaa9c61cc9f8f1774a01543faceb9c3c263489c0'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 165
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a holder of a role's admin role can revoke it
  for:
  - action
  - justification
- id: index
  source: '0xcaa9c61cc9f8f1774a01543faceb9c3c263489c0'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlEnumerableUpgradeable.sol'
  line: 68
  has: _roleMembers[role].remove(account);
  says: revoking removes the old holder from the enumerated set that index 0 reads
  for:
  - action
- id: roleadmin
  call: '0xdf5cb9772f21c303df7c64bff9dc24d8abc9cb3b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role is managed by the admin role itself
  for:
  - action
- id: admincount
  call: '0xdf5cb9772f21c303df7c64bff9dc24d8abc9cb3b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: the admin role has one holder
  for:
  - evidence-2
- id: admin
  call: '0xdf5cb9772f21c303df7c64bff9dc24d8abc9cb3b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0xC5a05570Da594f8edCc9BEaA2385c69411c28CBe'
  says: the first admin, whose signature the vault accepts
  for:
  - evidence-2
  - justification
- id: admincode
  code: '0xc5a05570da594f8edcc9beaa2385c69411c28cbe'
  is: empty
  says: the admin account has no code today
  for:
  - evidence-2
- id: adminnonce
  nonce: '0xc5a05570da594f8edcc9beaa2385c69411c28cbe'
  is: 4761
  says: the admin account is a live key that has sent 4,761 transactions
  for:
  - evidence-2
- id: supply
  call: '0xdf5cb9772f21c303df7c64bff9dc24d8abc9cb3b'
  fn: totalSupply()(uint256)
  is: '0'
  says: no depositor holds shares of the vault
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdf5cb9772f21c303df7c64bff9dc24d8abc9cb3b'
  is: '1934563289549686'
  says: the vault holds about 0.0019 WETH
  for:
  - whose
- id: team
  source: '0xcaa9c61cc9f8f1774a01543faceb9c3c263489c0'
  file: contracts/vaults/Vault.sol
  line: 22
  has: '@author Spice Finance Inc'
  says: the verified source names Spice Finance as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-df5cb977, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The Spice Finance vault proxy 0xdf5cb977 (Spice Peer2Peer, EIP-1967
    slot names implementation 0xcaa9c61c, added as a row in this lane) answers isValidSignature only when ECDSA
    recovers its first admin 0xc5a0..8cbe (the only admin, no code, 4,761 transactions), with no ERC-1271 call or
    code-size branch; the admin role administers itself, so the admin can grant a new key and revoke the old one
    first: PQ-17 migration notice, INFORMATIONAL. No shares are outstanding and the vault holds about 0.0019 WETH,
    so whose is operator; project spice-finance from the verified @author line. The refuter agreed with no objections.
    No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (Vault.sol:520-539) accepts only an ECDSA signer equal to getRoleMember(DEFAULT_ADMIN_ROLE,0); one EOA admin on node; self-administered role allows grant/revoke rotation"
  claims: "d4e2f823f7df2fec2c43682185df594ac70838bf43cf3facb3b6d984dd5540ae"
related: []
---

## What happens

This vault answers signature checks for itself by recovering an ECDSA signature and accepting it only from the first holder of its admin role. If that admin's account takes real code, the vault rejects every signature; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xcaa9c61cc9f8f1774a01543faceb9c3c263489c0#code) recovers the signer with ECDSA and compares it with the first admin, else returns 0xffffffff.
- The admin role has one [holder](https://etherscan.io/address/0xc5a05570da594f8edcc9beaa2385c69411c28cbe), an account with no code that has sent 4,761 transactions.

## Reviewer notes

### Mechanism

The proxy delegates to the Vault implementation 0xcaa9c61c. Vault.isValidSignature (lines 520-539) calls ECDSA.tryRecover on the hash and signature, and returns the ERC-1271 magic value 0x1626ba7e only when recovery succeeds and the signer equals getRoleMember(DEFAULT_ADMIN_ROLE, 0); otherwise 0xffffffff. Under EIP-8151 an admin account with real code recovers nothing, so every signature made for the vault fails. The admin of DEFAULT_ADMIN_ROLE is DEFAULT_ADMIN_ROLE itself (getRoleAdmin returns 0x00), so the current admin can call grantRole (AccessControlUpgradeable line 150) for a new key and revokeRole (line 165) for itself; the enumerable set then puts the new key at index 0. The admin can also do this by a direct call after moving to real code. At the block the vault is not paused, its share supply is zero and it holds about 0.0019 WETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an admin with code: isValidSignature only recovers with ECDSA (lines 520-539) and never calls the admin.
- Ruled out: the implementation 0xcaa9c61c used alone: this proxy is the address that holds the role state and the funds.
- Ruled out: a gas or call failure under EIP-8151 alone: the recovery goes through ECDSA.tryRecover with all gas forwarded; nothing breaks unless the admin migrates.
- Ruled out: a signature another party holds and relies on later: the vault's own admin signs, and a valid signature already checked by a marketplace is not rechecked here by its holder; which marketplaces accept the vault's signatures (four hold MARKETPLACE_ROLE) needs logs and was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
