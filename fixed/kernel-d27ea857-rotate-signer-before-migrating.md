---
id: kernel-d27ea857-rotate-signer-before-migrating
format: 2
title: Kernel account's stored owner key stops counting if its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd27ea85777ec96b2e3dd411ad458e2f11b6724bd'
  name: Kernel
  code: verified
  code_url: https://etherscan.io/address/0xd6cedde84be40893d153be9d467cd6ad37875b28#code
  proxy_of: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  copies: 119406
  family: 36e61aedcb87898f3cec2244a4d36ad8
  upgradeable: 'yes'
value:
  usd: 1254
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Reinstall the validator with a new owner, or install another and change the root, before the owner's account
  takes real code.
evidence_level: source
checks:
- id: proxy
  code: '0xd27ea85777ec96b2e3dd411ad458e2f11b6724bd'
  is: contract
  bytes: 61
  says: the address is a 61-byte contract (an EIP-1967 minimal-proxy runtime)
  for:
  - notes
- id: implslot
  storage: '0xd27ea85777ec96b2e3dd411ad458e2f11b6724bd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d6cedde84be40893d153be9d467cd6ad37875b28'
  says: the implementation slot holds Kernel 0xd6cedde84be40893d153be9d467cd6ad37875b28
  for:
  - notes
- id: name
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 165
  - 166
  has: name = "Kernel"; version = "0.3.3";
  says: the implementation names itself Kernel 0.3.3
  for:
  - notes
- id: root
  call: '0xd27ea85777ec96b2e3dd411ad458e2f11b6724bd'
  fn: rootValidator()(bytes21)
  is: '0x01845adb2c711129d4f3966735ed98a9f09fc4ce57'
  says: 'the root validator is set: the validator type with address 0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  for:
  - notes
- id: vtype
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/types/Constants.sol
  line: 42
  has: VALIDATION_TYPE_VALIDATOR = ValidationType.wrap(0x01)
  says: type byte 0x01 is the validator type
  for:
  - notes
- id: dispatch
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  lines:
  - 319
  - 322
  has: ValidatorLib.getValidator(vId).validateUserOp(userOp, userOpHash)
  says: for a validator-type root the user-operation check is given to the validator named
  for:
  - notes
- id: vowner
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 56
  - 58
  has: address owner = ecdsaValidatorStorage[msg.sender].owner; bytes calldata sig = userOp.signature; if (owner
    == ECDSA.recover(userOpHash, sig))
  says: the user-operation check accepts only a signature that recovers to the stored owner
  for:
  - evidence-1
  - what
- id: v1271
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 75
  - 76
  has: address owner = ecdsaValidatorStorage[msg.sender].owner; if (owner == ECDSA.recover(hash, sig))
  says: the ERC-1271 check compares the same stored owner and never calls the signer's account
  for:
  - what
- id: vhook
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 93
  has: 'require(msgSender == ecdsaValidatorStorage[msg.sender].owner, "ECDSAValidator: sender is not owner");'
  says: a direct caller must be the stored owner or the check reverts
  for:
  - notes
- id: vinstall
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 26
  - 29
  has: address owner = address(bytes20(_data[0:20])); ecdsaValidatorStorage[msg.sender].owner = owner;
  says: installing the validator writes the owner from the install data (and reverts if one is already set)
  for:
  - action
  - justification
- id: vuninstall
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 33
  - 36
  has: delete ecdsaValidatorStorage[msg.sender];
  says: uninstalling the validator deletes the stored owner, so it can be installed again with a new one
  for:
  - action
  - justification
- id: owner
  call: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  fn: ecdsaValidatorStorage(address)(address)
  args:
  - '0xd27ea85777ec96b2e3dd411ad458e2f11b6724bd'
  is: '0xb028c6397ebc3b67f031730e31ec06ee0752eebf'
  says: the validator stores 0xb028c6397ebc3b67f031730e31ec06ee0752eebf as this account's owner
  for:
  - what
  - whose
- id: ownerkey
  code: '0xb028c6397ebc3b67f031730e31ec06ee0752eebf'
  is: empty
  says: the owner's account is an EOA (no code)
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xb028c6397ebc3b67f031730e31ec06ee0752eebf'
  is: 0
  says: the owner's account has never sent a transaction
  for:
  - evidence-2
  - justification
- id: guard
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 88
  - 95
  has: msg.sender != address(entrypoint) && msg.sender != address(this)
  says: module install, uninstall, root change and upgrade run only for the EntryPoint, the account itself, or a
    caller the root validator approves
  for:
  - action
  - justification
