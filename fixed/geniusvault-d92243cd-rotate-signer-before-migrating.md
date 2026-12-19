---
id: geniusvault-d92243cd-rotate-signer-before-migrating
format: 2
title: Genius vault order refunds stop if an orchestrator key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an orchestrator moves to real code; the admin can then grant the role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd92243cd4a97cc71e4b8b447d7ad243ebdb31fc0'
  name: GeniusVault
  code: verified
  code_url: https://etherscan.io/address/0x868868e0372081fc3697d321ed81f4acc4344ef7#code
  proxy_of: '0x868868e0372081fc3697d321ed81f4acc4344ef7'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 114
  whose: users
  basis: held
activity: {}
impact: liveness
action: Grant the orchestrator role to a new key and revoke the old one before moving an orchestrator's account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x868868e0372081fc3697d321ed81f4acc4344ef7'
  file: src/GeniusVaultCore.sol
  lines:
  - 573
  - 574
  has: if (!hasRole(ORCHESTRATOR_ROLE, recoveredSigner))
  says: the recovered signer must hold the orchestrator role
  for:
  - evidence-1
  - justification
  - what
- id: refund
  source: '0x868868e0372081fc3697d321ed81f4acc4344ef7'
  file: src/GeniusVaultCore.sol
  lines:
  - 228
  - 235
  has: bytes32ToAddress(order.trader)
  says: after the signature check revertOrder sends the refund to the order's trader
  for:
  - evidence-1
  - what
  - whose
- id: usdc
  call: '0xd92243cd4a97cc71e4b8b447d7ad243ebdb31fc0'
  fn: STABLECOIN()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the vault's stablecoin is USDC
  for:
  - what
- id: grant
  source: '0x868868e0372081fc3697d321ed81f4acc4344ef7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin grants a role
  for:
  - action
  - justification
- id: revoke
  source: '0x868868e0372081fc3697d321ed81f4acc4344ef7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 158
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin revokes a role
  for:
  - action
- id: roleadmin
  call: '0xd92243cd4a97cc71e4b8b447d7ad243ebdb31fc0'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe098e2e7d2d4d3ca0e3877ceaaf3cdfbd47483f6699688ad12b1d6732deef10b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the orchestrator role's admin role is the default admin role
  for:
  - notes
- id: admin
  call: '0xd92243cd4a97cc71e4b8b447d7ad243ebdb31fc0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb3dff85e6d173db754ef2e617713dcab2a37e7c3'
  is: 'true'
  says: 0xb3dff85e holds the default admin role at the block
  for:
  - action
  - justification
- id: orch1
  call: '0xd92243cd4a97cc71e4b8b447d7ad243ebdb31fc0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe098e2e7d2d4d3ca0e3877ceaaf3cdfbd47483f6699688ad12b1d6732deef10b'
  - '0x1b58dd4de6b7b3066d614905f5c8fea9c81a1439'
  is: 'true'
  says: 0x1b58dd4d holds the orchestrator role
  for:
  - notes
- id: orch2
  call: '0xd92243cd4a97cc71e4b8b447d7ad243ebdb31fc0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe098e2e7d2d4d3ca0e3877ceaaf3cdfbd47483f6699688ad12b1d6732deef10b'
  - '0x4102b4144e9efb8cb0d7dc4a3fd8e65e4a8b8fd0'
  is: 'true'
  says: 0x4102b414 holds the orchestrator role
  for:
  - notes
- id: notpaused
  call: '0xd92243cd4a97cc71e4b8b447d7ad243ebdb31fc0'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d92243cd-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: revertOrder (GeniusVaultCore.sol 214-243) hashes the order, requires status Created, then _verifyOrchestratorSignature
    (569-576) recovers the signer with OpenZeppelin ECDSA (ecrecover with all gas) and requires ORCHESTRATOR_ROLE;
    it then sends amountIn - fee in USDC to the trader. The role''s admin is DEFAULT_ADMIN_ROLE, held at the block
    by 0xb3dff85e (an account without code), which can grantRole/revokeRole. Two addresses granted the orchestrator
    role at deployment still hold it: 0x1b58dd4d and 0x4102b414. INFORMATIONAL PQ-17 (was LOW), as the author found
    and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed and true: revertOrder (lines 214-243) recovers the signer with ECDSA, requires ORCHESTRATOR_ROLE with no ERC-1271 path, and pays USDC to the trader; the default admin 0xb3dff85e holds the role's admin and can grant and revoke it. A PQ-17 INFORMATIONAL migration notice with liveness impact and a rotate-the-key action follows the rules."
  claims: "704aef2071b783bafdafd254a912c8e2f799423a04b867df530c45b25bfbc3fd"
related: []
---

## What happens

This USDC vault refunds a trader's open order when anyone submits a signature from an address holding the orchestrator role. An orchestrator whose account moves to real code stops signing valid refunds; an EIP-7702 delegation keeps working.

## Evidence

- [revertOrder](https://etherscan.io/address/0x868868e0372081fc3697d321ed81f4acc4344ef7#code) recovers the signer with ECDSA and requires the orchestrator role, then pays the trader.

## Reviewer notes

### Mechanism

revertOrder (GeniusVaultCore.sol 214-243) hashes the order, requires status Created, then _verifyOrchestratorSignature (569-576) recovers the signer with OpenZeppelin ECDSA (ecrecover with all gas) and requires ORCHESTRATOR_ROLE; it then sends amountIn - fee in USDC to the trader. The role's admin is DEFAULT_ADMIN_ROLE, held at the block by 0xb3dff85e (an account without code), which can grantRole/revokeRole. Two addresses granted the orchestrator role at deployment still hold it: 0x1b58dd4d and 0x4102b414.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an orchestrator with code: _verifyOrchestratorSignature has none (lines 569-576).
- Ruled out: a direct refund call by the orchestrator: no other function sets an order to Reverted (only line 230).
- Ruled out: a fixed gas: ECDSA.recover uses ecrecover with all gas.
- Ruled out: a paused vault: paused() is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
