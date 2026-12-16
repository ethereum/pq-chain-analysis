---
id: verisartmechanic-e66ce764-signed-shortcut-lost
format: 2
title: Signed mints stop working if a minter's account takes real code
status: candidate
severity: INFORMATIONAL
justification: The minter's signed mint path stops if its account takes real code; the minter can still mint directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe66ce7640a5ecf430f7e02d17fc6f224be9aff66'
  name: VerisartMechanic
  project: highlight
  code: verified
  code_url: https://etherscan.io/address/0xa3421eef6c0f9af4cd52478a1c2629db5bba6019#code
  proxy_of: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe637e568e1e12a45528aa4069fe200e4276c8ae5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the minter call mint directly with empty data once its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: contracts/mint/mechanics/VerisartMechanic.sol
  line: 499
  has: return ECDSA.recover(digest, signature);
  says: each signed mint's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-op
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: signed-path
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: contracts/mint/mechanics/VerisartMechanic.sol
  lines:
  - 516
  - 525
  has: minter = _checkSigned(
  says: non-empty data takes the signed path and replaces the minter with the recovered signer
  for:
  - evidence-1
  - what
- id: minter-check
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: contracts/mint/mechanics/VerisartMechanic.sol
  line: 527
  has: if (!isGlobalMinter(minter) && !isVectorLevelMinter(mechanicVectorId, minter)) {
  says: the recovered signer must be a stored global or vector-level minter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: add-global
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: contracts/mint/mechanics/VerisartMechanic.sol
  lines:
  - 304
  - 310
  has: function addGlobalMinter(address globalMinter) external onlyAdmin {
  says: an admin adds a global minter
  for:
  - evidence-3
- id: remove-global
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: contracts/mint/mechanics/VerisartMechanic.sol
  lines:
  - 316
  - 322
  has: function removeGlobalMinter(address globalMinter) external onlyAdmin {
  says: an admin removes a global minter
  for:
  - evidence-3
- id: add-vector
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: contracts/mint/mechanics/VerisartMechanic.sol
  lines:
  - 329
  - 341
  has: function addVectorLevelMinter(
  says: a vector admin adds a vector-level minter
  for:
  - evidence-3
- id: remove-vector
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: contracts/mint/mechanics/VerisartMechanic.sol
  lines:
  - 348
  - 360
  has: function removeVectorLevelMinter(
  says: a vector admin removes a vector-level minter
  for:
  - evidence-3
- id: vector-admin
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: contracts/mint/mechanics/VerisartMechanic.sol
  lines:
  - 163
  - 176
  has: '!_admins.contains(msg.sender) &&'
  says: an admin, the collection contract or its owner may change a vector-level minter
  for:
  - evidence-3
- id: admin
  call: '0xe66ce7640a5ecf430f7e02d17fc6f224be9aff66'
  fn: admins()(address[])
  args: []
  is:
  - '0x97fd319e3d5283296583035c5addef1e99e21a2e'
  says: one admin is set at the block
  for:
  - evidence-3
- id: admin-code
  code: '0x97fd319e3d5283296583035c5addef1e99e21a2e'
  is: empty
  says: the admin account has no code
  for:
  - evidence-3
- id: admin-nonce
  nonce: '0x97fd319e3d5283296583035c5addef1e99e21a2e'
  is: 118
  says: the admin account has sent 118 transactions
  for:
  - notes
- id: global-minters
  call: '0xe66ce7640a5ecf430f7e02d17fc6f224be9aff66'
  fn: globalMinters()(address[])
  args: []
  is: []
  says: no global minter is set at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0xe66ce7640a5ecf430f7e02d17fc6f224be9aff66'
  fn: owner()(address)
  args: []
  is: '0xe637e568e1e12a45528aa4069fe200e4276c8ae5'
  says: the owner is the platform Safe
  for:
  - evidence-3
- id: safe-threshold
  call: '0xe637e568e1e12a45528aa4069fe200e4276c8ae5'
  fn: getThreshold()(uint256)
  args: []
  is: 2
  says: the owner is a two-of-two multisig
  for:
  - evidence-3
- id: safe-owners
  call: '0xe637e568e1e12a45528aa4069fe200e4276c8ae5'
  fn: getOwners()(address[])
  args: []
  is:
  - '0x259025fd2c6db9816dfb3258853aaadd9e3f0821'
  - '0x8cbcbd492eea3de7bdf223cfbee8d417f5e73b50'
  says: the multisig has two owners
  for:
  - evidence-3
- id: team
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: contracts/mint/mechanics/MechanicMintManagerClientUpgradeable.sol
  line: 10
  has: '@author highlight.xyz'
  says: the verified source names Highlight as its author
  for:
  - project
- id: mint-manager
  call: '0xe66ce7640a5ecf430f7e02d17fc6f224be9aff66'
  fn: mintManager()(address)
  args: []
  is: '0x1bf979282181f2b7a640d17ab5d2e25125f2de5e'
  says: the mint manager is set at the block
  for:
  - notes
- id: only-mint-manager
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: contracts/mint/mechanics/MechanicMintManagerClientUpgradeable.sol
  lines:
  - 31
  - 36
  has: if (msg.sender != mintManager) {
  says: only the mint manager can call the mint entry points
  for:
  - notes
- id: upgrade-owner
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: contracts/mint/mechanics/VerisartMechanic.sol
  line: 437
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner authorises upgrades
  for:
  - notes
- id: add-admin
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: contracts/mint/mechanics/VerisartMechanic.sol
  line: 280
  has: function addAdmin(address admin) external onlyOwner {
  says: the owner can add an admin
  for:
  - notes
- id: empty-data
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: contracts/mint/mechanics/VerisartMechanic.sol
  lines:
  - 515
  - 516
  has: bool isSignatureBased = false; if (data.length > 0) {
  says: Recovery runs only when data is non-empty.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minter-param
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: contracts/mint/mechanics/interfaces/IMechanic.sol
  line: 23
  has: '@param minter Account that called mint on the MintManager'
  says: The minter argument is the account that called the MintManager.
  for:
  - action
  - evidence-2
  - what
- id: direct-check
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: contracts/mint/mechanics/VerisartMechanic.sol
  lines:
  - 527
  - 530
  has: if (!isGlobalMinter(minter) && !isVectorLevelMinter(mechanicVectorId, minter)) { _revert(Unauthorized.selector);
    } return (isSignatureBased, minter);
  says: With empty data the caller is checked as the minter.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: process-minter
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: contracts/mint/mechanics/VerisartMechanic.sol
  lines:
  - 251
  - 260
  has: address minter, MechanicVectorMetadata calldata mechanicVectorMetadata, bytes calldata data ) external payable
    onlyMintManager { _processMint(mechanicVectorId, numToMint, recipient, minter, data);
  says: processNumMint passes the caller-supplied minter and data to _processMint.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  has: 1626ba7e
  absent: true
  says: No ERC-1271 selector is in the implementation.
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  has: 20c13b0b
  absent: true
  says: No legacy ERC-1271 selector is in the implementation.
  for:
  - notes
- id: impl-slot
  storage: '0xe66ce7640a5ecf430f7e02d17fc6f224be9aff66'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  says: The proxy runs implementation 0xa3421eef.
  for:
  - notes
- id: admins
  call: '0xe66ce7640a5ecf430f7e02d17fc6f224be9aff66'
  fn: admins()(address[])
  args: []
  is:
  - '0x97fd319e3d5283296583035c5addef1e99e21a2e'
  says: One admin is set at the block.
  for:
  - notes
- id: upgrade
  source: '0xa3421eef6c0f9af4cd52478a1c2629db5bba6019'
  file: contracts/mint/mechanics/VerisartMechanic.sol
  line: 437
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: The owner authorises upgrades.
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
- who: r-e66ce764, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-17 is wrong; the minter can still mint the same tokens to the same recipient by a
    direct call with empty data, so patterns.md step 3 selects PQ-19 (signed-shortcut-lost).; justification: it
    says the mechanic works until a minter takes real code and an admin replaces the key, but the minter keeps the
    same mint by a direct call.; action: replacing the minter key is unnecessary; the card should tell the minter
    to call mechanicMintNum directly with empty data and say direct mints still w (the card was edited after this
    answer)'
- who: reader-130, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19, INFORMATIONAL): the refuter showed a global or vector-level
    minter can mint the same tokens to the same recipient by a direct call to the mint path with empty data (VerisartMechanic.sol
    lines 515-530 check the caller itself as the minter and run no recovery), so the signed mint is a shortcut beside
    a surviving direct call, not a stored signer to rotate. The card was corrected to PQ-19, the action now says
    to use the direct mint with empty data, and the direct-call ruled-out bullet was rewritten; the vector-level
    minter question stays open (candidate). Kept the refuter''s answer as refute-before-edit.json; resubmitted until
    ACCEPTED.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed mints recover ECDSA minter; empty data checks caller as minter and mints directly (direct-check); globalMinters empty; no ERC-1271"
  claims: "f78ab0bba2d4767a443044f81d8663b741310d5ef666e4c4c69de82bcf689f3f"
related: []
---

## What happens

This mechanic accepts signed mints from a stored global or vector-level minter, and the minter can mint the same tokens directly with empty data. If that account takes real code its signed mints stop, while the direct mint remains; an EIP-7702 delegation works. The global minter list is empty.

## Evidence

- [VerisartMechanic](https://etherscan.io/address/0xa3421eef6c0f9af4cd52478a1c2629db5bba6019#code) recovers each signed mint's signer with ECDSA and requires it to be a stored global or vector-level minter.
- [The mint path](https://etherscan.io/address/0xa3421eef6c0f9af4cd52478a1c2629db5bba6019#code) checks the caller itself as the minter when data is empty, so a minter can mint directly without a signature.
- [admins()](https://etherscan.io/address/0xe66ce7640a5ecf430f7e02d17fc6f224be9aff66#readProxyContract) lists one admin with no code; it can add and remove minters. globalMinters() is empty; the owner is a two-of-two Safe.

## Reviewer notes

### Mechanism

processNumMint and processChooseMint (VerisartMechanic.sol lines 251-274) are onlyMintManager and call _processMint. With non-empty data, _validateMinterOrSigner (lines 509-531) decodes a claim nonce and signature, _checkSigned (lines 488-500) records the nonce and returns ECDSA.recover(digest, signature), and the recovered address must be in the global minter set or the per-vector minter mapping (line 527), else Unauthorized. With empty data no recovery runs: minter stays the caller passed by the MintManager (the account that called mint), the same line 527 checks that account against the global or vector-level minter sets, and the mint proceeds without a signature. So a global or vector-level minter can mint the same tokens to the same recipient by a direct call. At block 26,438,999 admins() is 0x97fd319e3d5283296583035c5addef1e99e21a2e (no code, nonce 118), owner() is a 2-of-2 Safe 0xe637e568e1e12a45528aa4069fe200e4276c8ae5, and globalMinters() is empty. Under EIP-8151 a minter account with real code is no longer recovered, so signed mints fail; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call for the same act: a minter calling the mint manager with empty data is checked by its own address (lines 515-530) and mints the same tokens to the same recipient without a signature; the signed path is a shortcut beside this surviving direct call, so PQ-19 and no key rotation is needed.
- Ruled out: an ERC-1271 path for a minter with real code: the recovered address is compared with the stored minter sets (lines 499, 527).
- Ruled out: a fixed gas amount: ECDSA.recover uses the built-in ecrecover (ECDSA.sol line 139), which forwards all gas; no replay is in the dossier.
- Ruled out: a signature checked later on chain: the signed mint is validated in the same call that processes it.
- Ruled out: closed or permanently dormant: globalMinters() is empty, but the admin is a live EOA (nonce 118) that can call addGlobalMinter, and the owner is a 2-of-2 Safe that can add admins and upgrade.
- Ruled out: the implementation used alone or copies: this proxy's EIP-1967 slot points to 0xa3421eef6c0f9af4cd52478a1c2629db5bba6019, the runs table lists one runner, this address, and the proxy is initialized.
- Ruled out: vector-level minters: keyed by vector id and not listable from calls without logs; listed as a question.

### Questions

- Which mechanic vectors point at this mechanic at the block, and which vector-level minters are set for them? The vector metadata and per-vector minter mapping are keyed by vector id and cannot be listed from the reads here without event logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
