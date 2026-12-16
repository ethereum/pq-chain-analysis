---
id: kernel-a3f0503f-ecdsa-validator
format: 2
title: Kernel account's ECDSA owner key controls it through its validator and executors
status: confirmed
severity: MEDIUM
justification: The owner's ECDSA key is root validator and owner of two executors; all three must move to post-quantum keys.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xa3f0503f414c86c4149eae38125636baaa680aba"
  name: "Kernel"
  project:
  label:
  code: verified
  code_url: https://sourcify.dev/#/lookup/0xbac849bb641841b44e965fb01a4bf5f074f84b4d
  proxy_of: "0xbac849bb641841b44e965fb01a4bf5f074f84b4d"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 58314
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Change the root to a post-quantum validator, then uninstall the ECDSA validator and both executors, or give them a post-quantum owner.
evidence_level: source
checks:
- id: root
  call: '0xa3f0503f414c86c4149eae38125636baaa680aba'
  fn: rootValidator()(bytes21)
  is: '0x01845adb2c711129d4f3966735ed98a9f09fc4ce57'
  says: the account's root validator is the ECDSA validator module
  for:
  - evidence-1
  - justification
  - what
- id: installed
  call: '0xa3f0503f414c86c4149eae38125636baaa680aba'
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args:
  - 1
  - '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  - '0x'
  is: true
  says: the ECDSA validator module is installed on the account
  for:
  - evidence-1
  - what
- id: passkey
  call: '0xa3f0503f414c86c4149eae38125636baaa680aba'
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args:
  - 1
  - '0x7ab16ff354acb328452f1d445b3ddee9a91e9e69'
  - '0x'
  is: false
  says: no passkey validator module is installed on the account
  for:
  - notes
- id: owner
  call: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  fn: ecdsaValidatorStorage(address)(address)
  args:
  - '0xa3f0503f414c86c4149eae38125636baaa680aba'
  is: '0x55b86321559451916575675a8a2e3985ff408b2e'
  says: the module stores this owner for the account
  for:
  - evidence-2
  - whose
- id: owner-code
  code: '0x55b86321559451916575675a8a2e3985ff408b2e'
  is: empty
  says: the owner has no code
  for:
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x55b86321559451916575675a8a2e3985ff408b2e'
  min: 1
  says: the owner has sent transactions, so its public key is on chain
  for:
  - evidence-2
  - notes
- id: c1
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 58
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: validateUserOp succeeds when ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: c2
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 62
  has: address recovered = ECDSA.recover(ethHash, sig);
  says: validateUserOp also tries the eth-signed hash
  for:
  - what
