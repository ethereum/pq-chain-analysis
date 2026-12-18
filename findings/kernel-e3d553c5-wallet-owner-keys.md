---
id: kernel-e3d553c5-wallet-owner-keys
format: 2
title: Kernel account checks every operation against one ECDSA owner key
status: confirmed
severity: MEDIUM
justification: A quantum attacker who recovers the owner key from its on-chain signatures can spend the account's
  funds.
category: quantum-exposure
pattern: PQ-12
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3d553c589171d0bfc1b54c2938ae6fa28727c60'
  name: Kernel
  code: verified
  code_url: https://etherscan.io/address/0xd6cedde84be40893d153be9d467cd6ad37875b28#code
  proxy_of: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  copies: 119406
  family: 36e61aedcb87898f3cec2244a4d36ad8
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-loss
action: Install a post-quantum validator, change the account's root validator to it, then remove the ECDSA validator.
evidence_level: source
checks:
- id: proxy-code
  code: '0xe3d553c589171d0bfc1b54c2938ae6fa28727c60'
  is: contract
  bytes: 61
  says: 'the account is 61 bytes of real code: a minimal proxy that reads the EIP-1967 slot and delegatecalls the
    logic, not an EIP-7702 delegation'
  for:
  - notes
- id: impl-slot
  storage: '0xe3d553c589171d0bfc1b54c2938ae6fa28727c60'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  says: the account's EIP-1967 slot names the verified Kernel 0.3.3 logic contract
  for:
  - notes
- id: root
  call: '0xe3d553c589171d0bfc1b54c2938ae6fa28727c60'
  fn: rootValidator()(bytes21)
  is: '0x01845adb2c711129d4f3966735ed98a9f09fc4ce57'
  says: 'the stored root validator is type 0x01, a validator module: the ECDSAValidator module, not the account''s
    own key'
  for:
  - what
- id: installed
  call: '0xe3d553c589171d0bfc1b54c2938ae6fa28727c60'
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args:
  - '1'
  - '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  - 0x
  is: true
  says: the ECDSAValidator module is installed on the account
  for:
  - what
- id: cnonce
  call: '0xe3d553c589171d0bfc1b54c2938ae6fa28727c60'
  fn: currentNonce()(uint32)
  is: '1'
  says: 'the account''s validation nonce is 1, which initialize sets: the account is initialized and its root was
    installed once'
  for:
  - what
- id: owner
  call: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  fn: ecdsaValidatorStorage(address)(address)
  args:
  - '0xe3d553c589171d0bfc1b54c2938ae6fa28727c60'
  is: '0x40e9bca4d8832c3feb8e61683b8ceaf7319eff5d'
  says: the module stores this owner address for the account
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: owner-code
  code: '0x40e9bca4d8832c3feb8e61683b8ceaf7319eff5d'
  is: empty
  says: the owner is a plain account with no code
  for:
  - what
- id: owner-nonce
  nonce: '0x40e9bca4d8832c3feb8e61683b8ceaf7319eff5d'
  is: '0'
  says: 'the owner has never sent a transaction: its key is exposed on chain only through the account''s operation
    signatures'
  for:
  - what
- id: rec-uop
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 58
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: validateUserOp accepts only when ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: rec-eth
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 62
  has: address recovered = ECDSA.recover(ethHash, sig);
  says: the eth-signed retry compares the recovery with the same owner
  for:
  - evidence-1
  - what
