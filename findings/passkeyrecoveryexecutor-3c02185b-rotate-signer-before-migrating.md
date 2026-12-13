---
id: passkeyrecoveryexecutor-3c02185b-rotate-signer-before-migrating
format: 2
title: Passkey recovery stops if guardians move their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a guardian moves its account to real code; the team's module authority can replace
  guardians first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c02185befdace9325edaefbce0db556ffc10f2e'
  name: PasskeyRecoveryExecutor
  project: mynawallet
  code: verified
  code_url: https://etherscan.io/address/0xfa06b0eaf4487c7a568c805a40bae24fb20ba242#code
  proxy_of: '0xfa06b0eaf4487c7a568c805a40bae24fb20ba242'
  copies: 2
  family: 4a0327e1e1653e39115121a0f7c5da9a
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Replace a guardian with addGuardian and removeGuardian before that guardian's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfa06b0eaf4487c7a568c805a40bae24fb20ba242'
  file: src/modules/executors/PasskeyRecoveryExecutor.sol
  line: 747
  has: address g = ECDSA.recover(guardianMsg, sigs[i]);
  says: each guardian signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: guard
  source: '0xfa06b0eaf4487c7a568c805a40bae24fb20ba242'
  file: src/modules/executors/PasskeyRecoveryExecutor.sol
  line: 748
  has: if (!guardians[account][g].exists) revert Errors.GUARDIAN_NOT_ADDED();
  says: the recovered address must be a stored guardian of the account
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0xfa06b0eaf4487c7a568c805a40bae24fb20ba242'
  file: src/modules/executors/PasskeyRecoveryExecutor.sol
  line: 732
  has: if (sigs.length != threshold) revert Errors.SIGNATURE_COUNT_MISMATCH();
  says: the number of signatures must equal the account's threshold
  for:
  - evidence-1
  - what
- id: addkey
  source: '0xfa06b0eaf4487c7a568c805a40bae24fb20ba242'
  file: src/modules/executors/PasskeyRecoveryExecutor.sol
  lines:
  - 826
  - 836
  has: addKeyWithRecoveryAuth(uint256,uint256)
  says: the recovery has the user's wallet add the new passkey through executeDelegate
  for:
  - what
  - whose
