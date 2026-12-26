---
id: kernel-e9b7b487-signed-shortcut-lost
format: 2
title: Kernel account's signed paths stop when its owner's account takes code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9b7b487762cd20f07fd9d7683b53547b9fd6373'
  name: Kernel
  code: verified
  code_url: https://etherscan.io/address/0xd6cedde84be40893d153be9d467cd6ad37875b28#code
  proxy_of: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  copies: 119406
  family: 36e61aedcb87898f3cec2244a4d36ad8
  upgradeable: 'yes'
value:
  usd: 3014
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep the delegation, fund the owner for direct calls, or install a validator that does not use it and make
  it root, first.
evidence_level: source
checks:
- id: root
  call: '0xe9b7b487762cd20f07fd9d7683b53547b9fd6373'
  fn: rootValidator()(bytes21)
  is: '0x01845adb2c711129d4f3966735ed98a9f09fc4ce57'
  says: the root validation is set to the ECDSA validator module (type byte 0x01)
  for:
  - what
- id: installed
  call: '0xe9b7b487762cd20f07fd9d7683b53547b9fd6373'
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args:
  - 1
  - '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  - 0x
  is: true
  says: the ECDSA validator module is installed on the account
  for:
  - what
- id: owner
  call: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  fn: ecdsaValidatorStorage(address)(address)
  args:
  - '0xe9b7b487762cd20f07fd9d7683b53547b9fd6373'
  is: '0x5e99a3d0b48fcc991ab3be2278d668de18da554d'
  says: the module stores this plain account as the account's owner
  for:
  - what
  - whose
- id: ownercode
  code: '0x5e99a3d0b48fcc991ab3be2278d668de18da554d'
  is: empty
  says: the owner account has no code today
  for:
  - whose
- id: ownernonce
  nonce: '0x5e99a3d0b48fcc991ab3be2278d668de18da554d'
  is: 0
  says: the owner has never sent a transaction, so its key is presumed live
  for:
  - whose
- id: ownerbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5e99a3d0b48fcc991ab3be2278d668de18da554d'
  is: 0
  says: the owner holds no ETH for gas
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe9b7b487762cd20f07fd9d7683b53547b9fd6373'
  is: 34988610361524028
  says: what the account holds
  for:
  - evidence-3
  - what
  - whose
- id: s-install
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 29
  has: ecdsaValidatorStorage[msg.sender].owner = owner;
  says: onInstall sets the per-account owner address
  for:
  - what
