---
id: contract-1dd0c7cb-signer-key
format: 2
title: "Enjin bridge releases ENJ and items on one manager's ECDSA key"
status: candidate
severity: MEDIUM
justification: "One forged manager key releases what the bridge holds; the proxy can be upgraded."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1dd0c7cbf5b420648fe37edcdc64cbe30842e3b2"
  name:
  project:
  label:
  code: "decompiled"
  code_url: "code/0x0c31d06242074c64ddf2925323b9a75ecf6b37a68c2694aa7599cc6912dbf280.sol"
  proxy_of: "0x5d4f0193f5adf132c371c541753d89c077b3f199"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7944d6b3b7683296a1e53bde91797796abb31588"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum manager signatures."
evidence_level: bytecode
checks:
- id: "ecrec"
  bytecode: "0x5d4f0193f5adf132c371c541753d89c077b3f199"
  has: "601f1981019281900390910190855afa158015"
  says: "the implementation calls the ecrecover precompile (address 1) with all remaining gas"
  for:
  - evidence-1
  - what
- id: "invsig"
  bytecode: "0x5d4f0193f5adf132c371c541753d89c077b3f199"
  has: "4272696467654d616e616765723a20696e76616c6964207369676e6174757265"
  says: "the code rejects a recovered signer with 'BridgeManager: invalid signature'"
  for:
  - evidence-1
  - what
- id: "siglen"
  bytecode: "0x5d4f0193f5adf132c371c541753d89c077b3f199"
  has: "4272696467654d616e616765723a20696e76616c6964207369676e6174757265206c656e677468"
  says: "the code requires a single signature of fixed length ('BridgeManager: invalid signature length')"
  for:
  - evidence-1
- id: "propose"
  bytecode: "0x5d4f0193f5adf132c371c541753d89c077b3f199"
  has: "70726f706f73654272696467654d616e61676572206973206e6f7420617070726f766564"
  says: "proposing a new manager needs approval ('proposeBridgeManager is not approved')"
  for:
  - evidence-2
  - justification
  - action
- id: "remove"
  bytecode: "0x5d4f0193f5adf132c371c541753d89c077b3f199"
  has: "72656d6f76654272696467654d616e61676572206973206e6f7420617070726f766564"
  says: "removing a manager needs approval ('removeBridgeManager is not approved')"
  for:
  - evidence-2
- id: "mgrcount"
  storage: "0x1dd0c7cbf5b420648fe37edcdc64cbe30842e3b2"
  slot: "0x2"
  is: 3
  says: "three managers are registered"
  for:
  - what
- id: "enabled"
  call: "0x1dd0c7cbf5b420648fe37edcdc64cbe30842e3b2"
  fn: "enabled()(bool)"
  is: false
  says: "the bridge is disabled at the block"
  for:
  - what
- id: "onlymgr"
  bytecode: "0x5d4f0193f5adf132c371c541753d89c077b3f199"
  has: "4272696467654d616e616765723a206f6e6c79206d616e61676572"
  says: "manager functions check the caller with 'BridgeManager: only manager'"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-1dd0c7cb-rotate-signer-before-migrating
---

## What happens

This Enjin bridge releases ENJ and game items when one of its three managers has signed the release with ECDSA. A quantum attacker who derives any one manager's key can take what the bridge holds. Releases stay open though the bridge is switched off.

## Evidence

- [The bridge code](https://etherscan.io/address/0x5d4f0193f5adf132c371c541753d89c077b3f199#code) recovers one signature with ecrecover, rejects non-managers.
- [Managers](https://etherscan.io/address/0x5d4f0193f5adf132c371c541753d89c077b3f199#code) add and remove managers through approvals given by direct calls.

## Reviewer notes

### Mechanism

Proxy to unverified code 0x5d4f0193 (read from the decompiler). The signed releases (0x5fcf462e pays ENJ, token at slot 0x3f; 0x6de2b0c3 and 0x3c3aa281 send ERC-1155 items, slot 0x73) refuse a transfer processed twice, take one 65-byte signature, recover it with ecrecover (all remaining gas) and require a manager (mapping at slot 1), else 'BridgeManager: invalid signature'. They do not test the enabled flag; other signed actions (0x11228f62, 0x12ffd09f, 0x30be741c, ...) do. Manager-only direct calls: setEnabled(bool); 0x67ce2157 and 0x54bc3cb1 record approvals; proposeBridgeManager (2 approvals) then acceptBridgeManager adds a manager; removeBridgeManager (2 approvals, more than 2 managers) removes one. At the block: enabled() false, three EOA managers (count at slot 2), transfer nonce 7,474. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,581 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x5d4f0193f5adf132c371c541753d89c077b3f199
- EIP-1967 admin slot at block 26,700,000: 0x7944d6b3b7683296a1e53bde91797796abb31588
- Sourcify for 0x1dd0c7cbf5b420648fe37edcdc64cbe30842e3b2: verified, name AdminUpgradeabilityProxy
- Sourcify and Etherscan for 0x5d4f0193f5adf132c371c541753d89c077b3f199: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
