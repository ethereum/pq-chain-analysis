---
id: passkeyrecoveryexecutor-3c02185b-owner-ecdsa-keys
format: 2
title: "MynaWallet recovery adds a passkey on guardians' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Forged guardian keys take over a wallet; the module's authority can change guardians and upgrade it."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3c02185befdace9325edaefbce0db556ffc10f2e"
  name: "PasskeyRecoveryExecutor"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3c02185befdace9325edaefbce0db556ffc10f2e#code
  proxy_of: "0xfa06b0eaf4487c7a568c805a40bae24fb20ba242"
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
action: "Upgrade the module to check post-quantum guardian signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xfa06b0eaf4487c7a568c805a40bae24fb20ba242"
  file: "src/modules/executors/PasskeyRecoveryExecutor.sol"
  line: 747
  has: "address g = ECDSA.recover(guardianMsg, sigs[i]);"
  says: "each guardian signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "guard"
  source: "0xfa06b0eaf4487c7a568c805a40bae24fb20ba242"
  file: "src/modules/executors/PasskeyRecoveryExecutor.sol"
  line: 748
  has: "if (!guardians[account][g].exists) revert Errors.GUARDIAN_NOT_ADDED();"
  says: "the recovered address must be a stored guardian of the account"
  for:
  - evidence-1
- id: "count"
  source: "0xfa06b0eaf4487c7a568c805a40bae24fb20ba242"
  file: "src/modules/executors/PasskeyRecoveryExecutor.sol"
  line: 732
  has: "if (sigs.length != threshold) revert Errors.SIGNATURE_COUNT_MISMATCH();"
  says: "the number of signatures must equal the account's threshold"
  for:
  - evidence-1
  - what
- id: "add"
  source: "0xfa06b0eaf4487c7a568c805a40bae24fb20ba242"
  file: "src/modules/executors/PasskeyRecoveryExecutor.sol"
  line: 532
  has: "function addGuardian(address account, address guardian) external onlyModuleAuthority {"
  says: "the module authority can add a guardian to any account"
  for:
  - evidence-2
- id: "remove"
  source: "0xfa06b0eaf4487c7a568c805a40bae24fb20ba242"
  file: "src/modules/executors/PasskeyRecoveryExecutor.sol"
  line: 542
  has: "function removeGuardian(address account, address guardian) external onlyModuleAuthority {"
  says: "the module authority can remove a guardian"
  for:
  - evidence-2
- id: "auth"
  source: "0xfa06b0eaf4487c7a568c805a40bae24fb20ba242"
  file: "src/modules/executors/PasskeyRecoveryExecutor.sol"
  lines: [510, 511]
  has: "if (msg.sender != moduleAuth) {"
  says: "the module authority is the authority manager's moduleAuthorizer, checked by caller address"
  for:
  - evidence-2
  - justification
  - action
- id: "modauth"
  call: "0xd2a50aba1d93569726739808e9f69985ca222d40"
  fn: "moduleAuthorizer()(address)"
  is: "0x5F8FFda314DB41CEEab1981DDAE60Af54c97A474"
  says: "the authority manager names 0x5f8f...a474 as module authority"
  for:
  - evidence-2
  - justification
  - action
- id: "addkey"
  source: "0xfa06b0eaf4487c7a568c805a40bae24fb20ba242"
  file: "src/modules/executors/PasskeyRecoveryExecutor.sol"
  lines: [826, 836]
  has: "addKeyWithRecoveryAuth(uint256,uint256)"
  says: "the recovery has the user's wallet add the new passkey through executeDelegate"
  for:
  - what
- id: "not-paused"
  call: "0x3c02185befdace9325edaefbce0db556ffc10f2e"
  fn: "paused()(bool)"
  is: false
  says: "the module is not paused at the block"
  for:
  - notes
- id: "upgrade-gate"
  source: "0xfa06b0eaf4487c7a568c805a40bae24fb20ba242"
  file: "src/modules/executors/PasskeyRecoveryExecutor.sol"
  line: 947
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyProjectAdmin {"
  says: "an upgrade needs the project admin, which is the module authority while an authority manager is set"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: approveRecovery recovers each guardian with ECDSA (747) and needs registered guardians (748) to the threshold (732); not paused; the module authority sets guardians and gates upgrades"
  claims: "69389fd02823d9d9d942b5d7f8f143525b011d519f31bff1ffebc62fcbb2f628"
related:
- passkeyrecoveryexecutor-3c02185b-rotate-signer-before-migrating
---

## What happens

This module restores a MynaWallet account when enough of its guardians have signed with ECDSA, by adding a new key to the wallet. A quantum attacker who derives the guardians' keys can add its own key and take what the wallet holds.

## Evidence

- [approveRecovery](https://etherscan.io/address/0x3c02185befdace9325edaefbce0db556ffc10f2e#code) recovers each guardian signature with ECDSA and rejects any address not registered as a guardian.
- [The module authority](https://etherscan.io/address/0x5f8ffda314db41ceeab1981ddae60af54c97a474) can add and remove guardians for any account.

## Reviewer notes

### Mechanism

approveRecovery (lines 714-769) is permissionless and whenNotPaused. It requires the module to be installed on the account, the deadline not passed, sigs.length equal to recoveryThreshold[account], and an unused recoveryRequestId; _initializeRecovery enforces a 24-hour cooldown between recoveries. Each signature is recovered with ECDSA.recover over a raw digest and must match a registered guardian (guardians[account][g].exists), each distinct. executeRecovery then calls the wallet's executeFromExecutor to run PasskeyValidator.addKeyWithRecoveryAuth(qx, qy), adding the new passkey. Guardians are set at install (onInstall) and by addGuardian/removeGuardian/setRecoveryThreshold, all onlyModuleAuthority, which compares msg.sender with the authority manager's moduleAuthorizer(). The module is not paused at the block, so the path is live. An upgrade needs the module authority as caller (lines 947, 1063-1075) and an upgrade signature checked by verifyUpgradeOperation. Rated MEDIUM (exposure rubric, step 3): a contract upgrade, or each wallet replacing its guardians.

### Checks

- eth_getCode at block 26,700,000: 130 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xfa06b0eaf4487c7a568c805a40bae24fb20ba242
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0xfa06b0eaf4487c7a568c805a40bae24fb20ba242 can upgrade: _authorizeUpgrade in PasskeyRecoveryExecutor does not always revert
- Sourcify for 0x3c02185befdace9325edaefbce0db556ffc10f2e: verified, name ERC1967Proxy
- Sourcify for 0xfa06b0eaf4487c7a568c805a40bae24fb20ba242: verified, name PasskeyRecoveryExecutor
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the pause and the upgrade gate read.
