---
id: kernel-e5e448a2-signed-shortcut-lost
format: 2
title: Kernel account owner with real code loses signing but keeps direct calls
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code; it can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5e448a27353a5e6239deea9dd7f953a3cd2be01'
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
impact: liveness
action: Keep acting by direct calls once your account takes real code, or install a fresh validator with a new owner
  key before that.
evidence_level: source
checks:
- id: code-acct
  code: '0xe5e448a27353a5e6239deea9dd7f953a3cd2be01'
  is: contract
  bytes: 61
  says: the account is a 61-byte contract (a minimal proxy), not an EIP-7702 delegation
  for:
  - notes
- id: impl-slot
  storage: '0xe5e448a27353a5e6239deea9dd7f953a3cd2be01'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d6cedde84be40893d153be9d467cd6ad37875b28'
  says: the proxy's implementation slot points at the verified Kernel 0.3.3 logic
  for:
  - proxy_of
- id: root
  call: '0xe5e448a27353a5e6239deea9dd7f953a3cd2be01'
  fn: rootValidator()(bytes21)
  is: '0x01845adb2c711129d4f3966735ed98a9f09fc4ce57'
  says: the root validator id names the ECDSA validator module (type byte 0x01), not the zero own-key type
  for:
  - evidence-1
  - what
- id: rootop
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 244
  - 246
  has: if (vType == VALIDATION_TYPE_ROOT) { vId = vs.rootValidator; }
  says: a root-mode user operation is checked by the stored root validator, here the module
  for:
  - what
- id: valbranch
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  lines:
  - 319
  - 323
  has: ValidatorLib.getValidator(vId).validateUserOp(userOp, userOpHash)
  says: a root id naming a validator module is checked by that module, not by the own-key branch
  for:
  - what
- id: nonce1
  call: '0xe5e448a27353a5e6239deea9dd7f953a3cd2be01'
  fn: currentNonce()(uint32)
  is: '1'
  says: the account's validation nonce is 1, as initialize leaves it after installing the root validator
  for:
  - notes
- id: initcall
  call: '0xe5e448a27353a5e6239deea9dd7f953a3cd2be01'
  fn: initialize(bytes21,address,bytes,bytes,bytes[])()
  args:
  - '0x01abababababababababababababababababababab'
  - '0x0000000000000000000000000000000000000000'
  - 0x
  - 0x
  - []
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x0dc149f0'
  says: initialize reverts AlreadyInitialized at the block, so no first caller can install its own validator
  for:
  - notes
- id: recover-op
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 56
  - 63
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: validateUserOp accepts an operation only when ECDSA recovers the owner stored for the calling account
  for:
  - evidence-1
  - what
