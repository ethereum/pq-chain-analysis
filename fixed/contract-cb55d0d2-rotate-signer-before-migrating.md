---
id: contract-cb55d0d2-rotate-signer-before-migrating
format: 2
title: Krazy Kong mint stops if its checker key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the checker account moves to real code, and the role admin can grant the role
  to a new key first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb55d0d230f0ba0321954546e7fc815d8e80df44'
  code: bytecode
  code_url: https://etherscan.io/address/0xcb55d0d230f0ba0321954546e7fc815d8e80df44#code
  proxy_of: '0x57880950477542ebabdea439423e87cda9b9f8ed'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the checker role to another key with grantRole before the current checker account moves to real code.
evidence_level: bytecode
checks:
- id: sel-mint
  bytecode: '0x57880950477542ebabdea439423e87cda9b9f8ed'
  has: 63534de557
  says: the signed mint's selector 0x534de557 is dispatched by the implementation
  for:
  - what
- id: checker-fn
  bytecode: '0x57880950477542ebabdea439423e87cda9b9f8ed'
  has: 5b6000611ff27fe32b1f2a7463a6ec37c0c37a196e00d0872da4a394384c61ec297e22a8ee607761090b612bc9
  says: the signature check pushes CHECKER_ROLE (keccak256 of CHECKER_ROLE) and passes it with the recovered address
    to hasRole
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x57880950477542ebabdea439423e87cda9b9f8ed'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the signer is recovered by a staticcall to the ecrecover precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: revert
  bytecode: '0x57880950477542ebabdea439423e87cda9b9f8ed'
  has: 6116698285612b1f565b6116b55760405162461bcd60e51b815260206004820152601c60248201527f496e76616c6964207369676e6174757265206f6620636865636b657200000000
  says: the mint reverts with 'Invalid signature of checker' when the check fails
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x57880950477542ebabdea439423e87cda9b9f8ed'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the implementation code
  for:
  - evidence-1
- id: no1271legacy
  bytecode: '0x57880950477542ebabdea439423e87cda9b9f8ed'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the implementation code
  for:
  - evidence-1
- id: checker
  call: '0xcb55d0d230f0ba0321954546e7fc815d8e80df44'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe32b1f2a7463a6ec37c0c37a196e00d0872da4a394384c61ec297e22a8ee6077'
  - '0x7a2f943989f0978f43ac4cfa64b130447c45c618'
  is: true
  says: 0x7a2f…c618 holds the checker role at the block
  for:
  - evidence-2
  - justification
  - what
- id: checker-eoa
  code: '0x7a2f943989f0978f43ac4cfa64b130447c45c618'
  is: empty
  says: the checker account has no code at the block
  for:
  - evidence-2
  - justification
- id: init
  logs: '0xcb55d0d230f0ba0321954546e7fc815d8e80df44'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 15261440
  to: 15261440
  has: 7a2f943989f0978f43ac4cfa64b130447c45c618
  says: a RoleGranted event of the creation block names 0x7a2f…c618
  for:
  - evidence-2
- id: admin-role
  call: '0xcb55d0d230f0ba0321954546e7fc815d8e80df44'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe32b1f2a7463a6ec37c0c37a196e00d0872da4a394384c61ec297e22a8ee6077'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the checker role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - what
- id: admin-has
  call: '0xcb55d0d230f0ba0321954546e7fc815d8e80df44'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xbe33bb2438bb31c56c87d8414b88b6d27b57b399'
  is: true
  says: 0xbe33…b399 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-live
  nonce: '0xbe33bb2438bb31c56c87d8414b88b6d27b57b399'
  min: 1
  says: the role admin has sent transactions
  for:
  - notes
- id: grant
  call: '0xcb55d0d230f0ba0321954546e7fc815d8e80df44'
  data: '0x2f2ff15de32b1f2a7463a6ec37c0c37a196e00d0872da4a394384c61ec297e22a8ee6077000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xbe33bb2438bb31c56c87d8414b88b6d27b57b399'
  is: 0x
  says: grantRole(CHECKER_ROLE, a new key) from the role admin succeeds at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: grant-other
  call: '0xcb55d0d230f0ba0321954546e7fc815d8e80df44'
  data: '0x2f2ff15de32b1f2a7463a6ec37c0c37a196e00d0872da4a394384c61ec297e22a8ee6077000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x7a2f943989f0978f43ac4cfa64b130447c45c618'
  reverts_with: is missing role
  says: grantRole from an account without the admin role reverts
  for:
  - notes
- id: revoke
  call: '0xcb55d0d230f0ba0321954546e7fc815d8e80df44'
  data: '0xd547741fe32b1f2a7463a6ec37c0c37a196e00d0872da4a394384c61ec297e22a8ee60770000000000000000000000007a2f943989f0978f43ac4cfa64b130447c45c618'
  from: '0xbe33bb2438bb31c56c87d8414b88b6d27b57b399'
  is: 0x
  says: revokeRole(CHECKER_ROLE, the current checker) from the role admin succeeds at the block
  for:
  - evidence-3
