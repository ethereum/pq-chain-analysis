---
id: wqbridge-abc5e2d6-signer-key
format: 2
title: "WorkQuest bridge pays redeems on one validator's forgeable signature"
status: candidate
severity: MEDIUM
justification: "One forged key empties the pool; the admin can upgrade the bridge or revoke the role."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xabc5e2d6cedbf0fa1c14d9682a802e94e41c785f"
  name: "WQBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xabc5e2d6cedbf0fa1c14d9682a802e94e41c785f#code
  proxy_of: "0x888aa80edc3d8642ba54277ec5d3bf6b5fe75181"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum validator signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x888aa80edc3d8642ba54277ec5d3bf6b5fe75181"
  file: "contracts/WQBridge.sol"
  lines: [257, 263]
  has: "message.toEthSignedMessageHash().recover(v, r, s)"
  says: "redeem recovers the signer with ECDSA and requires it to hold VALIDATOR_ROLE"
  for: [evidence-1, what, justification, action]
- id: "poolpay"
  source: "0x888aa80edc3d8642ba54277ec5d3bf6b5fe75181"
  file: "contracts/WQBridge.sol"
  lines: [266, 271]
  has: "WQBridgePool(pool).transfer("
  says: "a redeemed lockable token is paid out of the pool"
  for: [what]
- id: "roleadmin"
  source: "0x888aa80edc3d8642ba54277ec5d3bf6b5fe75181"
  file: "contracts/WQBridge.sol"
  line: 134
  has: "_setRoleAdmin(VALIDATOR_ROLE, ADMIN_ROLE);"
  says: "ADMIN_ROLE administers VALIDATOR_ROLE"
  for: [what]
- id: "grant"
  source: "0x888aa80edc3d8642ba54277ec5d3bf6b5fe75181"
  file: "@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol"
  line: 150
  has: "function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))"
  says: "the role's admin can grant it"
  for: [what]
- id: "admin"
  call: "0xabc5e2d6cedbf0fa1c14d9682a802e94e41c785f"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0xd42758ddd2ef450fa5aa84b2118dccf4d6b49b92"]
  is: true
  says: "0xd42758dd holds ADMIN_ROLE at the block"
  for: [what]
- id: "pool"
  call: "0xabc5e2d6cedbf0fa1c14d9682a802e94e41c785f"
  fn: "pool()(address)"
  is: "0xe89508d74579a06a65b907c91f697cf4f8d9fac7"
  says: "the pool the bridge pays from"
  for: [evidence-2, what]
- id: "bridgerole"
  call: "0xe89508d74579a06a65b907c91f697cf4f8d9fac7"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f", "0xabc5e2d6cedbf0fa1c14d9682a802e94e41c785f"]
  is: true
  says: "the bridge holds the pool's BRIDGE_ROLE"
  for: [what]
- id: "wqt"
  call: "0x06677dc4fe12d3ba3c7ccfd0df8cd45e4d4095bf"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe89508d74579a06a65b907c91f697cf4f8d9fac7"]
  is: "25137957832330771141308511"
  says: "the pool holds about 25.1 million WQT (18 decimals)"
  for: [evidence-2]
- id: "usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe89508d74579a06a65b907c91f697cf4f8d9fac7"]
  is: "13400000"
  says: "the pool holds 13.4 USDT"
  for: [evidence-2]
- id: "usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe89508d74579a06a65b907c91f697cf4f8d9fac7"]
  is: "6000000"
  says: "the pool holds 6 USDC"
  for: [evidence-2]
- id: "revoke"
  call: "0xabc5e2d6cedbf0fa1c14d9682a802e94e41c785f"
  data: "0xd547741f21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926000000000000000000000000b9ea1604ba5356cbfee47bf09c3c4665ae8665e0"
  from: "0xd42758ddd2ef450fa5aa84b2118dccf4d6b49b92"
  is: "0x"
  says: "the admin can revoke the validator role"
  for: [justification, action]
- id: "revoke-other"
  call: "0xabc5e2d6cedbf0fa1c14d9682a802e94e41c785f"
  data: "0xd547741f21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926000000000000000000000000b9ea1604ba5356cbfee47bf09c3c4665ae8665e0"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [justification, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- wqbridge-abc5e2d6-rotate-signer-before-migrating
---

## What happens

This bridge pays a redeem out of a pool with 25.1 million WQT, USDT and USDC when an account with its validator role signed it with ECDSA. A quantum attacker who derives that key can sign redeems of the whole pool to itself.

## Evidence

- [redeem](https://etherscan.io/address/0x888aa80edc3d8642ba54277ec5d3bf6b5fe75181#code) recovers the signer from (v, r, s) with ECDSA and requires it to hold the validator role.
- The [pool](https://etherscan.io/address/0xe89508d74579a06a65b907c91f697cf4f8d9fac7) it pays from holds about 25.1 million WQT, 13.4 USDT and 6 USDC; the bridge is not paused.

## Reviewer notes

### Mechanism

redeem (WQBridge.sol 224-288) hashes the transfer, recovers one address from its eth-signed hash with OpenZeppelin ECDSA (260), requires VALIDATOR_ROLE, marks the swap and, for lockable tokens, calls the pool's transfer. ADMIN_ROLE grants and revokes the role. The last redeem was in block 17,788,823. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade; the admin can revoke the validator meanwhile.

### Checks

- eth_getCode at block 26,700,000: 680 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x888aa80edc3d8642ba54277ec5d3bf6b5fe75181
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify for 0xabc5e2d6cedbf0fa1c14d9682a802e94e41c785f: verified, name ERC1967Proxy
- Sourcify for 0x888aa80edc3d8642ba54277ec5d3bf6b5fe75181: verified, name WQBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second validator being needed: one signature is.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