- id: rec-1271
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 76
  has: if (owner == ECDSA.recover(hash, sig)) {
  says: isValidSignatureWithSender, which the account's ERC-1271 path reaches, accepts only the stored owner
  for:
  - evidence-1
  - what
- id: set-once
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 26
  - 31
  has: ecdsaValidatorStorage[msg.sender].owner = owner;
  says: onInstall stores the owner once for the calling account; only uninstall deletes it
  for:
  - what
- id: rootmode
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 243
  - 246
  has: vId = vs.rootValidator;
  says: a validation type of 0x00 in the operation's nonce makes the account validate against the stored root validator
  for:
  - what
- id: modcall
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  lines:
  - 319
  - 323
  has: if (vType == VALIDATION_TYPE_VALIDATOR) {
  says: a validator-type root is checked by the module's validateUserOp, not by an own-key recovery
  for:
  - what
- id: ownkey-branch
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  lines:
  - 337
  - 339
  has: '} else if (vType == VALIDATION_TYPE_7702) {'
  says: the own-key check runs only under validation type 0x00 with no module, which this account's root (0x01)
    never is
  for:
  - notes
- id: ownkey-verify
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  lines:
  - 538
  - 540
  has: ECDSA.recover(hash, sig) == address(this)
  says: the own-key branch recovers and compares with the account's own address
  for:
  - notes
- id: types
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/types/Constants.sol
  lines:
  - 40
  - 43
  has: ValidationType constant VALIDATION_TYPE_VALIDATOR = ValidationType.wrap(0x01);
  says: root and the 7702 type share 0x00; a validator root is 0x01 and a permission root 0x02
  for:
  - notes
- id: changeroot
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 135
  - 140
  has: function changeRootValidator(
  says: the account or the entry point can change the root validator
  for:
  - action
  - what
- id: roottype-guard
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 145
  - 147
  has: vType != VALIDATION_TYPE_VALIDATOR && vType != VALIDATION_TYPE_PERMISSION
  says: changeRootValidator reverts unless the new root is a validator (0x01) or permission (0x02), so the root
    can never become the own-key type
  for:
  - action
  - what
- id: installmod
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 334
  - 335
  has: function installModule(uint256 moduleType, address module, bytes calldata initData)
  says: the account can install a new validator module first
  for:
  - action
  - what
- id: init-once
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 112
  - 114
  has: revert AlreadyInitialized();
  says: initialize reverts once a root is set or the account holds delegation code, so the root was installed once
  for:
  - notes
- id: uninstall-guard
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  lines:
  - 184
  - 187
  has: revert RootValidatorCannotBeRemoved();
  says: uninstalling the root validator reverts, so the account must change root before removing this one
  for:
  - action
  - what
- id: tx-create
  tx: '0xc14e2fa263d097e29b5fbe0a54fb80e7520d79a85b3c23ee72fb0e5f4d50a1fd'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the account's creation transaction through entry point v0.7 succeeded
  for:
  - evidence-2
- id: createop
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0xbe2e8404f297116ebdf7f786873a752bd41048381bad56b11dc5fa2ca4530811'
  - '0x000000000000000000000000e3d553c589171d0bfc1b54c2938ae6fa28727c60'
  from: 25053326
  to: 25053326
  count: 1
  has: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000003527c24829c4000000000000000000000000000000000000000000000000000000000004dc0c'
  says: the creation user operation (nonce 0) succeeded; its event carries success 1 and nonce 0
  for:
  - what
  - whose
- id: lastop
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0x2d8e35ff8236a56768c44ada504a7c9cad9bd5b0892be5f8c98bb9d9fc6f28b1'
  - '0x000000000000000000000000e3d553c589171d0bfc1b54c2938ae6fa28727c60'
  from: 25102111
  to: 25102111
  count: 1
  has: '0x000000000000000000000000000000000000000000000000000000000000006100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000005a205197651f9000000000000000000000000000000000000000000000000000000000004b9b7'
  says: the 98th and last user operation (nonce 97 in the event) succeeded at block 25,102,111; the account has
    been quiet since
  for:
  - evidence-3
  - justification
  - what
- id: rootset
  logs: '0xe3d553c589171d0bfc1b54c2938ae6fa28727c60'
  topic: '0x6789ec0c85d6458d897a36a70129b101f8b4d84c6e218046c3107373dbcbae88'
  from: 25053326
  to: 25053326
  count: 1
  has: 01845adb2c711129d4f3966735ed98a9f09fc4ce57
  says: the creation operation set the ECDSAValidator module as the account's root validator
  for:
  - evidence-2
- id: ownerreg
  logs: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  topic: '0xa5e1f8b4009110f5525798d04ae2125421a12d0590aa52c13682ff1bd3c492ca'
  topics:
  - '0x000000000000000000000000e3d553c589171d0bfc1b54c2938ae6fa28727c60'
  - '0x00000000000000000000000040e9bca4d8832c3feb8e61683b8ceaf7319eff5d'
  from: 25053326
  to: 25053326
  count: 1
  says: the module registered owner 0x40e9bca4… for this account in the creation operation
  for:
  - evidence-2
- id: modinst
  logs: '0xe3d553c589171d0bfc1b54c2938ae6fa28727c60'
  topic: '0xd21d0b289f126c4b473ea641963e766833c2f13866e4ff480abd787c100ef123'
  from: 25053326
  to: 25053326
  count: 1
  has: 845adb2c711129d4f3966735ed98a9f09fc4ce57
  says: the only module ever installed on the account is the ECDSAValidator module, type 1, at creation
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe3d553c589171d0bfc1b54c2938ae6fa28727c60'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-167"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok, and the deciding facts were independently re-read at the block: the account is 61 bytes of real code (minimal proxy, not a delegation), its root validator is the ECDSAValidator module (type 0x01), the stored owner 0x40e9bca4... has no code and zero nonce, and the account holds no ETH. The copied own-key fault is unreachable (root type 0x00 only; both setters refuse it; initialize ran), so the refile under PQ-12 wallet-owner-keys fits: the module's single ECDSA owner key is exposed on chain through the account's 98 signed user operations, the fix is the owner migrating or the wallet moving to a post-quantum validator, and MEDIUM matches the rubric (fix = owners migrating their accounts). No duplicate: the other PQ-12 card on this code is another address under another issue."
  claims: "8ec8f33ea3332e0ccf64da34268edc94d3954a15eb5f465f8827145655d423db"
related: []
---

## What happens

This Kernel account's root validator module checks one ECDSA owner key for every operation and signature. A quantum attacker who recovers that key can sign operations and spend the account's funds; the owner can move the account to a post-quantum validator first.

## Evidence

- Its [root validator module](https://etherscan.io/address/0x845adb2c711129d4f3966735ed98a9f09fc4ce57#code) only accepts an operation when ECDSA recovers the owner it stores.
- Its [creation operation](https://etherscan.io/tx/0xc14e2fa263d097e29b5fbe0a54fb80e7520d79a85b3c23ee72fb0e5f4d50a1fd) registered owner 0x40e9bca4… and set the module as root.
- Its 98th and last operation was [this one](https://etherscan.io/tx/0x4c6712e824064e5653417363dc2685f7d658555751465cca171554759d36a5c7); the account holds no ETH.

## Reviewer notes

### Mechanism

This address is 61 bytes of real code — a minimal proxy whose EIP-1967 slot names the verified Kernel 0.3.3 logic (0xd6cedde8…), deployed by a user operation at block 25,053,326, not an EIP-7702 delegation. rootValidator() returns 0x01845adb2c…: a validator id (type byte 0x01) for the ECDSAValidator module, installed at creation. validateUserOp (onlyEntryPoint) reads the operation's nonce; validation type 0x00 in the nonce validates against the stored root validator (Kernel.sol 243-246), which dispatches to the module's validateUserOp (ValidationManager.sol 319-323). The module loads ecdsaValidatorStorage[msg.sender].owner and accepts only when ECDSA.recover(userOpHash, sig) or ECDSA.recover(ethHash, sig) equals that owner (ECDSAValidator.sol 50-66). The owner is written once in onInstall (26-31), cleared only by uninstall (33-36); nothing else writes it. All 98 operations (nonces 0-97) validated this way: the only ModuleInstalled event in their blocks is the ECDSAValidator module at creation, RootValidatorUpdated fires only there, and installs and root changes need the entry point or the account itself, which sends no transactions. The owner 0x40e9bca4… has no code and never sent a transaction, so its key is exposed on chain only through those operation signatures.

### Checks

- Header facts: this address alone, at block 26,438,999; 119,406 addresses run this code.
- Ruled out: The row's old fault (the own key stops counting when the account takes logic as real code): unreachable — that check runs only under validation type 0x00 (ValidationManager.sol 337-339, 538-540), the stored root is type 0x01, and both setters (Kernel.sol 119-121, 145-147) refuse any other type; initialize ran (currentNonce 1).
- Ruled out: An ERC-1271 fallback to the owner's contract: the module only tries ECDSA.recover against the stored owner (ECDSAValidator.sol 50-66, 69-85).
- Ruled out: Another validator, executor or hook: the only ModuleInstalled event in the account's 98 operation blocks is the ECDSAValidator module at creation; installs need the entry point or the account, which sends no transactions.
- Ruled out: The root changing after creation: the only RootValidatorUpdated event is in the creation operation.
- Ruled out: The owner key being a contract or unset: it has no code and never sent a transaction.
- Ruled out: No break of its own with nobody acting: the module recovers the owner, a plain account, so ecrecover works as today; the dossier lists no replay.
- Ruled out: Beside this card: if the owner's account takes logic as real code, the module refuses its signature — a stored-key notice the amended EIP-8151 vouches against.
- Ruled out: Tokens the study's price list does not cover: it covers none here, so the card claims only that the account holds no ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