- id: paused
  call: '0xcb55d0d230f0ba0321954546e7fc815d8e80df44'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
- id: supply
  call: '0xcb55d0d230f0ba0321954546e7fc815d8e80df44'
  fn: totalSupply()(uint256)
  is: 61
  says: 61 tokens are minted at the block
  for:
  - evidence-3
- id: maxsupply
  call: '0xcb55d0d230f0ba0321954546e7fc815d8e80df44'
  fn: maxSupply()(uint256)
  is: 8888
  says: the supply cap is 8,888
  for:
  - evidence-3
- id: minter-admin
  call: '0xcb55d0d230f0ba0321954546e7fc815d8e80df44'
  data: '0x600d89f8000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0xbe33bb2438bb31c56c87d8414b88b6d27b57b399'
  is: 0x
  says: mintForAddress from the admin, which holds MINTER_ROLE, mints without a signature
  for:
  - notes
- id: minter-other
  call: '0xcb55d0d230f0ba0321954546e7fc815d8e80df44'
  data: '0x600d89f8000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7a2f943989f0978f43ac4cfa64b130447c45c618'
  reverts_with: is missing role 0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6
  says: mintForAddress from an account without MINTER_ROLE reverts
  for:
  - notes
- id: wl-off
  call: '0xcb55d0d230f0ba0321954546e7fc815d8e80df44'
  fn: whitelistMintEnabled()(bool)
  is: false
  says: the whitelist mint is off at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cb55d0d2, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-178, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Krazy Kong (unverified implementation 0x5788...): the public mint recovers an ECDSA signer and requires
    it to hold the checker role (0x7a2f...c618, no code); the live role admin grants the role to a new key with
    grantRole, simulated at the block. PQ-17 INFORMATIONAL, covered, so no unfixed; ordinary buyers cannot mint
    without a signature. Refuter agreed; no correction by the reader.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed mint returns hasRole(CHECKER_ROLE, recovered signer) with no 1271 path (checker-fn, recover, no1271); the live role admin grants and revokes the role by direct call (grant, revoke, admin-live)"
  claims: "ddc76e330874e2e196f729c941701fa8e5cf20e778595238d4b9fa530afee89b"
related: []
---

## What happens

Krazy Kong's public mint requires a signature from an account holding the checker role, recovered with ECDSA. If that account moves to real code, signed mints fail until the role admin grants the role to another key; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation code](https://etherscan.io/address/0x57880950477542ebabdea439423e87cda9b9f8ed#code) recovers the signer with ECDSA and requires the checker role; it has no ERC-1271 path.
- The [creation transaction](https://etherscan.io/tx/0xa715345d1f8d5d74328663822554692ce7edbb87e268ebe388285ed87efd1631) grants the checker role to 0x7a2f…c618, an account without code that still holds it.
- The [contract](https://etherscan.io/address/0xcb55d0d230f0ba0321954546e7fc815d8e80df44) is not paused and has minted 61 of 8,888; its role admin 0xbe33…b399 can grant and revoke the checker role.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0x5788…f8ed, read from its disassembly. The signed mint (selector 0x534de557) checks pause, amount and supply, then calls an internal check at 0x2b1f: it hashes the mint data with the caller, chain id and contract address, applies the Ethereum signed-message prefix, recovers the signer through the ecrecover precompile with all remaining gas (0x4711-0x4728), and returns hasRole(CHECKER_ROLE, signer), read from the AccessControl roles mapping at slot 0xc9 (0x1a29). If it is false the mint reverts with "Invalid signature of checker" (0x1660). The checker role's admin role is DEFAULT_ADMIN_ROLE, held by 0xbe33…b399, an account without code that has sent 11 transactions; grantRole and revokeRole from it succeed at the block, and fail from other accounts. Under EIP-8151 a checker account with real code recovers nothing, so signed mints revert until the admin grants the role to another key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a checker with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation code.
- Ruled out: a fixed gas amount to the precompile: the staticcall at 0x4726 passes GAS, all remaining gas, so this is not a fixed-gas issue.
- Ruled out: a signature-free path for buyers: mintForAddress mints directly, but it requires MINTER_ROLE (a call from the checker reverts with the missing-role message; from the admin it succeeds), so the team can still mint, buyers cannot.
- Ruled out: the whitelist mint (selector 0x5684812b) uses the same checker check, and whitelistMintEnabled() is false at the block.
- Ruled out: the earlier note's not-covered (third-party) reading: the key is a role that the live admin replaces by a direct grantRole call, which the amended text counts as covered.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
