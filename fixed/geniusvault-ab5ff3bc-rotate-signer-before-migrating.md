---
id: geniusvault-ab5ff3bc-rotate-signer-before-migrating
format: 2
title: 'Genius vault: replace an orchestrator key before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Order refunds need a signature from an orchestrator key; the admin can replace a key that moves to
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab5ff3bc7343cca575ae0e94b79377182364458d'
  name: GeniusVault
  code: verified
  code_url: https://etherscan.io/address/0x6d97fa2f822098794767ac84d28f57b94b7a25dc#code
  proxy_of: '0x6d97fa2f822098794767ac84d28f57b94b7a25dc'
  copies: 2
  family: ce0561acdf04e6f281c4ba65308f1c67
  upgradeable: 'yes'
value:
  usd: 10925
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before an orchestrator account moves to real code, grant the role to another key and revoke the old one.
evidence_level: source
checks:
- id: recover
  source: '0x6d97fa2f822098794767ac84d28f57b94b7a25dc'
  file: src/GeniusVaultCore.sol
  line: 575
  has: address recoveredSigner = messageHash.recover(signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: role
  source: '0x6d97fa2f822098794767ac84d28f57b94b7a25dc'
  file: src/GeniusVaultCore.sol
  line: 576
  has: if (!hasRole(ORCHESTRATOR_ROLE, recoveredSigner)) {
  says: the recovered address must hold the orchestrator role
  for:
  - evidence-2
  - justification
  - what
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
- id: no1271
  bytecode: '0x6d97fa2f822098794767ac84d28f57b94b7a25dc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271-legacy
  bytecode: '0x6d97fa2f822098794767ac84d28f57b94b7a25dc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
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
  - action
  - justification
  - what
- id: admin
  call: '0xab5ff3bc7343cca575ae0e94b79377182364458d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa91e2c32e46f4fd87be2ba3de5594e052d22cfb6'
  is: true
  says: this account holds the default admin role
  for:
  - action
  - justification
  - what
- id: role-admin
  call: '0xab5ff3bc7343cca575ae0e94b79377182364458d'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe098e2e7d2d4d3ca0e3877ceaaf3cdfbd47483f6699688ad12b1d6732deef10b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the orchestrator role is administered by the default admin role
  for:
  - action
  - justification
  - what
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
- id: bal-now
  call: '0xab5ff3bc7343cca575ae0e94b79377182364458d'
  fn: stablecoinBalance()(uint256)
  is: '10927490786'
  says: USDC held at the block
  for:
  - what
- id: bal-old
  call: '0xab5ff3bc7343cca575ae0e94b79377182364458d'
  fn: stablecoinBalance()(uint256)
  at: 25400000
  is: '10927490786'
  says: same USDC held 1.04 million blocks earlier
  for:
  - what
- id: staked-now
  call: '0xab5ff3bc7343cca575ae0e94b79377182364458d'
  fn: totalStakedAssets()(uint256)
  is: '15622053675'
  says: staked total at the block
  for:
  - what
- id: staked-old
  call: '0xab5ff3bc7343cca575ae0e94b79377182364458d'
  fn: totalStakedAssets()(uint256)
  at: 25400000
  is: '15622053675'
  says: same staked total 1.04 million blocks earlier
  for:
  - what
- id: nonce-now
  nonce: '0xc80ed50921e086d8323f0349bd56df2c228c62d5'
  is: 63
  says: orchestrator nonce at the block
  for:
  - what
- id: nonce-old
  nonce: '0xc80ed50921e086d8323f0349bd56df2c228c62d5'
  at: 25400000
  is: 63
  says: 'same nonce 1.04 million blocks earlier: it sent nothing since'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ab5ff3bc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: the card must say the vault has been idle (balance, staked total and orchestrator nonce
    unchanged since block 25.4M; 0 txs in 90 days) and back it with checks (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Genius vault: revertOrder refunds an order only on an orchestrator-role signature, recovered with
    ECDSA and no ERC-1271; the admin Safe grants and revokes the role. The refuter objected that the card did not
    say the vault is idle: I added a sentence with its checks (USDC held, staked total and one orchestrator''s nonce
    unchanged since block 25.4M). whose unestablished. INFORMATIONAL PQ-17.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: ECDSA recover + hasRole(ORCHESTRATOR_ROLE) at GeniusVaultCore.sol:575-576, no 1271, default admin holds role admin, orchestrator is code-less."
  claims: "53cedeb17e0b50eea390bddb4aa2aab8a573edd1be176c6492802861b03f518c"
related: []
---

## What happens

Genius's vault refunds an order when an orchestrator key's signature is submitted. It is recovered with ECDSA only, so a key whose account takes real code stops counting. An EIP-7702 delegation works. The admin can replace keys. Balance, stake and one orchestrator's nonce are unchanged since 25.4M.

## Evidence

- [revertOrder](https://etherscan.io/address/0x6d97fa2f822098794767ac84d28f57b94b7a25dc#code) refunds the trader once the orchestrator's signature checks out.
- [The check](https://etherscan.io/address/0x6d97fa2f822098794767ac84d28f57b94b7a25dc#code) recovers the signer with ECDSA and requires the orchestrator role.

## Reviewer notes

### Mechanism

revertOrder (GeniusVaultCore.sol 216-230) builds a cancel digest and passes the caller-supplied orchestratorSig to _verifyOrchestratorSignature (571-579), which recovers the signer with OpenZeppelin ECDSA.recover and reverts InvalidSignature unless the recovered address holds ORCHESTRATOR_ROLE. There is no ERC-1271 path and no account lookup. Under EIP-8151 an orchestrator whose account holds real code recovers nothing, so no cancel signature of that key is accepted; with no direct revert function for the orchestrator, refunds need a signature from another role holder. grantRole/revokeRole on the role are callable by the role admin (DEFAULT_ADMIN_ROLE), which at the block is a contract account that holds the role. The orchestrator keys I tested at the block (found from the vault's RoleGranted logs on a public explorer, each confirmed with hasRole) are accounts without code; fillOrder uses msg.sender and is unaffected. The vault had no calls in the 90 days before the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: _verifyOrchestratorSignature has none (lines 571-579), and the code holds neither isValidSignature selector.
- Ruled out: a direct call that does the same refund: revertOrder takes only a signature, and fillOrder (orchestrator by msg.sender) is a different act.
- Ruled out: an unused implementation: this address is the proxy in use (EIP-1967 slot names the implementation), holding USDC.
- Ruled out: the vault's 2 copies of this code: the other address is not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
