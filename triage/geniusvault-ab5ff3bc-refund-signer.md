---
id: geniusvault-ab5ff3bc-refund-signer
format: 2
title: "One forged key refunds paid orders out of this vault again"
status: candidate
severity: LOW
justification: "A forged refund pays an order a second time; the admin can take the role from the keys that sign."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xab5ff3bc7343cca575ae0e94b79377182364458d"
  name: "GeniusVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xab5ff3bc7343cca575ae0e94b79377182364458d#code
  proxy_of: "0x6d97fa2f822098794767ac84d28f57b94b7a25dc"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 10925
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Take the orchestrator role from the plain keys and give it to an account that checks post-quantum signatures."
evidence_level: executed
checks:
- id: recover
  source: '0x6d97fa2f822098794767ac84d28f57b94b7a25dc'
  file: src/GeniusVaultCore.sol
  line: 575
  has: address recoveredSigner = messageHash.recover(signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: role
  source: '0x6d97fa2f822098794767ac84d28f57b94b7a25dc'
  file: src/GeniusVaultCore.sol
  line: 576
  has: if (!hasRole(ORCHESTRATOR_ROLE, recoveredSigner)) {
  says: the recovered address must hold the orchestrator role
  for:
  - evidence-1
  - what
  - justification
- id: revert
  source: '0x6d97fa2f822098794767ac84d28f57b94b7a25dc'
  file: src/GeniusVaultCore.sol
  lines:
  - 229
  - 238
  has: _verifyOrchestratorSignature(orderDigest, orchestratorSig);
  says: revertOrder checks the orchestrator's signature before refunding the trader
  for:
  - evidence-1
  - what
- id: grant
  source: '0x6d97fa2f822098794767ac84d28f57b94b7a25dc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  lines:
  - 143
  - 159
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role admin can grant and revoke a role
  for:
  - justification
  - action
- id: admin
  call: '0xab5ff3bc7343cca575ae0e94b79377182364458d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa91e2c32e46f4fd87be2ba3de5594e052d22cfb6'
  is: true
  says: this account holds the default admin role
  for:
  - justification
  - action
- id: role-admin
  call: '0xab5ff3bc7343cca575ae0e94b79377182364458d'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe098e2e7d2d4d3ca0e3877ceaaf3cdfbd47483f6699688ad12b1d6732deef10b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the orchestrator role is administered by the default admin role
  for:
  - justification
  - action
- id: orch
  call: '0xab5ff3bc7343cca575ae0e94b79377182364458d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe098e2e7d2d4d3ca0e3877ceaaf3cdfbd47483f6699688ad12b1d6732deef10b'
  - '0xc80ed50921e086d8323f0349bd56df2c228c62d5'
  is: true
  says: this account holds the orchestrator role
  for:
  - what
- id: orch-code
  code: '0xc80ed50921e086d8323f0349bd56df2c228c62d5'
  is: empty
  says: that orchestrator account has no code
  for:
  - what
- id: still-created
  source: "0x6d97fa2f822098794767ac84d28f57b94b7a25dc"
  file: GeniusVaultCore.sol
  line: 221
  has: "if (orderStatus[orderHash_] != OrderStatus.Created)"
  says: "only the state kept here is checked"
  for: [evidence-1, what, justification]
- id: available
  call: "0xab5ff3bc7343cca575ae0e94b79377182364458d"
  fn: availableAssets()(uint256)
  is: 7021977367
  says: "what refunds can take, 6 decimals"
  for: [evidence-3]
- id: real-order
  tx: "0x46f3fa4ada77073a13a84337f5a96e7c02f1704f4c836e5e3187ae9c672bfbc3"
  to: "0xab5ff3bc7343cca575ae0e94b79377182364458d"
  ok: true
  says: "the order the run refunds was placed in this transaction"
  for: [evidence-2]
- id: held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xab5ff3bc7343cca575ae0e94b79377182364458d"]
  is: 10927490786
  says: "the contract's USDC, 6 decimals"
  for: [evidence-3, notes]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b620001e4620000775f395f5f620001e45f5f73ab5ff3bc7343cca575ae0e94b79377182364458d5af16200003b573d5f5f3e3d5ffd5b620000246200025b5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000072573d5f5f3e3d5ffd5b60205ff357cc65dd0b0db6a71ae241caea0ad170a4a989eaf2406d3dca2765fd658ae37cd1a8fdd4000000000000000000000000d47f73a9bee34c37873f7bcb43f16d657b1d57c0000000000000000000000000d47f73a9bee34c37873f7bcb43f16d657b1d57c0000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000af88d065e77c8cc2239327c5edb3a432268e5831000000000000000000000000000000000000000000000000000000000015495900000000000000000000000000000000000000000000000000000000001396830000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000a4b1000000000000000000000000000000000000000000000000000000000001ad5100000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041836c614b6de5d9b926e1a5634550669d151b493dcc0be7afc24293aa963dba7f2da9b56805875abb3ff44c646504f1341b4e5e26937a61387dff7e7dc091b7261b0000000000000000000000000000000000000000000000000000000000000070a08231000000000000000000000000d47f73a9bee34c37873f7bcb43f16d657b1d57c0"
    "0xab5ff3bc7343cca575ae0e94b79377182364458d":
      stateDiff:
        "0x6d481a70430ae918ea82f3435254fb4bce3f0473318079ae7c55464a8b0f9df4": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000139c08"
  says: "with a test key as orchestrator, its signature refunds a past order out of the vault"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b620001e4620000775f395f5f620001e45f5f73ab5ff3bc7343cca575ae0e94b79377182364458d5af16200003b573d5f5f3e3d5ffd5b620000246200025b5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000072573d5f5f3e3d5ffd5b60205ff357cc65dd0b0db6a71ae241caea0ad170a4a989eaf2406d3dca2765fd658ae37cd1a8fdd4000000000000000000000000d47f73a9bee34c37873f7bcb43f16d657b1d57c0000000000000000000000000d47f73a9bee34c37873f7bcb43f16d657b1d57c0000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000af88d065e77c8cc2239327c5edb3a432268e5831000000000000000000000000000000000000000000000000000000000015495900000000000000000000000000000000000000000000000000000000001396830000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000a4b1000000000000000000000000000000000000000000000000000000000001ad510000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000004131fb7fbf16e2a743d2c0830e670ba294023bf2ee1bb189e39ae8f3023ede504424de5d53014f46330833dd4975853301eaf5cdc3e2c5303ecca0577e5b0f1dcd1b0000000000000000000000000000000000000000000000000000000000000070a08231000000000000000000000000d47f73a9bee34c37873f7bcb43f16d657b1d57c0"
    "0xab5ff3bc7343cca575ae0e94b79377182364458d":
      stateDiff:
        "0x6d481a70430ae918ea82f3435254fb4bce3f0473318079ae7c55464a8b0f9df4": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "the same call signed by a key the contract does not trust is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b620001e4620000775f395f5f620001e45f5f73ab5ff3bc7343cca575ae0e94b79377182364458d5af16200003b573d5f5f3e3d5ffd5b620000246200025b5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000072573d5f5f3e3d5ffd5b60205ff357cc65dd0b0db6a71ae241caea0ad170a4a989eaf2406d3dca2765fd658ae37cd1a8fdd4000000000000000000000000d47f73a9bee34c37873f7bcb43f16d657b1d57c0000000000000000000000000d47f73a9bee34c37873f7bcb43f16d657b1d57c0000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000af88d065e77c8cc2239327c5edb3a432268e5831000000000000000000000000000000000000000000000000000000000015495900000000000000000000000000000000000000000000000000000000001396830000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000a4b1000000000000000000000000000000000000000000000000000000000001ad5100000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041836c614b6de5d9b926e1a5634550669d151b493dcc0be7afc24293aa963dba7f2da9b56805875abb3ff44c646504f1341b4e5e26937a61387dff7e7dc091b7261b0000000000000000000000000000000000000000000000000000000000000070a08231000000000000000000000000d47f73a9bee34c37873f7bcb43f16d657b1d57c0"
  reverts: true
  says: "without the test key in the signer's place, the same call is refused"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related: [geniusvault-ab5ff3bc-rotate-signer-before-migrating]
---

## What happens

This vault takes an order's USDC here and the order is paid out on another chain. A refund needs one orchestrator key's ECDSA signature. The vault never learns that an order was paid, so a quantum attacker can refund its own paid orders.

## Evidence

- [revertOrder](https://etherscan.io/address/0x6d97fa2f822098794767ac84d28f57b94b7a25dc#code) refunds any order still marked created once the recovered address holds the orchestrator role.
- In a simulation, a test key as orchestrator refunds a real order from January 2026 out of [the vault](https://etherscan.io/address/0xab5ff3bc7343cca575ae0e94b79377182364458d); another key is refused.
- [The vault](https://etherscan.io/address/0xab5ff3bc7343cca575ae0e94b79377182364458d#code) holds 10,927 USDC, of which 7,021 can be paid out. An attacker repeats this with new orders of its own until that is gone.

## Reviewer notes

### Mechanism

revertOrder (GeniusVaultCore.sol 216) hashes the order, requires its state to be created (221), recovers the signer (575) and pays the trader the amount less the fee. fillOrder runs on the other chain and changes nothing here, so 75 past orders still read as created. The attacker places an order, waits until it is paid elsewhere, and signs its refund.

Twelve accounts got the orchestrator role; the admin can revoke each (143) and grant it to a contract, which then calls the functions that need the role itself. Stakers can still withdraw: one operator's settings, LOW. The admin can also upgrade the vault.

### Checks

- eth_getCode at block 26,732,540: 130 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x6d97fa2f822098794767ac84d28f57b94b7a25dc
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,732,540: no answer
- the verified source of 0x6d97fa2f822098794767ac84d28f57b94b7a25dc can upgrade: _authorizeUpgrade in GeniusVaultCore does not always revert
- Etherscan for 0xab5ff3bc7343cca575ae0e94b79377182364458d: verified, name ERC1967Proxy
- Sourcify for 0x6d97fa2f822098794767ac84d28f57b94b7a25dc: verified, name GeniusVault
- value at block 26,732,540: 0.00 ETH + 1 priced token = $10,925

### Questions

Whose money is this? The chain does not name an owner. If it is not the signer's own, it is a mix of stakes and order money; how much is whose? The rating does not depend on it.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
