---
id: contract-1dd0c7cb-signer-key
format: 2
title: "Enjin bridge releases ENJ and items on one manager's ECDSA key"
status: confirmed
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
- id: "enjin"
  bytecode: "0x5d4f0193f5adf132c371c541753d89c077b3f199"
  has: "456e6a696e41737365744272696467653a2063616e6e6f742062652070726f636573736564207477696365"
  says: "the code names itself EnjinAssetBridge in its revert text"
  for:
  - notes
  - what
- id: "mgr1"
  storage: "0x1dd0c7cbf5b420648fe37edcdc64cbe30842e3b2"
  slot: "0xf59bbde00a742103d60550bfe1d1fcd5c35de55475d24a7a4b50028b6712a7b2"
  is: "1"
  says: "0x5f071b5b29bc3bbaa4480c134b4da56cd2d35fbe is manager number 1"
  for:
  - notes
  - what
- id: "mgr2"
  storage: "0x1dd0c7cbf5b420648fe37edcdc64cbe30842e3b2"
  slot: "0x5a173c6d89a70cfaf56e8920343442786f3166f2da9a17acd40446d55d7e0290"
  is: "2"
  says: "0x0c49daa59ac390c7b87027f5fa6bd2ec83bea349 is manager number 2"
  for:
  - notes
  - what
- id: "mgr3"
  storage: "0x1dd0c7cbf5b420648fe37edcdc64cbe30842e3b2"
  slot: "0xf145a024a3fe612ecdc88db70ee687c534c9771f04d958ac5f0255d93e95800f"
  is: "3"
  says: "0x073cc6d7b0fa2da1d112a8963d1917f585214f3f is manager number 3"
  for:
  - notes
  - what
- id: "code1"
  code: "0x5f071b5b29bc3bbaa4480c134b4da56cd2d35fbe"
  is: "empty"
  says: "manager 1 has no code"
  for:
  - notes
  - what
- id: "code2"
  code: "0x0c49daa59ac390c7b87027f5fa6bd2ec83bea349"
  is: "empty"
  says: "manager 2 has no code"
  for:
  - notes
  - what
- id: "code3"
  code: "0x073cc6d7b0fa2da1d112a8963d1917f585214f3f"
  is: "empty"
  says: "manager 3 has no code"
  for:
  - notes
  - what
- id: "enjtwice"
  bytecode: "0x5d4f0193f5adf132c371c541753d89c077b3f199"
  has: "456e6a696e4272696467653a207472616e736665722063616e6e6f742062652070726f636573736564207477696365"
  says: "the code refuses an ENJ transfer 'processed twice', the guard of the signed release"
  for:
  - notes
  - what
- id: "enjslot"
  storage: "0x1dd0c7cbf5b420648fe37edcdc64cbe30842e3b2"
  slot: "0x3f"
  is: "0xf629cbd94d3791c9250152bd8dfbdf380e2a3b9c"
  says: "the bridge's ENJ token is 0xf629cbd9…3b9c (slot 0x3f)"
  for:
  - notes
  - what
- id: "enjbal"
  call: "0xf629cbd94d3791c9250152bd8dfbdf380e2a3b9c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1dd0c7cbf5b420648fe37edcdc64cbe30842e3b2"]
  is: "0"
  says: "the bridge holds no ENJ (the token stored at slot 0x3f)"
  for:
  - notes
  - what
- id: "pa-owner"
  call: "0x7944d6b3b7683296a1e53bde91797796abb31588"
  fn: "owner()(address)"
  is: "0x1952e45D5bD519DC679Cc459C5fD0Ba46305880c"
  says: "the proxy's admin contract is owned by 0x1952e45d"
  for:
  - notes
  - justification
- id: "pa-owner-key"
  code: "0x1952e45d5bd519dc679cc459c5fd0ba46305880c"
  is: "empty"
  says: "that owner is a key account"
  for:
  - notes
  - justification
- id: "pa-owner-live"
  nonce: "0x1952e45d5bd519dc679cc459c5fd0ba46305880c"
  min: 100
  says: "that owner has sent over 100 transactions, so it is live"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Decompiled read: one manager key releases, enabled flag not tested on releases, three manager keys, upgrade owner live; MEDIUM per step 3."
  claims: "d3a41c6c345c0a979194aac32b3ca0a5cb41f1c032e719361ba642cad3a7048e"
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

Proxy to unverified code 0x5d4f0193 (read from the decompiler). The signed releases (0x5fcf462e pays ENJ, token at slot 0x3f; 0x6de2b0c3 and 0x3c3aa281 send ERC-1155 items, slot 0x73) refuse a transfer processed twice, take one 65-byte signature, recover it with ecrecover (all remaining gas) and require a manager (mapping at slot 1), else 'BridgeManager: invalid signature'. They do not test the enabled flag; other signed actions (0x11228f62, 0x12ffd09f, 0x30be741c, ...) do. Manager-only direct calls: setEnabled(bool); 0x67ce2157 and 0x54bc3cb1 record approvals; proposeBridgeManager (2 approvals) then acceptBridgeManager adds a manager; removeBridgeManager (2 approvals, more than 2 managers) removes one. At the block: enabled() false, three EOA managers (count at slot 2), transfer nonce 7,474. Rated MEDIUM (exposure rubric, step 3): a contract upgrade. At the block the three managers are key accounts without code and the bridge holds no ENJ. The proxy admin contract is owned by a live key account, which can upgrade the bridge.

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

- 2026-12-24: confirmed by a second reader: the managers, the enabled flag, the ENJ held and the upgrade owner read at the block; MEDIUM kept (exposure rubric, step 3: an upgrade by the proxy admin's owner).