- id: c3
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 76
  has: if (owner == ECDSA.recover(hash, sig)) {
  says: isValidSignatureWithSender accepts when ECDSA recovers the stored owner
  for:
  - evidence-1
  - what
- id: s-install
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 29
  has: ecdsaValidatorStorage[msg.sender].owner = owner;
  says: onInstall stores the owner for the calling account
  for:
  - action
  - what
  - whose
- id: s-uninstall
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 35
  has: delete ecdsaValidatorStorage[msg.sender];
  says: onUninstall removes the account's owner, allowing uninstall
  for:
  - action
- id: change-root
  source: '0xbac849bb641841b44e965fb01a4bf5f074f84b4d'
  file: src/Kernel.sol
  line: 124
  has: function changeRootValidator(
  says: the Kernel implementation has changeRootValidator
  for:
  - action
  - justification
- id: upgrade
  source: '0xbac849bb641841b44e965fb01a4bf5f074f84b4d'
  file: src/Kernel.sol
  line: 146
  has: function upgradeTo(address _newImplementation) external payable onlyEntryPointOrSelfOrRoot {
  says: the account or its root validator can upgrade the implementation
  for:
  - notes
  - justification
- id: root-guard
  source: '0xbac849bb641841b44e965fb01a4bf5f074f84b4d'
  file: src/core/ValidationManager.sol
  line: 169
  has: revert RootValidatorCannotBeRemoved();
  says: uninstalling the root validator reverts, so the owner changes root first
  for:
  - action
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa3f0503f414c86c4149eae38125636baaa680aba'
  is: '500000000000000'
  says: the account holds 0.0005 ETH; the module holds none
  for:
  - notes
  - whose
- id: ecdsa-exec-installed
  call: "0xa3f0503f414c86c4149eae38125636baaa680aba"
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args: [2, "0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7", "0x"]
  is: true
  says: the ECDSAExecutor is installed as an executor of the account
  for: [what, evidence-3, justification, action, notes]
- id: ecdsa-exec-owner
  call: "0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7"
  fn: getOwner(address)(address)
  args: ["0xa3f0503f414c86c4149eae38125636baaa680aba"]
  is: "0x55b86321559451916575675a8a2e3985ff408b2e"
  says: the ECDSAExecutor's owner for this account is the same key as the root validator's
  for: [what, evidence-3, justification, notes]
- id: ecdsa-exec-recover
  source: "0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7"
  file: src/executor/ECDSAExecutor.sol
  line: 189
  has: "if (owner != ECDSA.recover(digest, signature)) {"
  says: the ECDSAExecutor executes for the account when ECDSA recovers its owner
  for: [what, evidence-3, notes]
- id: ecdsa-exec-call
  source: "0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7"
  file: src/executor/ECDSAExecutor.sol
  line: 193
  has: "return IERC7579Account(account).executeFromExecutor{value: msg.value}(mode, executionCalldata);"
  says: the ECDSAExecutor runs any execution on the account
  for: [what, notes]
- id: ownable-exec-installed
  call: "0xa3f0503f414c86c4149eae38125636baaa680aba"
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args: [2, "0x4fd8d57b94966982b62e9588c27b4171b55e8354", "0x"]
  is: true
  says: the OwnableExecutor is installed as an executor of the account
  for: [what, evidence-3, justification, action, notes]
- id: ownable-exec-owners
  call: "0x4fd8d57b94966982b62e9588c27b4171b55e8354"
  fn: getOwners(address)(address[])
  args: ["0xa3f0503f414c86c4149eae38125636baaa680aba"]
  is: ["0x55b86321559451916575675a8a2e3985ff408b2e"]
  says: the OwnableExecutor's only owner for this account is the same key
  for: [what, evidence-3, justification, notes]
- id: ownable-exec-check
  source: "0x4fd8d57b94966982b62e9588c27b4171b55e8354"
  file: src/OwnableExecutor/OwnableExecutor.sol
  line: 165
  has: "if (!accountOwners[ownedAccount].contains(msg.sender)) {"
  says: the OwnableExecutor executes for the account when one of its owners sends the call
  for: [what, evidence-3, notes]
- id: uninstall-executor
  source: "0xbac849bb641841b44e965fb01a4bf5f074f84b4d"
  file: src/Kernel.sol
  line: 453
  has: "_uninstallExecutor(IExecutor(module), deInitData);"
  says: the account or its root validator can uninstall an executor
  for: [action, notes]
sources:
- who: "skylenet:T-01a27bce-c74f-7105-abdb-3ce3fc27bff5"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: root ECDSAValidator 0x845adb2c and both executors (ECDSAExecutor line 189, OwnableExecutor line 165) answer to owner 0x55b8 at the block; changeRootValidator and uninstall exist"
  claims: "494704211d4809a17de3b7866c94d26c5b4ff2a4a4b0827ef034d296a4224152"
related: []
---

## What happens

This Kernel account's root validator checks one ECDSA owner key, and the same key owns its two executor modules, which run any call on the account. A quantum attacker who recovers that key moves the account's funds; changing the root validator alone leaves both executors open.

## Evidence

- The account's root validator is the [ECDSAValidator module](https://etherscan.io/address/0x845adb2c711129d4f3966735ed98a9f09fc4ce57#code), which accepts operations when ECDSA recovers the owner stored for the account.
- The account stores owner [0x55b8…8B2e](https://etherscan.io/address/0x55b86321559451916575675a8a2e3985ff408b2e), a plain account with no code that has sent transactions.
- The account has [ECDSAExecutor](https://etherscan.io/address/0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7#code) and [OwnableExecutor](https://etherscan.io/address/0x4fd8d57b94966982b62e9588c27b4171b55e8354#code) installed; each runs calls on it for that same key.

## Reviewer notes

### Mechanism

The account is a Kernel proxy (EIP-1967 implementation 0xbac849bb) whose root validator is the ECDSAValidator module 0x845adb2c (rootValidator() returns 0x01845adb2c...). ECDSAValidator.validateUserOp (lines 56-66) loads ecdsaValidatorStorage[msg.sender].owner (line 56) and accepts only when ECDSA.recover on the userOpHash (line 58) or its eth-signed form (line 62) equals the owner; isValidSignatureWithSender (lines 75-84) does the same for ERC-1271 (line 76). The module stores the account's owner (line 29) and deletes it on uninstall (line 35). The Kernel implementation has changeRootValidator (src/Kernel.sol line 124) and upgradeTo (line 146), callable by the account or its root validator; uninstalling the root validator reverts RootValidatorCannotBeRemoved (src/core/ValidationManager.sol line 169), so the account changes root before removing this validator. The account also has two executors: ECDSAExecutor 0xec2c96e7 runs executeFromExecutor when ECDSA recovers its owner from an EIP-712 request (lines 189, 193), and OwnableExecutor 0x4fd8d57b when an owner sends the call (line 165); both name 0x55b8 for this account. So the key acts through three paths; changeRootValidator alone closes only one. The ECDSAValidator is its only validator.

### Checks

- Header facts: this address alone, at block 26,600,000.
- Survey: ModuleInstalled and ModuleUninstalled logs from block 19,000,000 to 26,600,000 leave ECDSAValidator 0x845adb2c installed as the account's validator, with two executor modules; no passkey or post-quantum validator is installed.
- Upgrade path: the scaffold's question is settled: the implementation has upgradeTo (src/Kernel.sol line 146), callable by the account or its root validator; the proxy admin slot is empty.
- Team: the verified source names no team, so project stays empty.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-16: filed for issue #2963; code_url points at the implementation's Sourcify page, where its verified source is.
- 2026-12-16: confirmed by parithosh's agent (#2983); the card now names the two executors the same key owns, and the action removes them. MEDIUM stands: the owner fixes it by migrating its account.