- id: plainrevert
  call: '0xd27ea85777ec96b2e3dd411ad458e2f11b6724bd'
  fn: execute(bytes32,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: a plain execute call from a random address reverts with the validator's sender-is-not-owner error
  for:
  - notes
- id: changeroot
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 135
  - 140
  has: function changeRootValidator( ValidationId _rootValidator, IHook hook, bytes calldata validatorData, bytes
    calldata hookData ) external payable onlyEntryPointOrSelfOrRoot
  says: changeRootValidator installs a validator and sets it as the root
  for:
  - action
  - justification
- id: installmod
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 334
  - 339
  has: function installModule(uint256 moduleType, address module, bytes calldata initData) external payable override
    onlyEntryPointOrSelfOrRoot
  says: installModule installs a module with its init data
  for:
  - action
- id: uninstallmod
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 429
  - 434
  has: function uninstallModule(uint256 moduleType, address module, bytes calldata deInitData) external payable
    override onlyEntryPointOrSelfOrRoot
  says: uninstallModule removes a module
  for:
  - notes
- id: upgradepath
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 157
  - 161
  has: function upgradeTo(address _newImplementation) external payable onlyEntryPointOrSelfOrRoot
  says: the implementation can be upgraded by the EntryPoint, the account, or a caller the root validator approves
  for:
  - upgradeable
- id: decode
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 243
  - 246
  has: (ValidationMode vMode, ValidationType vType, ValidationId vId) = ValidatorLib.decodeNonce(userOp.nonce);
    if (vType == VALIDATION_TYPE_ROOT) { vId = vs.rootValidator; }
  says: 'the nonce word names the check: the validator it embeds, or the root'
  for:
  - notes
- id: sel770
  selector: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: the code has the v0.7 validateUserOp entry point
  for:
  - notes
- id: sel760
  selector: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,bytes,bytes),bytes32)
  absent: true
  says: the code has no v0.6 validateUserOp entry point
  for:
  - notes
- id: optx1
  tx: '0xcb9e551dc4068d1373388b31957d21e63355b5d7fd699208b87b239e45780d7d'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the account's first operation ran through the v0.7 EntryPoint
  for:
  - notes
- id: optxlast
  tx: '0x139dc35f2ce917d1cb329febbab12d5ed18a7013ebc4c5afa323d573dbc4255c'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the account's last operation ran through the v0.7 EntryPoint
  for:
  - evidence-3
- id: op1
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0x910176681ee3df9cc85d77b190bda00bfc588cedee3cd25a65326e7536ca31f8'
  - '0x000000000000000000000000d27ea85777ec96b2e3dd411ad458e2f11b6724bd'
  from: 24375794
  to: 24377793
  has: 0000845adb2c711129d4f3966735ed98a9f09fc4ce57000000000000000000000000000000000000000000000000000000000000000000000000000000000001
  says: the first operation's nonce word embeds the validator address and it succeeded
  for:
  - notes
- id: oplast
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0xea7d27dbc3736a2a0af5b5c103c152f14c53e2b998bdc6e4222887639a9035d9'
  - '0x000000000000000000000000d27ea85777ec96b2e3dd411ad458e2f11b6724bd'
  from: 25419333
  to: 25421332
  has: 0000845adb2c711129d4f3966735ed98a9f09fc4ce57000000000000000000070000000000000000000000000000000000000000000000000000000000000001
  says: the last operation's nonce word embeds the validator address and it succeeded
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd27ea85777ec96b2e3dd411ad458e2f11b6724bd'
  is: '1255400603'
  says: the account holds 1,255.400603 USDT
  for:
  - evidence-3
  - what
  - whose