- id: recover-1271
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 75
  - 81
  has: if (owner == ECDSA.recover(hash, sig)) {
  says: signature checks accept only when ECDSA recovers the same stored owner
  for:
  - what
- id: owner-store
  storage: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  slot: '0x6ec8bacc3510b449c2233ced5932dfb3c00a7b99888015ee5471893678116b20'
  is: '0x0000000000000000000000007c80dfd580c349c3ff64ad7ff8ba9872b8abd326'
  says: the owner stored for this account is 0x7c80dfd580c349c3ff64ad7ff8ba9872b8abd326
  for:
  - evidence-1
  - what
- id: owner-eoa
  code: '0x7c80dfd580c349c3ff64ad7ff8ba9872b8abd326'
  is: empty
  says: the stored owner key is an account without code, so its signatures recover at the block
  for:
  - whose
- id: owner-nonce
  nonce: '0x7c80dfd580c349c3ff64ad7ff8ba9872b8abd326'
  is: 0
  says: the stored owner key has never sent a transaction itself
  for:
  - notes
- id: precheck
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 93
  has: require(msgSender == ecdsaValidatorStorage[msg.sender].owner
  says: the module's hook entry approves a direct call whose sender address is the stored owner, with no signature
  for:
  - action
  - justification
  - what
- id: gate
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 88
  - 104
  has: msg.sender != address(entrypoint) && msg.sender != address(this)
  says: execute, module changes and upgrades accept the EntryPoint or the account; any other caller must pass the
    root validator's hook check
  for:
  - upgradeable
  - what
- id: ownerexec
  call: '0xe5e448a27353a5e6239deea9dd7f953a3cd2be01'
  fn: execute(bytes32,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x07041776f5007aca2a54844f50503a18a72a8b680000000000000000000000000000000000000000000000000000000000000000313ce567'
  from: '0x7c80dfd580c349c3ff64ad7ff8ba9872b8abd326'
  is: 0x
  says: the owner's direct call to the account's execute succeeds at the block
  for:
  - action
  - justification
  - what
- id: otherexec
  call: '0xe5e448a27353a5e6239deea9dd7f953a3cd2be01'
  fn: execute(bytes32,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x07041776f5007aca2a54844f50503a18a72a8b680000000000000000000000000000000000000000000000000000000000000000313ce567'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'ECDSAValidator: sender is not owner'
  says: a direct call from any other address is refused
  for:
  - what
- id: install-once
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 27
  - 29
  has: revert AlreadyInitialized(msg.sender)
  says: the owner is written once at install and a second install reverts, so the key cannot be re-set on the same
    module
  for:
  - action
- id: reinstall
  call: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  fn: onInstall(bytes)
  args:
  - '0x2222222222222222222222222222222222222222'
  from: '0xe5e448a27353a5e6239deea9dd7f953a3cd2be01'
  reverts: true
  says: installing the same module again for this account reverts at the block
  for:
  - notes
- id: unroot
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  lines:
  - 183
  - 187
  has: revert RootValidatorCannotBeRemoved();
  says: the root validator cannot be uninstalled
  for:
  - notes
- id: changeroot
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 135
  - 155
  has: _setRootValidator(_rootValidator);
  says: changeRootValidator sets a validator or permission as the account's root, installing it when new
  for:
  - action
  - justification
- id: installmod
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 334
  - 337
  has: function installModule(uint256 moduleType, address module, bytes calldata initData)
  says: a fresh validator module is installed through the same account governance
  for:
  - notes
- id: upgrade
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 157
  - 161
  has: sstore(ERC1967_IMPLEMENTATION_SLOT, _newImplementation)
  says: upgradeTo writes the proxy's implementation slot, so the logic is upgradeable through the account's own
    governance
  for:
  - upgradeable
- id: types
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/types/Constants.sol
  lines:
  - 40
  - 41
  has: VALIDATION_TYPE_7702 = ValidationType.wrap(0x00)
  says: the own-key check's type is 0x00, the zero root, which this account's root id is not
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: bal-usat
  call: '0x07041776f5007aca2a54844f50503a18a72a8b68'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe5e448a27353a5e6239deea9dd7f953a3cd2be01'
  is: '1107983285'
  says: the account holds 1,107.983285 USAT
  for:
  - evidence-3
  - whose
- id: bal-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe5e448a27353a5e6239deea9dd7f953a3cd2be01'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: optx
  tx: '0x64b3a37437c8a03dc2903fa052dd36406a525c9633e4f009cfeb994a8b2af2d1'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a bundle carrying this account's user operation went through EntryPoint v0.7 in May 2026
  for:
  - evidence-2
- id: opok
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0x61abbca3e73b496410eb2dc37295b93228324f2bd69c7ff0649d07a121a644c4'
  - '0x000000000000000000000000e5e448a27353a5e6239deea9dd7f953a3cd2be01'
  from: 25102504
  to: 25102504
  count: 1
  has: 000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000009f6ee6401582000000000000000000000000000000000000000000000000000000000000520b8
  says: the account's user operation with nonce 2 succeeded, its signature accepted
  for:
  - evidence-2
  - whose
- id: created
  tx: '0x03e8e9c883468c3cd57e34d85863d0087f2d5967b7502bc880c66aeca37df122'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the account was created through EntryPoint v0.7 in May 2026
  for:
  - notes
- id: valinit
  call: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  fn: isInitialized(address)(bool)
  args:
  - '0xe5e448a27353a5e6239deea9dd7f953a3cd2be01'
  is: true
  says: the validator module holds an installed owner for this account
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: "entrypoint"
  bytecode: "0xd6cedde84be40893d153be9d467cd6ad37875b28"
  has: "71727de22e5e9d8baf0edac6f37da032"
  says: "the account's code names EntryPoint v0.7"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.7 takes handleOps from a caller with code"
  for:
  - what
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: The card is a sound PQ-19 candidate. All 30 re-run checks match their says, the header facts re-read clean, and the deciding claims carry the strongest evidence: the owner's direct execute succeeds and a stranger's reverts (on-chain eth_calls), the root validator is the type-0x01 ECDSAValidator module so the own-key 7702 branch never runs, and the module accepts only recoveries matching the stored owner (a plain key, no code, nonce 0 - my own gateway reads agree). PQ-19 is the right pattern: the holder keeps doing the same acts by direct calls through preCheck, which needs no signature, so nothing locks (liveness). Staying a candidate with its two open questions (installed executor or fallback modules; other priced assets) is correct rather than guessing."
  claims: "1d9809c2e16a18cbb087d46265f03e55ceb721d87b572230f659b4f82bb6790b"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the root validator module recovers the stored owner; the owner is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "7f466c0c2f2363d189cac26ecf595a9c33b721e86476e58bde65551308879374"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner signs its own operation and can send handleOps itself on EntryPoint v0.7, so its wallet vouches first: covered."
  claims: "faf81d704ee72c41ec9071280d0f00f83b8dbb9e5ea353a378f0e9d890b51382"
related: []
---

## What happens

This Kernel account's operations and signature checks succeed only when ECDSA recovers its stored owner, who can also call it directly. An owner whose account takes real code can send its operation itself through EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x845adb2c711129d4f3966735ed98a9f09fc4ce57#code) accepts an operation only when ECDSA recovers the owner stored for this account.
- A [user operation](https://etherscan.io/tx/0x64b3a37437c8a03dc2903fa052dd36406a525c9633e4f009cfeb994a8b2af2d1) signed by the owner moved 116.477352 USAT out of this account in May 2026.
- The [account](https://etherscan.io/address/0xe5e448a27353a5e6239deea9dd7f953a3cd2be01) holds 1,107.983285 USAT and no ETH.

## Reviewer notes

### Mechanism

0xe5e448a2 is a 61-byte minimal proxy pointing at Kernel 0.3.3 (0xd6cedde8). rootValidator() is 0x01845adb2c: type byte 0x01, a validator module (0x845adb2c), so Kernel's validateUserOp asks that module directly (ValidationManager 319-323) and the own-key 7702 branch (337-339) never runs. The module is Kernel's ECDSAValidator: onInstall (lines 27-29) stores one owner per account and reverts AlreadyInitialized on a second install; no setter. validateUserOp (56-63) and isValidSignatureWithSender (75-81) accept only when solady ECDSA.recover of the hash equals the stored owner 0x7c80dfd5; that key is an EOA without code. Under EIP-8151 recover returns nothing once the owner's account holds real code, while an EIP-7702 delegation still recovers. Kernel's onlyEntryPointOrSelfOrRoot (Kernel.sol 88-104) sends every other caller to the root validator as a hook; the module's preCheck (line 93) only requires the caller's address to be the stored owner, no signature: the owner's direct execute succeeds at the block, a stranger's reverts. The owner can therefore still drive the account (execute, module changes, upgradeTo) by direct call after taking real code. The root validator cannot be uninstalled (RootValidatorCannotBeRemoved) or re-keyed; replacing the key means installing a fresh validator and making it root (Kernel.sol 135-155). initialize reverts AlreadyInitialized (Kernel.sol 112-115), so no first caller can take it. The owner signs its own operation and can send handleOps itself on EntryPoint v0.7, so its own wallet runs first and vouches.

### Checks

- Header facts: this address alone, at block 26,438,999; 119,406 addresses run this code.
- Ruled out: an ERC-1271 branch for an owner with code: the validator compares ECDSA recoveries only (lines 56-84).
- Ruled out: re-keying the same module: onInstall reverts AlreadyInitialized and the root validator cannot be uninstalled; a rotation needs a fresh validator module.
- Ruled out: the owner key being forgeable by a quantum computer (it signed on-chain): a wallet-owner-keys exposure, a second issue for the reader to add; this card is the EIP-8151 notice.
- Ruled out: the entry point's own exposure is another row's, not this account's.

### Questions

- Does this account have an executor or fallback module installed beside its root validator? Its ModuleInstalled events would show; an executor could move the balance without the owner.
- Does the account hold any asset beside USAT and ETH? Its token receipt events would show.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
