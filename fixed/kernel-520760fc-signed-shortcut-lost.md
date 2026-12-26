---
id: kernel-520760fc-signed-shortcut-lost
format: 2
title: Kernel account's owner with real code loses signing but keeps direct calls
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code; it can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x520760fceb6eb9747ee2a0c51b71b9c3eefa1d9a'
  name: Kernel
  code: verified
  code_url: https://etherscan.io/address/0xd6cedde84be40893d153be9d467cd6ad37875b28#code
  proxy_of: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  copies: 119406
  family: 36e61aedcb87898f3cec2244a4d36ad8
  upgradeable: 'yes'
value:
  usd: 5580
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Kernel owners moving to real code: act by direct calls, or install a new owner or validator first.'
evidence_level: source
checks:
- id: root
  call: '0x520760fceb6eb9747ee2a0c51b71b9c3eefa1d9a'
  fn: rootValidator()(bytes21)
  is: '0x01845adb2c711129d4f3966735ed98a9f09fc4ce57'
  says: the account's root validator is the ECDSA validator module (type byte 0x01)
  for:
  - evidence-2
  - what
- source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/types/Constants.sol
  line: 42
  has: ValidationType constant VALIDATION_TYPE_VALIDATOR = ValidationType.wrap(0x01);
  says: a 0x01 root validator has the validator type
  id: typeval
  for:
  - notes
- source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 116
  - 118
  has: if (ValidationId.unwrap(_rootValidator) == bytes21(0)) { revert InvalidValidator(); }
  says: initialize refuses a zero root, so a proxy account always runs a validator module as root
  id: init
  for:
  - notes
- source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 244
  - 247
  has: if (vType == VALIDATION_TYPE_ROOT) { vId = vs.rootValidator; } validationData = _validateUserOp(vMode, vId,
    userOp, userOpHash);
  says: a root user operation is validated by the stored root validator
  id: rootuop
  for:
  - notes