- id: recovergas
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: solady/utils/ECDSA.sol
  lines:
  - 60
  - 64
  has: gas(), // Amount of gas left for the transaction.
  says: the validator's recovery forwards all the gas left, no fixed 3,000
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151 as pinned: ecrecover returns nothing when the recovered account has real code'
  for:
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: 'EIP-3607: a transaction from an address with code is refused'
  for:
  - notes
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: 0x
  says: EntryPoint v0.7 handleOps accepts a coded caller (Multicall3), so an owner can send its own operation
  for:
  - what
  - justification
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: The card is a sound migration notice with every claim backed. All 31 re-run checks match their says and the header facts re-read clean. The mechanism is read end to end: the 61-byte proxy shape, the type-0x01 root validator dispatch, the ECDSAValidator's recover-and-compare against the stored owner (a plain key, nonce 0, my own gateway reads agree), rotation only through EntryPointOrSelfOrRoot paths that need the owner's signature, and all eight operations' nonce words embedding this validator. The unfixed no-vouch line is right: the validator only recovers, never calls the owner's code, and a bundler's validation of a signer that is not the sender never runs the signer's code first, so the amendment's vouch cannot be set. INFORMATIONAL funds-locked follows the migration-notice rubric; nothing breaks unless the owner's own account takes real code."
  claims: "01669a05ee6614710f00b42269d36577b29b3d07141c02ba8b5c278e87d925dd"
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself (check handleops-open), so its wallet runs first and vouches for the signature; the owner is its sender."
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first.; checks re-ran on the node at the block"
  claims: "b9a75ac3f6c3df92df5453c9ae75fb43d7b9738d2ba06976de790c17a34cbfa1"
related: [kernel-147c622b-7702-own-key-only]
---

## What happens

The account's validator accepts only one ECDSA key, the owner it has stored. If the owner's account takes real code, the owner can bundle its own operation on EntryPoint v0.7, so its coded wallet runs first and vouches; an EIP-7702 delegation keeps working. The account holds 1,255.40 USDT.

## Evidence

- [The validator](https://etherscan.io/address/0x845adb2c711129d4f3966735ed98a9f09fc4ce57#code) accepts a user operation only when the signature recovers to the owner key it has stored.
- [The owner key it stores](https://etherscan.io/address/0xb028c6397ebc3b67f031730e31ec06ee0752eebf) belongs to an account that has never sent a transaction.
- [Its last operation](https://etherscan.io/tx/0x139dc35f2ce917d1cb329febbab12d5ed18a7013ebc4c5afa323d573dbc4255c) signed in block 25,421,332; the account holds 1,255.400603 USDT.

## Reviewer notes

### Mechanism

The account is a 61-byte EIP-1967 minimal proxy; its implementation slot holds Kernel 0.3.3 at 0xd6cedde84be40893d153be9d467cd6ad37875b28. rootValidator() returns 0x01 - the validator type (Constants.sol line 42) - with 0x845adb2c711129d4f3966735ed98a9f09fc4ce57, a verified ECDSAValidator. ValidationManager (lines 319-322) gives it the user-operation check. Its validateUserOp (lines 56-58) accepts only when ECDSA.recover(userOpHash, sig) returns ecdsaValidatorStorage[msg.sender].owner; isValidSignatureWithSender (75-76) compares the same owner, and preCheck (93) requires a direct caller to be it. The owner was written at install (lines 28-29) and is 0xb028c6397ebc3b67f031730e31ec06ee0752eebf, an EOA that has never sent a transaction (nonce 0). Every operation's nonce word embeds this validator address, so all eight ran through it. Rotation runs through uninstallModule and installModule (Kernel.sol 429-436, 334-339; uninstall deletes the owner, install writes the new one, ECDSAValidator lines 33-36, 28-29), or installModule of another validator plus changeRootValidator (135-140) - all onlyEntryPointOrSelfOrRoot (88-95): the EntryPoint, the account, or a caller the root approves - and the root approves only its stored owner. Once the owner's account takes real code the stored key stops counting, so no signature passes and nobody can rotate: the account's 1,255.400603 USDT locks. The owner can send EntryPoint v0.7 handleOps itself (check handleops-open), so its coded wallet runs first and vouches for the signature: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999; 119,406 addresses run this code.
- Ruled out: the copied fault: the account is an EIP-1967 proxy, not an EIP-7702 delegation, and its root validator was set at creation (the install operation emitted ModuleInstalled and RootValidatorUpdated naming it).
- Covered by the amended text: the owner can bundle its own operation on EntryPoint v0.7 (check handleops-open), so its coded wallet runs first and vouches for its signature.
- Ruled out: another check path: plain calls run preCheck (line 93) and revert for a non-owner; every operation's nonce word embeds this validator; the only other caller past the guard is the owner, which has never sent a transaction.
- Ruled out: A fixed-gas failure: the validator's recover forwards all gas (staticcall(gas(), ...)); the dossier lists no replay of this account's transactions.
- Ruled out: a signature re-checked later: signatures are checked only at use time in user-operation validation and ERC-1271; no voucher, channel or fraud-proof path exists.
- Ruled out: Other copies of this code are their own rows; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged by the sender ruling: the owner can bundle its own operation; covered, moves to fixed/.
