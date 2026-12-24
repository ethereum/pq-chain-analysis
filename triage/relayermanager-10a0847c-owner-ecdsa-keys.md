---
id: relayermanager-10a0847c-owner-ecdsa-keys
format: 2
title: "Argent wallets act on owner and guardian ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Forged owner and guardian keys take a wallet's funds; each owner has to change its own wallet."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x10a0847c2d170008ddca7c3a688124f493630032"
  name: "RelayerManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x10a0847c2d170008ddca7c3a688124f493630032#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Offer a feature that checks post-quantum signatures, and have wallets switch to it."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x10a0847c2d170008ddca7c3a688124f493630032"
  file: "RelayerManager.sol"
  line: 40
  has: "address recoveredAddress = ecrecover(_signedHash, v, r, s);"
  says: "each signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "owner-first"
  source: "0x10a0847c2d170008ddca7c3a688124f493630032"
  file: "RelayerManager.sol"
  lines: [1209, 1214]
  has: "// First signer must be owner"
  says: "when the owner is required the first recovered signer must be the wallet's owner"
  for:
  - evidence-1
  - justification
  - action
- id: "is-owner"
  source: "0x10a0847c2d170008ddca7c3a688124f493630032"
  file: "RelayerManager.sol"
  line: 601
  has: "return IWallet(_wallet).owner() == _addr;"
  says: "the owner is the address the wallet stores"
  for:
  - evidence-1
  - what
- id: "guardian-match"
  source: "0x10a0847c2d170008ddca7c3a688124f493630032"
  file: "RelayerManager.sol"
  line: 1226
  has: "(isGuardian, guardians) = GuardianUtils.isGuardianOrGuardianSigner(guardians, signer);"
  says: "the other recovered signers must be guardians of the wallet"
  for:
  - evidence-1
  - what
- id: "transfer-owner"
  source: "0x4c8afe33affa2dfb6e7628edae3b95ff6087cb02"
  file: "RecoveryManager.sol"
  line: 157
  has: "function transferOwnership(address _wallet, address _newOwner) external onlyWalletFeature(_wallet) onlyWhenUnlocked(_wallet) {"
  says: "an owner change runs only when an enabled feature, this relayer, calls it"
  for:
  - evidence-2
- id: "transfer-owner-sigs"
  source: "0x4c8afe33affa2dfb6e7628edae3b95ff6087cb02"
  file: "RecoveryManager.sol"
  lines: [191, 194]
  has: "return (numberOfSignaturesRequired, OwnerSignature.Required);"
  says: "transferOwnership needs the owner and a majority of guardians"
  for:
  - evidence-2
- id: "recovery-guardians"
  source: "0x4c8afe33affa2dfb6e7628edae3b95ff6087cb02"
  file: "RecoveryManager.sol"
  lines: [178, 182]
  has: "return (numberOfSignaturesRequired, OwnerSignature.Disallowed);"
  says: "executeRecovery needs a majority of guardians and no owner signature"
  for:
  - evidence-2
- id: "finalize"
  source: "0x4c8afe33affa2dfb6e7628edae3b95ff6087cb02"
  file: "RecoveryManager.sol"
  lines: [126, 132]
  has: "versionManager.setOwner(_wallet, recoveryOwner);"
  says: "finalizeRecovery, open to anyone after the recovery period, sets the recovery owner"
  for:
  - evidence-2
- id: "sig-check"
  source: "0x10a0847c2d170008ddca7c3a688124f493630032"
  file: "RelayerManager.sol"
  line: 1060
  has: "require(validateSignatures(_wallet, stack.signHash, _signatures, stack.ownerSignatureRequirement), \"RM: Invalid signatures\");"
  says: "execute runs the feature call only after the signatures validate"
  for:
  - what
- id: "add-guardian"
  source: "0x24802b055d0ac0e50e83a035210f93f5ecb4858b"
  file: "GuardianManager.sol"
  line: 90
  has: "function addGuardian(address _wallet, address _guardian) external onlyWalletOwnerOrFeature(_wallet) onlyWhenUnlocked(_wallet) {"
  says: "the owner can request a new guardian by a direct call"
  for:
  - justification
  - action
- id: "team"
  source: "0x10a0847c2d170008ddca7c3a688124f493630032"
  file: "RelayerManager.sol"
  line: 953
  has: "Argent Labs Ltd."
  says: "the verified source names Argent Labs"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- relayermanager-10a0847c-rotate-signer-before-migrating
---

## What happens

Argent wallets act through this relayer when their owner, and for some actions their guardians, have signed with ECDSA. A quantum attacker who derives a wallet's owner key and enough guardian keys can move everything that wallet holds.

## Evidence

- [validateSignatures](https://etherscan.io/address/0x10a0847c2d170008ddca7c3a688124f493630032#code) recovers each signature with ECDSA and compares it with the wallet's owner, then its guardians.
- In Argent's [recovery feature](https://etherscan.io/address/0x4c8afe33affa2dfb6e7628edae3b95ff6087cb02#code), a new owner needs the owner and most guardians, or most guardians and a 36-hour wait.

## Reviewer notes

### Mechanism

execute (lines 1022-1075) checks that the target feature is enabled for the wallet in its VersionManager (line 1039), asks the feature how many signatures it needs and whether the owner must sign, then validateSignatures (lines 1187-1232) recovers each 65-byte signature with ecrecover (Utils.recoverSigner, line 40). When the owner is required the first signer must equal IWallet(wallet).owner() (lines 1209-1214, 601); the others must be guardians from GuardianStorage, or the owner() key of a guardian that is a contract (lines 1203, 1226, 650-676). In the wallet's RecoveryManager, transferOwnership (owner plus a majority of guardians) and executeRecovery (a majority of guardians, owner disallowed) are onlyWalletFeature, so they run only through this relayer; finalizeRecovery is open to anyone after recoveryPeriod and sets the new owner. The VersionManager's own relayed acts (addModule, upgradeWallet) also accept the owner directly (VersionManager lines 995 and 955). Rated MEDIUM (exposure rubric, step 3): each wallet's owner has to move to a new feature.

### Checks

- eth_getCode at block 26,700,000: 9,337 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x10a0847c2d170008ddca7c3a688124f493630032: verified, name RelayerManager
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
