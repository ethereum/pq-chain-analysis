---
id: relayermanager-10a0847c-rotate-signer-before-migrating
format: 2
title: Argent relayer stops counting owner and guardian keys that take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner or guardian moves to real code; the owner or the guardians can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10a0847c2d170008ddca7c3a688124f493630032'
  name: RelayerManager
  project: argent
  label: 'Argent: Relayer Manager'
  code: verified
  code_url: https://etherscan.io/address/0x10a0847c2d170008ddca7c3a688124f493630032#code
  copies: 3
  family: cde4648875374dde5f80e54602294e84
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Tell owners and guardians to hand their role to another key before their account takes real code; EIP-7702
  keeps working.
evidence_level: source
checks:
- id: ecdsa
  source: '0x10a0847c2d170008ddca7c3a688124f493630032'
  file: RelayerManager.sol
  line: 40
  has: address recoveredAddress = ecrecover(_signedHash, v, r, s);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: sig-check
  source: '0x10a0847c2d170008ddca7c3a688124f493630032'
  file: RelayerManager.sol
  line: 1060
  has: 'require(validateSignatures(_wallet, stack.signHash, _signatures, stack.ownerSignatureRequirement), "RM:
    Invalid signatures");'
  says: execute runs the feature call only after the signatures validate
  for:
  - what
- id: owner-first
  source: '0x10a0847c2d170008ddca7c3a688124f493630032'
  file: RelayerManager.sol
  lines:
  - 1209
  - 1214
  has: // First signer must be owner
  says: when the owner is required the first recovered signer must be the wallet's owner
  for:
  - evidence-1
  - justification
  - what
- id: is-owner
  source: '0x10a0847c2d170008ddca7c3a688124f493630032'
  file: RelayerManager.sol
  line: 601
  has: return IWallet(_wallet).owner() == _addr;
  says: the owner is the address the wallet stores
  for:
  - evidence-1
  - what
- id: guardian-match
  source: '0x10a0847c2d170008ddca7c3a688124f493630032'
  file: RelayerManager.sol
  line: 1226
  has: (isGuardian, guardians) = GuardianUtils.isGuardianOrGuardianSigner(guardians, signer);
  says: the other recovered signers must be guardians of the wallet
  for:
  - evidence-1
  - justification
  - what
- id: team
  source: '0x10a0847c2d170008ddca7c3a688124f493630032'
  file: RelayerManager.sol
  line: 953
  has: Argent Labs Ltd.
  says: the verified source names Argent Labs
  for:
  - project
  - what
- id: whose
  source: '0x10a0847c2d170008ddca7c3a688124f493630032'
  file: RelayerManager.sol
  line: 967
  has: Feature to execute transactions signed by ETH-less accounts and sent by a relayer.
  says: the relayed transactions are the wallets' own
  for:
  - whose
- id: refund-wallet
  source: '0x10a0847c2d170008ddca7c3a688124f493630032'
  file: RelayerManager.sol
  line: 1268
  has: invokeWallet(_wallet, refundAddress, refundAmount, EMPTY_BYTES);
  says: the relayer's gas refund is paid from the user's wallet
  for:
  - whose
