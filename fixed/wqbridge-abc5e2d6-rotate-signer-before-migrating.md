---
id: wqbridge-abc5e2d6-rotate-signer-before-migrating
format: 2
title: WorkQuest bridge validator must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the validator's account moves to real code; an admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabc5e2d6cedbf0fa1c14d9682a802e94e41c785f'
  name: WQBridge
  code: verified
  code_url: https://etherscan.io/address/0x888aa80edc3d8642ba54277ec5d3bf6b5fe75181#code
  proxy_of: '0x888aa80edc3d8642ba54277ec5d3bf6b5fe75181'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the validator role to a new key and revoke the old one before the validator's account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x888aa80edc3d8642ba54277ec5d3bf6b5fe75181'
  file: contracts/WQBridge.sol
  lines:
  - 257
  - 263
  has: message.toEthSignedMessageHash().recover(v, r, s)
  says: redeem recovers the signer with ECDSA and requires it to hold VALIDATOR_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: poolpay
  source: '0x888aa80edc3d8642ba54277ec5d3bf6b5fe75181'
  file: contracts/WQBridge.sol
  lines:
  - 266
  - 271
  has: WQBridgePool(pool).transfer(
  says: a redeemed lockable token is paid out of the pool
  for:
  - what
- id: roleadmin
  source: '0x888aa80edc3d8642ba54277ec5d3bf6b5fe75181'
  file: contracts/WQBridge.sol
  line: 134
  has: _setRoleAdmin(VALIDATOR_ROLE, ADMIN_ROLE);
  says: ADMIN_ROLE administers VALIDATOR_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant
  source: '0x888aa80edc3d8642ba54277ec5d3bf6b5fe75181'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 150
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can grant it
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0x888aa80edc3d8642ba54277ec5d3bf6b5fe75181'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 165
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke it
  for:
  - action
- id: validator
  call: '0xabc5e2d6cedbf0fa1c14d9682a802e94e41c785f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0xb9ea1604ba5356cbfee47bf09c3c4665ae8665e0'
  is: true
  says: 0xb9ea1604 holds VALIDATOR_ROLE at the block
  for:
  - evidence-2
- id: valcode
  code: '0xb9ea1604ba5356cbfee47bf09c3c4665ae8665e0'
  is: empty
  says: the validator is an account without code
  for:
  - evidence-2
- id: admin
  call: '0xabc5e2d6cedbf0fa1c14d9682a802e94e41c785f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xd42758ddd2ef450fa5aa84b2118dccf4d6b49b92'
  is: true
  says: 0xd42758dd holds ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0xd42758ddd2ef450fa5aa84b2118dccf4d6b49b92'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
- id: adminnonce
  nonce: '0xd42758ddd2ef450fa5aa84b2118dccf4d6b49b92'
  min: 7
  says: the admin has sent transactions
  for:
  - notes
- id: pool
  call: '0xabc5e2d6cedbf0fa1c14d9682a802e94e41c785f'
  fn: pool()(address)
  is: '0xe89508d74579a06a65b907c91f697cf4f8d9fac7'
  says: the pool the bridge pays from
  for:
  - evidence-3
  - what
- id: bridgerole
  call: '0xe89508d74579a06a65b907c91f697cf4f8d9fac7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f'
  - '0xabc5e2d6cedbf0fa1c14d9682a802e94e41c785f'
  is: true
  says: the bridge holds the pool's BRIDGE_ROLE
  for:
  - what
- id: wqt
  call: '0x06677dc4fe12d3ba3c7ccfd0df8cd45e4d4095bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe89508d74579a06a65b907c91f697cf4f8d9fac7'
  is: '25137957832330771141308511'
  says: the pool holds about 25.1 million WQT (18 decimals)
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe89508d74579a06a65b907c91f697cf4f8d9fac7'
  is: '13400000'
  says: the pool holds 13.4 USDT
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe89508d74579a06a65b907c91f697cf4f8d9fac7'
  is: '6000000'
  says: the pool holds 6 USDC
  for:
  - evidence-3
- id: paused
  call: '0xabc5e2d6cedbf0fa1c14d9682a802e94e41c785f'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-abc5e2d6, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: the WorkQuest bridge pays a redeem only on a plain ECDSA signature from
    a validator-role key (no ERC-1271); an admin can grant the role to a new key.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem requires a VALIDATOR_ROLE ECDSA signer (WQBridge.sol:257-263); ADMIN_ROLE (line 134) held by a live EOA can rotate it; chains, tokens enabled and unpaused at block"
  claims: "73278a3615bb9d3715e07e600984a222eff65412bc45745a088d2d979bb9a93c"
related: []
---

## What happens

This bridge pays out a transfer from its pool when an address holding the validator role signs it with ECDSA. A validator whose account moves to real code can no longer sign payouts; an admin can grant the role to a new key. An EIP-7702 delegation keeps working.

## Evidence

- [redeem](https://etherscan.io/address/0x888aa80edc3d8642ba54277ec5d3bf6b5fe75181#code) recovers the signer from (v, r, s) with ECDSA and requires it to hold the validator role.
- The [validator](https://etherscan.io/address/0xb9ea1604ba5356cbfee47bf09c3c4665ae8665e0) and the [admin](https://etherscan.io/address/0xd42758ddd2ef450fa5aa84b2118dccf4d6b49b92) that can replace it are accounts without code.
- The [pool](https://etherscan.io/address/0xe89508d74579a06a65b907c91f697cf4f8d9fac7) it pays from holds about 25.1 million WQT, 13.4 USDT and 6 USDC; the bridge is not paused.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy running WQBridge (implementation 0x888aa80e). redeem (WQBridge.sol, lines 224-288) hashes the transfer, recovers the signer of its eth-signed hash from (v, r, s) with OpenZeppelin ECDSA (line 260) and requires hasRole(VALIDATOR_ROLE, signer). On a match it marks the swap redeemed and, for lockable tokens (WQT, USDT and USDC are enabled as lockable at the block), calls the pool's transfer, which the bridge may call because it holds the pool's BRIDGE_ROLE. VALIDATOR_ROLE's admin role is ADMIN_ROLE (line 134), so an ADMIN_ROLE holder replaces the validator with grantRole and revokeRole. Under EIP-8151 a validator whose account has real code recovers nothing, recover reverts, and redeem fails for its signatures; there is no ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: redeem only calls ECDSA recover with (v, r, s) (line 260).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ECDSA library, which forwards all gas to the precompile.
- Ruled out: a dormant path: paused() is false, chains 1, 2 and 3 are enabled, and WQT, USDT and USDC are enabled at the block.
- Ruled out: an admin that cannot act: 0xd42758dd holds DEFAULT_ADMIN_ROLE, ADMIN_ROLE and UPGRADER_ROLE at the block, is an account without code and has sent 7 transactions; the deployer 0xca11087b no longer holds these roles.
- Ruled out: a signature already held by another party that migration voids: a user who has locked funds on another chain needs a validator signature, but an admin can grant the role to a new key that signs again, so nothing is lost; a notice, not a rated finding.
- Ruled out: other validator holders: RoleGranted logs were read only in the creation window and the 60,000 blocks after it (the node limits log reads to 2,000 blocks); the card says 'an address holding the validator role' and claims no full list.
- Ruled out: another exit: the card does not call the signed path the only exit. The pool is a separate proxy whose running code was not read here, so what its admin can move without a signature is left out of the card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