- id: add
  source: '0xfa06b0eaf4487c7a568c805a40bae24fb20ba242'
  file: src/modules/executors/PasskeyRecoveryExecutor.sol
  line: 532
  has: function addGuardian(address account, address guardian) external onlyModuleAuthority {
  says: the module authority can add a guardian to any account
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0xfa06b0eaf4487c7a568c805a40bae24fb20ba242'
  file: src/modules/executors/PasskeyRecoveryExecutor.sol
  line: 542
  has: function removeGuardian(address account, address guardian) external onlyModuleAuthority {
  says: the module authority can remove a guardian
  for:
  - action
  - evidence-2
  - justification
- id: auth
  source: '0xfa06b0eaf4487c7a568c805a40bae24fb20ba242'
  file: src/modules/executors/PasskeyRecoveryExecutor.sol
  lines:
  - 510
  - 511
  has: if (msg.sender != moduleAuth) {
  says: the module authority is the authority manager's moduleAuthorizer, checked by caller address
  for:
  - action
  - evidence-2
  - justification
- id: modauth
  call: '0xd2a50aba1d93569726739808e9f69985ca222d40'
  fn: moduleAuthorizer()(address)
  is: '0x5F8FFda314DB41CEEab1981DDAE60Af54c97A474'
  says: the authority manager names 0x5f8f...a474 as module authority
  for:
  - action
  - evidence-2
  - justification
- id: am
  call: '0x3c02185befdace9325edaefbce0db556ffc10f2e'
  fn: AUTHORITY_MANAGER()(address)
  is: '0xd2A50ABa1d93569726739808e9f69985ca222D40'
  says: this proxy's authority manager
  for:
  - notes
- id: modauth-code
  code: '0x5f8ffda314db41ceeab1981ddae60af54c97a474'
  is: empty
  says: the module authority is a key with no code
  for:
  - evidence-2
- id: modauth-nonce
  nonce: '0x5f8ffda314db41ceeab1981ddae60af54c97a474'
  min: 1
  says: the module authority key has sent a transaction
  for:
  - action
  - justification
- id: paused
  call: '0x3c02185befdace9325edaefbce0db556ffc10f2e'
  fn: paused()(bool)
  is: false
  says: the module is not paused at the block
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3c02185befdace9325edaefbce0db556ffc10f2e'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: team
  source: '0xfa06b0eaf4487c7a568c805a40bae24fb20ba242'
  file: src/modules/executors/PasskeyRecoveryExecutor.sol
  line: 21
  has: '@author MynaWallet Inc.'
  says: the verified source names MynaWallet as its author
  for:
  - project
  - what
- id: install-tx
  tx: '0xe5a73039cf35c1a73a29e7ee12503490cbf3cfdfb0e2cb04e1bd46b1853acf4f'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a wallet installed the module with two guardians in this transaction
  for:
  - notes
- id: acct-installed
  call: '0x3c02185befdace9325edaefbce0db556ffc10f2e'
  fn: isInitialized(address)(bool)
  args:
  - '0x51ee3b0448d4fff6e3cca5be920f07c0303057af'
  is: true
  says: the module is installed on account 0x51ee...57af
  for:
  - notes
- id: acct-threshold
  call: '0x3c02185befdace9325edaefbce0db556ffc10f2e'
  fn: recoveryThreshold(address)(uint8)
  args:
  - '0x51ee3b0448d4fff6e3cca5be920f07c0303057af'
  is: 2
  says: that account needs two guardian signatures
  for:
  - notes
- id: g1
  call: '0x3c02185befdace9325edaefbce0db556ffc10f2e'
  fn: guardians(address,address)(bool,uint256)
  args:
  - '0x51ee3b0448d4fff6e3cca5be920f07c0303057af'
  - '0xb5574fd14da3e264ca184a0edf33b5e98855c87f'
  is:
  - true
  - 0
  says: 0xb557...c87f is a registered guardian of that account
  for:
  - notes
- id: g1-code
  code: '0xb5574fd14da3e264ca184a0edf33b5e98855c87f'
  is: delegation
  says: that guardian holds an EIP-7702 delegation, which still recovers
  for:
  - notes
- id: g2
  call: '0x3c02185befdace9325edaefbce0db556ffc10f2e'
  fn: guardians(address,address)(bool,uint256)
  args:
  - '0x51ee3b0448d4fff6e3cca5be920f07c0303057af'
  - '0x5dbd79e497a10b6e56bd6653700275c9869be5be'
  is:
  - true
  - 0
  says: 0x5dbd...e5be is a registered guardian of that account
  for:
  - notes
- id: g2-code
  code: '0x5dbd79e497a10b6e56bd6653700275c9869be5be'
  is: empty
  says: the second guardian has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c02185b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: MynaWallet passkey recovery needs ECDSA guardian signatures; live; module
    authority can add/remove guardians; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Passkey recovery stops if guardians move their accounts to real code: all 21 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers th"
  claims: "bc4d6da6e5f01757a401545d2617f3a4f3d92aeb1cbb5dde56489209660170eb"
related: []
---

## What happens

This module restores a lost passkey on a MynaWallet account when a set number of its guardians sign with ECDSA; it then adds the new key to the user's wallet. A guardian whose account takes real code no longer counts; an EIP-7702 delegation keeps working. The module is not paused.

## Evidence

- [approveRecovery](https://etherscan.io/address/0x3c02185befdace9325edaefbce0db556ffc10f2e#code) recovers each guardian signature with ECDSA and rejects any address not registered as a guardian.
- [The module authority](https://etherscan.io/address/0x5f8ffda314db41ceeab1981ddae60af54c97a474), a key with no code, can add and remove guardians for any account.

## Reviewer notes

### Mechanism

approveRecovery (lines 714-769) is permissionless and whenNotPaused. It requires the module to be installed on the account, the deadline not passed, sigs.length equal to recoveryThreshold[account], and an unused recoveryRequestId; _initializeRecovery enforces a 24-hour cooldown between recoveries. Each signature is recovered with ECDSA.recover over a raw digest and must match a registered guardian (guardians[account][g].exists), each distinct. executeRecovery then calls the wallet's executeFromExecutor to run PasskeyValidator.addKeyWithRecoveryAuth(qx, qy), adding the new passkey. Guardians are set at install (onInstall) and by addGuardian/removeGuardian/setRecoveryThreshold, all onlyModuleAuthority, which compares msg.sender with the authority manager's moduleAuthorizer(). At the block: proxy not paused, cooldown 86,400 s, module authorizer 0x5f8f...a474 has no code and nonce 1. Account 0x51ee...57af installed the module in tx 0xe5a7... with guardians 0xb557...c87f (an EIP-7702 delegation, nonce 10) and 0x5dbd...e5be (no code, nonce 0, presumed live); its threshold is 2 and both are registered.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for guardians with code: approveRecovery has none (lines 746-761).
- Ruled out: a break with nobody migrating: ECDSA.recover forwards all gas to the precompile and the dossier lists no replays.
- Ruled out: a closed path: the proxy is not paused and the account read here has the module installed, threshold 2 and two registered guardians.
- Ruled out: the contract holds no ETH; the recovery acts on the user's own wallet, not on funds in this contract.
- Ruled out: a second copy of this code exists (family of 2 addresses); this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