- id: valrec
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 58
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: an operation passes only when ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: val1271
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 76
  has: if (owner == ECDSA.recover(hash, sig)) {
  says: a signature reply accepts only a recovered owner
  for:
  - what
- id: precheck
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 87
  - 93
  has: 'require(msgSender == ecdsaValidatorStorage[msg.sender].owner, "ECDSAValidator: sender is not owner");'
  says: preCheck approves a direct call when its sender is the stored owner, with no signature
  for:
  - evidence-2
  - what
- id: ishook
  call: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  fn: isModuleType(uint256)(bool)
  args:
  - 4
  is: true
  says: the module is also a hook, so the account's guard runs its preCheck on direct calls
  for:
  - what
- id: execok
  call: '0xe9b7b487762cd20f07fd9d7683b53547b9fd6373'
  data: '0xe9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000034e9b7b487762cd20f07fd9d7683b53547b9fd63730000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5e99a3d0b48fcc991ab3be2278d668de18da554d'
  is: 0x
  says: a correctly encoded execute(bytes32,bytes) from the owner succeeds with no signature
  for:
  - justification
  - what
- id: execfail
  call: '0xe9b7b487762cd20f07fd9d7683b53547b9fd6373'
  data: '0xe9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000034e9b7b487762cd20f07fd9d7683b53547b9fd63730000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'ECDSAValidator: sender is not owner'
  says: the same call from another sender is refused by the owner check
  for:
  - what
- id: rootuop
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 244
  - 246
  has: if (vType == VALIDATION_TYPE_ROOT) { vId = vs.rootValidator; }
  says: a root-validated operation is sent to the stored root validator
  for:
  - what
- id: valbranch
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  line: 322
  has: ValidationData.wrap(ValidatorLib.getValidator(vId).validateUserOp(userOp, userOpHash))
  says: the account's logic hands the operation to the chosen validator
  for:
  - what
- id: valinstall
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  line: 408
  has: result = validator.isValidSignatureWithSender(address(this), digest, enableSig);
  says: an enable-mode signature goes to the root validator the same way
  for:
  - what
- id: sig1271
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  line: 444
  has: return validator.isValidSignatureWithSender(msg.sender, _toWrappedHash(hash, isReplayable), sig);
  says: a signature reply goes to the chosen validator the same way
  for:
  - what
- id: guard
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 88
  - 92
  has: msg.sender != address(entrypoint) && msg.sender != address(this)
  says: direct calls, module changes and upgrades admit the entry point and the account itself
  for:
  - what
- id: guardhook
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  line: 93
  has: if (validator.isModuleType(4)) {
  says: any other caller runs the root validator's hook check
  for:
  - what
- id: changeroot
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 135
  - 140
  has: function changeRootValidator( ValidationId _rootValidator, IHook hook, bytes calldata validatorData, bytes
    calldata hookData ) external payable onlyEntryPointOrSelfOrRoot {
  says: the root validator can be replaced by the entry point, the account itself or the root validator
  for:
  - action
- id: installmod
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 334
  - 338
  has: function installModule(uint256 moduleType, address module, bytes calldata initData) external payable override
    onlyEntryPointOrSelfOrRoot
  says: modules are installed under the same guard
  for:
  - action
- id: rootdel
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  lines:
  - 185
  - 187
  has: if (vId == state.rootValidator) { revert RootValidatorCannotBeRemoved(); }
  says: the root validator cannot be removed, only replaced
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  bytecode: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  has: '71727de22e5e9d8baf0edac6f37da032'
  says: "the code names EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok, and the deciding facts were independently re-read at the block: the account is a 61-byte minimal proxy to verified Kernel 0.3.3 with root validator the ECDSAValidator module (type 0x01), storing owner 0x5e99a3d0... (no code, zero nonce, no ETH), and the account holds 0.035 ETH (the tool re-read 0.03498861, the author's rounding). The copied own-key fault is unreachable (root type 0x00 only), and the refile under PQ-19 signed-shortcut-lost fits the code read end to end: operations, ERC-1271 replies and enable signatures all recover the stored owner, while preCheck admits the owner's direct call with no signature (execok succeeded from the owner, execfail reverted from another sender), so the notice is INFORMATIONAL with impact liveness and the fix (keep the delegation, fund the owner, or change root) is backed. The one 'no check' line in the notes (Solady's ECDSA.recover forwards all remaining gas) matches the module's verified source and the parent card's reviewed notes; the open questions keep the card a candidate, which its status states."
  claims: "c2ece88c29b58e8eb888f1a0efe7160848e69a4ddf6e4629e61a13c71c06633f"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the root validator module recovers the stored owner; the owner is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "11a48436aec19a392aca32e3a1606372bdb11e7fcf8b66f4e381e64da109aaa6"
related: []
---

## What happens

This account checks its user operations by ECDSA against one owner key stored in its root validator module; the owner can also call it directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [Its root validator module](https://etherscan.io/address/0x845adb2c711129d4f3966735ed98a9f09fc4ce57#code) accepts an operation only when ECDSA recovers the owner it stores for the account.
- [Its preCheck](https://etherscan.io/address/0x845adb2c711129d4f3966735ed98a9f09fc4ce57#code) approves a direct call when the sender is that owner, reading no signature.
- The [account](https://etherscan.io/address/0xe9b7b487762cd20f07fd9d7683b53547b9fd6373) held 0.035 ETH.

## Reviewer notes

### Mechanism

A root-validated operation is sent to the stored root validator (Kernel.sol 244-246) and the logic calls its validateUserOp (ValidationManager.sol 322). The root validator is a Kernel ECDSAValidator (type byte 0x01) that stores one owner address per account (set at onInstall, module line 29) and passes only when ECDSA.recover returns it (module lines 58, 62). Signature replies and enable-mode signatures run the same comparison (ValidationManager.sol 444, 408). When the owner's account takes real code, EIP-8151 makes ECDSA.recover return nothing for it, so all these comparisons fail; a delegation still recovers. Direct calls bypass signatures: the guard at Kernel.sol 88-92 lets the entry point and the account itself pass; any other caller reaches the root validator's preCheck, which runs because the module is also a hook (isModuleType(4) true, Kernel.sol 93-95). preCheck (module lines 87-93) requires only that the caller equals the owner stored for the account. A correctly encoded execute(bytes32,bytes) from the owner succeeded and the same call from another sender was refused (execok, execfail). changeRootValidator (Kernel.sol 135-140) and installModule (334-338) sit under the same guard, so the owner can replace the root before migrating; the root cannot be removed outright (ValidationManager.sol 185-187). The module recovers with Solady's ECDSA.recover, which forwards all remaining gas; no gas amount is fixed.

### Checks

- Header facts: this address alone, at block 26,438,999; 119,406 addresses run this code.
- Ruled out: this row's old own-key issue: root operations go to the stored root validator (Kernel.sol 244-246), which is set to the ECDSA module, so the own-key branch, which needs an unset root, never runs.
- Ruled out: funds locked: the direct path needs no signature and survived the end-to-end call from the owner (execok), so the impact is liveness.
- Ruled out: a fixed gas amount: the module recovers with Solady's ECDSA.recover, which forwards all remaining gas; no gas figure is pinned.
- Ruled out: sibling filings: the module has its own signed-shortcut card (ecdsavalidator-845adb2c); this card is that notice for this one address.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### Questions

- Which modules, if any, are installed beside the root validator: the account's logic has no listing function and its 1.57 million blocks of install events were not scanned; the verdict does not depend on it.
- The two priced tokens behind most of the account's value: the tool's value read counts them; their identities were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