- id: no-1271
  bytecode: '0x10a0847c2d170008ddca7c3a688124f493630032'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: add-guardian
  source: '0x24802b055d0ac0e50e83a035210f93f5ecb4858b'
  file: GuardianManager.sol
  line: 90
  has: function addGuardian(address _wallet, address _guardian) external onlyWalletOwnerOrFeature(_wallet) onlyWhenUnlocked(_wallet)
    {
  says: the owner can request a new guardian by a direct call
  for:
  - action
  - justification
  - what
- id: revoke-guardian
  source: '0x24802b055d0ac0e50e83a035210f93f5ecb4858b'
  file: GuardianManager.sol
  line: 148
  has: function revokeGuardian(address _wallet, address _guardian) external onlyWalletOwnerOrFeature(_wallet) {
  says: the owner can request a guardian's removal by a direct call
  for:
  - action
  - justification
  - what
- id: confirm-addition
  source: '0x24802b055d0ac0e50e83a035210f93f5ecb4858b'
  file: GuardianManager.sol
  line: 118
  has: function confirmGuardianAddition(address _wallet, address _guardian) external onlyWhenUnlocked(_wallet) {
  says: anyone confirms a pending guardian after the security period
  for:
  - what
- id: transfer-owner
  source: '0x4c8afe33affa2dfb6e7628edae3b95ff6087cb02'
  file: RecoveryManager.sol
  line: 157
  has: function transferOwnership(address _wallet, address _newOwner) external onlyWalletFeature(_wallet) onlyWhenUnlocked(_wallet)
    {
  says: an owner change runs only when an enabled feature, this relayer, calls it
  for:
  - action
  - evidence-2
- id: transfer-owner-sigs
  source: '0x4c8afe33affa2dfb6e7628edae3b95ff6087cb02'
  file: RecoveryManager.sol
  lines:
  - 191
  - 194
  has: return (numberOfSignaturesRequired, OwnerSignature.Required);
  says: transferOwnership needs the owner and a majority of guardians
  for:
  - evidence-2
- id: recovery-guardians
  source: '0x4c8afe33affa2dfb6e7628edae3b95ff6087cb02'
  file: RecoveryManager.sol
  lines:
  - 178
  - 182
  has: return (numberOfSignaturesRequired, OwnerSignature.Disallowed);
  says: executeRecovery needs a majority of guardians and no owner signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recovery-relay-only
  source: '0x4c8afe33affa2dfb6e7628edae3b95ff6087cb02'
  file: RecoveryManager.sol
  line: 111
  has: function executeRecovery(address _wallet, address _recovery) external onlyWalletFeature(_wallet) notWhenRecovery(_wallet)
    {
  says: a recovery starts only through an enabled feature, this relayer
  for:
  - what
- id: finalize
  source: '0x4c8afe33affa2dfb6e7628edae3b95ff6087cb02'
  file: RecoveryManager.sol
  lines:
  - 126
  - 132
  has: versionManager.setOwner(_wallet, recoveryOwner);
  says: finalizeRecovery, open to anyone after the recovery period, sets the recovery owner
  for:
  - evidence-2
  - what
- id: vm-direct
  source: '0x645ba45dbe3c6942c812a46f9ee8115c89b524ec'
  file: VersionManager.sol
  line: 995
  has: function addModule(address _wallet, address _module) external override onlyWalletOwnerOrFeature(_wallet)
    onlyWhenUnlocked(_wallet) {
  says: the owner can also add a module by a direct call, without the relayer
  for:
  - notes
- id: vm-slot
  storage: '0x10a0847c2d170008ddca7c3a688124f493630032'
  slot: '0x1'
  is: '0x000000000000000000000000645ba45dbe3c6942c812a46f9ee8115c89b524ec'
  says: this relayer asks VersionManager 0x645b…24ec which features a wallet has
  for:
  - notes
- id: enabled
  call: '0x10a0847c2d170008ddca7c3a688124f493630032'
  fn: isFeatureAuthorisedInVersionManager(address,address)(bool)
  args:
  - '0x9c3dfc7c18b2e462d7c5fe975dee0be7d5353fcf'
  - '0x10a0847c2d170008ddca7c3a688124f493630032'
  is: true
  says: this relayer is an enabled feature of wallet 0x9c3d…3fcf at the block
  for:
  - notes
- id: wallet-owner
  call: '0x9c3dfc7c18b2e462d7c5fe975dee0be7d5353fcf'
  fn: owner()(address)
  is: '0xea4c23643b6483f4a8656b72ae788b6ab49c8912'
  says: the wallet's owner is the key that signed the relayed call
  for:
  - notes
- id: rm-enabled
  call: '0x645ba45dbe3c6942c812a46f9ee8115c89b524ec'
  fn: isFeatureAuthorised(address,address)(bool)
  args:
  - '0x9c3dfc7c18b2e462d7c5fe975dee0be7d5353fcf'
  - '0x4c8afe33affa2dfb6e7628edae3b95ff6087cb02'
  is: true
  says: the recovery feature cited is enabled for that wallet
  for:
  - evidence-2
  - what
- id: gm-enabled
  call: '0x645ba45dbe3c6942c812a46f9ee8115c89b524ec'
  fn: isFeatureAuthorised(address,address)(bool)
  args:
  - '0x9c3dfc7c18b2e462d7c5fe975dee0be7d5353fcf'
  - '0x24802b055d0ac0e50e83a035210f93f5ecb4858b'
  is: true
  says: the guardian feature cited is enabled for that wallet
  for:
  - what
- id: recovery-period
  call: '0x4c8afe33affa2dfb6e7628edae3b95ff6087cb02'
  fn: recoveryPeriod()(uint256)
  is: 129600
  says: a recovery waits 129,600 seconds, 36 hours, before anyone can finalize it
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-10a0847c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: Argent accepts guardians that are contracts through their owner()''s ECDSA key (line 665),
    so guardians with real code are not refused as such; say the relayer refuses signatures from owner or guardian
    keys whose account has real code (the card was edited after this answer)'
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Argent RelayerManager: relayed wallet calls count only ECDSA signatures of the wallet''s stored owner
    and guardians, so an owner or guardian key whose account takes real code stops counting until the role moves
    to another key; PQ-17 INFORMATIONAL. Live: the relayer, recovery and guardian features are enabled for wallet
    0x9c3d...3fcf at block 26438999. Corrections: title reworded per the refuter (a guardian contract still counts
    through its owner key; what stops is a key with real code); evidence bullet citing a relayed call dropped after
    the card check, since no check tied it to the wallet or its owner. Card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateSignatures (RelayerManager.sol 1187-1232) matches ecrecover'd signers to owner() and guardians, no 1271; RecoveryManager 111/157 relay-only, GuardianManager 90/148 owner-direct"
  claims: "ee05666790203a357d007ed1ae168e2bbefb30081b9d5d64ce089164d2782668"
related: []
---

## What happens

Argent wallets act through this relayer on ECDSA signatures of the wallet's owner and its guardians. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can still swap guardians by a direct call, and guardians can recover the wallet to a new key.

## Evidence

- [validateSignatures](https://etherscan.io/address/0x10a0847c2d170008ddca7c3a688124f493630032#code) recovers each signature with ECDSA and compares it with the wallet's owner, then its guardians.
- In Argent's [recovery feature](https://etherscan.io/address/0x4c8afe33affa2dfb6e7628edae3b95ff6087cb02#code), a new owner needs the owner and most guardians, or most guardians and a 36-hour wait.

## Reviewer notes

### Mechanism

execute (lines 1022-1075) checks that the target feature is enabled for the wallet in its VersionManager (line 1039), asks the feature how many signatures it needs and whether the owner must sign, then validateSignatures (lines 1187-1232) recovers each 65-byte signature with ecrecover (Utils.recoverSigner, line 40). When the owner is required the first signer must equal IWallet(wallet).owner() (lines 1209-1214, 601); the others must be guardians from GuardianStorage, or the owner() key of a guardian that is a contract (lines 1203, 1226, 650-676). No ERC-1271 call. In the wallet's RecoveryManager, transferOwnership (owner plus a majority of guardians) and executeRecovery (a majority of guardians, owner disallowed) are onlyWalletFeature, so they run only through this relayer; finalizeRecovery is open to anyone after recoveryPeriod and sets the new owner. In GuardianManager, addGuardian and revokeGuardian are onlyWalletOwnerOrFeature, so an owner whose account took real code still calls them directly; anyone confirms after the security period. The VersionManager's own relayed acts (addModule, upgradeWallet) also accept the owner directly (VersionManager lines 995 and 955).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners or guardians with real code: validateSignatures and isGuardianOrGuardianSigner compare recovered addresses only (lines 1187-1232, 650-676), and the runtime code holds no 0x1626ba7e; a guardian contract counts only through its owner() key, which is again recovered with ECDSA.
- Ruled out: a gas amount fixed in the code: Utils.recoverSigner uses Solidity's ecrecover with all gas (line 40); the 5,000-gas staticcall (line 702) reads a guardian contract's owner(), not the precompile.
- Ruled out: a signed shortcut only (a direct twin for every act): the owner-signed VersionManager acts and the guardian changes accept the owner directly, but transferOwnership and executeRecovery run only through this relayer (RecoveryManager lines 111, 157), so a guardian with real code has no other way to act.
- Ruled out: a replay as evidence: the dossier's replay of 0x20a04d9c (reverts with code at the signer, succeeds with a delegation) is not in the study's published replays record, so it is not cited.
- Ruled out: holdings: the card does not say what this address holds; the money at stake is the wallets' own.
- Ruled out: two other addresses run this code; they are not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