- source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  lines:
  - 319
  - 323
  has: if (vType == VALIDATION_TYPE_VALIDATOR) { validationData = _intersectValidationData( validationData, ValidationData.wrap(ValidatorLib.getValidator(vId).validateUserOp(userOp,
    userOpHash)) );
  says: a validator-type root operation is checked by the module's validateUserOp
  id: modval
  for:
  - what
- source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  lines:
  - 442
  - 444
  has: if (vType == VALIDATION_TYPE_VALIDATOR) { IValidator validator = ValidatorLib.getValidator(vId); return validator.isValidSignatureWithSender(msg.sender,
    _toWrappedHash(hash, isReplayable), sig);
  says: an ERC-1271 request goes to the root validator's isValidSignatureWithSender
  id: modsig
  for:
  - what
- source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 29
  has: ecdsaValidatorStorage[msg.sender].owner = owner;
  says: onInstall stores the owner given by the calling account
  id: install
  for:
  - action
  - what
  - whose
- source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 58
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: validateUserOp succeeds when ECDSA recovers the stored owner
  id: userop-raw
  for:
  - evidence-1
  - what
- source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 61
  - 65
  has: bytes32 ethHash = ECDSA.toEthSignedMessageHash(userOpHash); address recovered = ECDSA.recover(ethHash, sig);
    if (owner != recovered) { return SIG_VALIDATION_FAILED_UINT; }
  says: otherwise it recovers from the eth-signed hash and fails unless that equals the owner
  id: userop-eth
  for:
  - evidence-1
- source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 76
  has: if (owner == ECDSA.recover(hash, sig)) {
  says: isValidSignatureWithSender accepts when ECDSA recovers the stored owner
  id: sig-raw
  for:
  - evidence-1
  - what
- source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 79
  - 83
  has: bytes32 ethHash = ECDSA.toEthSignedMessageHash(hash); address recovered = ECDSA.recover(ethHash, sig); if
    (owner != recovered) { return ERC1271_INVALID; }
  says: otherwise it recovers from the eth-signed hash and refuses unless that equals the owner
  id: sig-eth
  for:
  - evidence-1
- source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 62
  - 64
  has: staticcall( gas(), // Amount of gas left for the transaction. result, // Address of `ecrecover`.
  says: recovery calls the ecrecover precompile with all remaining gas
  id: recgas
  for:
  - notes
- source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 71
  - 74
  has: if iszero(returndatasize()) { mstore(0x00, 0x8baa579f) // `InvalidSignature()`. revert(0x1c, 0x04)
  says: recover reverts when the precompile returns nothing, as EIP-8151 makes it for real code
  id: recover
  for:
  - what
- source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 93
  has: 'require(msgSender == ecdsaValidatorStorage[msg.sender].owner, "ECDSAValidator: sender is not owner");'
  says: preCheck approves a direct call when its sender is the account's stored owner, with no signature
  id: precheck
  for:
  - evidence-3
  - justification
  - what
- source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 88
  - 94
  has: if ( msg.sender != address(entrypoint) && msg.sender != address(this) // do rootValidator hook ) { IValidator
    validator = ValidatorLib.getValidator(_validationStorage().rootValidator); if (validator.isModuleType(4)) {
    bytes memory ret = IHook(address(validator)).preCheck(msg.sender, msg.value, msg.data);
  says: execute and module changes run for the EntryPoint or the account; anyone else goes to the root validator's
    preCheck
  id: guard
  for:
  - notes
- id: owner
  call: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  fn: ecdsaValidatorStorage(address)(address)
  args:
  - '0x520760fceb6eb9747ee2a0c51b71b9c3eefa1d9a'
  is: '0xb6b35763f405933c6c9352103000cce3da142c5f'
  says: the module stores this owner for the account
  for:
  - what
  - whose
- id: owner-code
  code: '0xb6b35763f405933c6c9352103000cce3da142c5f'
  is: empty
  says: the stored owner has no code at the block
  for:
  - evidence-2
- id: direct-owner
  call: '0x520760fceb6eb9747ee2a0c51b71b9c3eefa1d9a'
  data: '0xe9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000034b6b35763f405933c6c9352103000cce3da142c5f0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb6b35763f405933c6c9352103000cce3da142c5f'
  is: 0x
  says: a direct execute (single call, mode 0) from the owner succeeds, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-other
  call: '0x520760fceb6eb9747ee2a0c51b71b9c3eefa1d9a'
  data: '0xe9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000034b6b35763f405933c6c9352103000cce3da142c5f0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'ECDSAValidator: sender is not owner'
  says: the same call from another sender is refused by the module's preCheck
  for:
  - evidence-3
- id: cnonce
  call: '0x520760fceb6eb9747ee2a0c51b71b9c3eefa1d9a'
  fn: currentNonce()(uint32)
  is: '1'
  says: the account's validation nonce is still 1, as initialize left it
  for:
  - what
- source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  lines:
  - 229
  - 234
  has: if (state.validationConfig[vId].nonce == state.currentNonce) { // only increase currentNonce when vId's currentNonce
    is same unchecked { state.currentNonce++;
  says: every validator or permission install raises currentNonce
  id: instsrc
  for:
  - notes
- source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 135
  - 140
  has: function changeRootValidator( ValidationId _rootValidator, IHook hook, bytes calldata validatorData, bytes
    calldata hookData ) external payable onlyEntryPointOrSelfOrRoot {
  says: changeRootValidator runs for the EntryPoint, the account, or through the root validator's preCheck
  id: changeroot
  for:
  - action
- source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 157
  - 160
  has: function upgradeTo(address _newImplementation) external payable onlyEntryPointOrSelfOrRoot { assembly { sstore(ERC1967_IMPLEMENTATION_SLOT,
    _newImplementation)
  says: the account or its root validator can upgrade the proxy's implementation, so it is upgradeable
  id: upgrade
  for:
  - upgradeable
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x520760fceb6eb9747ee2a0c51b71b9c3eefa1d9a'
  is: '5581742674'
  says: the account holds 5,581.742674 USDC at the block
  for:
  - evidence-2
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: "trusted-entrypoint"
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
  note: "tools/verify_card.py, another model, from --prepare: The card is a sound migration notice. All 25 re-run checks match their says and the header facts re-read clean, including the USDC balance my own gateway reads confirm (5581742674). The mechanism is read end to end and matches my independent gateway reads on this account: rootValidator() returns type 0x01 (the ECDSAValidator module 0x845adb2c, not the 7702 own-key type 0x00), the module validates a user operation or signature only when solady ECDSA.recover of the hash or its eth-signed form equals the stored owner, the owner read through the module is a plain wallet with no code, currentNonce() is 1 so nothing was installed after initialize, and preCheck approves a direct call from the owner with no signature while another sender's is refused at the block. Under EIP-8151 an owner whose account takes real code makes recover revert, so validation stops, while a 7702-delegated owner keeps working and direct calls keep working: PQ-19 liveness, INFORMATIONAL, no unfixed line, matching repo practice for liveness cards."
  claims: "a5eea3769d77a0cefafc55b826981f53643888ad37dd6058fd6cc3869149d31d"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the root validator module recovers the stored owner; the owner is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "1f95ce3b089867cca054489c094148af873c6f126fd593ec232e221be18dd284"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner signs for its own account and can send handleOps itself on EntryPoint v0.7, so its wallet vouches first: covered."
  claims: "4b94f3ea283195f31b6fb3f9526cf62e43eb2114a555619ef60cc77da6bd39fa"
related: []
---

## What happens

This Kernel account checks operations and signed messages against one owner key held in a validator module. An owner whose account takes real code can still act by a direct call, or send its operation itself through EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- The [module](https://etherscan.io/address/0x845adb2c711129d4f3966735ed98a9f09fc4ce57#code) accepts operations and signatures only when ECDSA recovers the owner stored for the account.
- The [account](https://etherscan.io/address/0x520760fceb6eb9747ee2a0c51b71b9c3eefa1d9a) uses that module as root validator, holds 5,581.74 USDC, and its owner is a plain account.
- [preCheck](https://etherscan.io/address/0x845adb2c711129d4f3966735ed98a9f09fc4ce57#code) approves the owner's direct call with no signature; the owner's direct execute succeeds.

## Reviewer notes

### Mechanism

Kernel proxy account (EIP-1967 implementation 0xd6cedde84be40893d153be9d467cd6ad37875b28, Kernel 0.3.3). rootValidator() returns 0x01845adb2c711129d4f3966735ed98a9f09fc4ce57: type byte 0x01, a validator module (Constants.sol line 42), not the 7702 own-key type (0x00); initialize refuses a zero root (Kernel.sol 116-118), so the own-key path never runs on this proxy. A root user operation is validated by the stored root validator (Kernel.sol 244-247), which for a validator is the module's validateUserOp (ValidationManager.sol 319-323); an ERC-1271 request goes to the module's isValidSignatureWithSender (ValidationManager.sol 442-444). The module accepts only when solady ECDSA.recover of the hash, or of its eth-signed form, equals the owner stored for the account (ECDSAValidator.sol 50-85; line 29 stores it); recover reverts when the precompile returns nothing (solady ECDSA.sol 71-74), so under EIP-8151 an owner whose account takes real code makes validation revert; an EIP-7702 delegation still recovers. preCheck (87-95), the hook entry for every other caller (Kernel.sol 88-94), approves a call when its sender equals the stored owner, with no signature: at the block a direct execute from the owner succeeds and another sender's is refused. currentNonce() is 1, so no validator was installed after initialize (any install raises it). changeRootValidator (Kernel.sol 135-140) and upgradeTo (157-160) run for the EntryPoint, the account, or through the root validator's preCheck. The owner can send handleOps itself on EntryPoint v0.7, which takes a caller with code, so its own wallet runs first and vouches for its signature: covered by the amended text.

### Checks

- Header facts: this address alone, at block 26,438,999; 119,406 addresses run this code.
- Ruled out: a second validator installed after initialize: currentNonce() is still 1, and every validator install raises currentNonce.
- Ruled out: a lock: the direct call needs no signature; a direct execute from the owner succeeds and the same call from another sender is refused.
- Ruled out: an ERC-1271 or code-size path for an owner with code on the signed paths: validateUserOp and isValidSignatureWithSender only compare ECDSA recoveries.
- Ruled out: an owner with code today: the stored owner has no code at the block.
- Ruled out: an unused address: the account holds 5,581.74 USDC at the block; the other addresses running this code are their own rows.
- Ruled out: activity: the dossier's use tables hold no leads for this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
