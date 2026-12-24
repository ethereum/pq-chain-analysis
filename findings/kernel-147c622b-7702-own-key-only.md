---
id: kernel-147c622b-7702-own-key-only
format: 2
title: Kernel account's own key stops counting if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; it can keep the delegation or set a root
  validator first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x147c622b1439676d3276b114017f72e5501a893f'
  name: Kernel
  code: verified
  code_url: https://etherscan.io/address/0xd6cedde84be40893d153be9d467cd6ad37875b28#code
  copies: 91633
  family: '0x4542cbf1da24ba964614e4f5585736e22884e23e97c0f0915de4f602585d2dd4'
value:
  usd: 285388
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: funds-locked
action: Tell Kernel 7702 account holders to keep the delegation, or install a validator not using their key and
  make it root, first.
evidence_level: source
checks:
- id: deleg
  code: '0x147c622b1439676d3276b114017f72e5501a893f'
  is: delegation
  target: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  says: the account's code is an EIP-7702 delegation to the verified Kernel logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: before
  code: '0x147c622b1439676d3276b114017f72e5501a893f'
  is: empty
  at: 25884915
  says: the account had no code before block 25,884,916
  for:
  - notes
- id: nonce
  nonce: '0x147c622b1439676d3276b114017f72e5501a893f'
  is: 1
  says: 'the account''s nonce is 1: an EOA whose only count is its delegation'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x147c622b1439676d3276b114017f72e5501a893f'
  is: '61221057507037512734'
  says: the account holds 61.22 ETH
  for:
  - evidence-3
  - whose
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x147c622b1439676d3276b114017f72e5501a893f'
  is: '179129409'
  says: the account holds 1.79129409 WBTC
  for:
  - evidence-3
- id: domain
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 165
  - 166
  has: name = "Kernel"; version = "0.3.3";
  says: the logic names itself Kernel 0.3.3
  for:
  - name
  - what
- id: root
  call: '0x147c622b1439676d3276b114017f72e5501a893f'
  fn: rootValidator()(bytes21)
  is: '0x000000000000000000000000000000000000000000'
  says: the account's root validator is unset (zero, the 7702 type)
  for:
  - justification
  - what
  - whose
- id: cnonce
  call: '0x147c622b1439676d3276b114017f72e5501a893f'
  fn: currentNonce()(uint32)
  is: '0'
  says: the account's validation nonce is still 0
  for:
  - what
- id: instsrc
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  lines:
  - 229
  - 234
  has: ValidationStorage storage state = _validationStorage(); if (state.validationConfig[vId].nonce == state.currentNonce)
    { // only increase currentNonce when vId's currentNonce is same unchecked { state.currentNonce++;
  says: every validator or permission install raises currentNonce from 0
  for:
  - what
- id: types
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/types/Constants.sol
  lines:
  - 40
  - 41
  has: ValidationType constant VALIDATION_TYPE_ROOT = ValidationType.wrap(0x00); ValidationType constant VALIDATION_TYPE_7702
    = ValidationType.wrap(0x00);
  says: a zero root validator has the 7702 type
  for:
  - evidence-1
  - what
- id: rootuop
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 244
  - 246
  has: if (vType == VALIDATION_TYPE_ROOT) { vId = vs.rootValidator; }
  says: a root user operation is checked by the stored root validator
  for:
  - evidence-1
  - what
- id: uop7702
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  lines:
  - 337
  - 339
  has: '} else if (vType == VALIDATION_TYPE_7702) { validationData = _verify7702Signature(ECDSA.toEthSignedMessageHash(userOpHash),
    userOpSig)'
  says: a 7702-type user operation is checked by the account's own key
  for:
  - evidence-1
  - what
- id: rec7702
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  line: 539
  has: 'return ECDSA.recover(hash, sig) == address(this) ? ERC1271_MAGICVALUE : ERC1271_INVALID;'
  says: the own-key check requires ECDSA to recover the account's own address
  for:
  - evidence-1
  - what
- id: sig1271
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  lines:
  - 452
  - 453
  has: '} else if (vType == VALIDATION_TYPE_7702) { return _verify7702Signature(_toWrappedHash(hash, isReplayable),
    sig);'
  says: an ERC-1271 request through the root goes to the same own-key check
  for:
  - evidence-1
  - what
- id: uninst
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 254
  - 256
  has: if (address(execHook) == HOOK_MODULE_NOT_INSTALLED && vType != VALIDATION_TYPE_ROOT) { revert InvalidValidator();
    }
  says: a user operation naming a validator that is not installed reverts
  for:
  - what
- id: enable
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/core/ValidationManager.sol
  lines:
  - 414
  - 415
  has: '} else if (vType == VALIDATION_TYPE_7702) { result = _verify7702Signature(digest, enableSig);'
  says: enabling a validator by signature needs the account's own key while the root is the 7702 type
  for:
  - what
- id: guard
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 88
  - 92
  has: msg.sender != address(entrypoint) && msg.sender != address(this) // do rootValidator hook ) { IValidator
    validator = ValidatorLib.getValidator(_validationStorage().rootValidator);
  says: execute and module changes accept the EntryPoint or the account itself; others go to the root validator
    as a hook
  for:
  - action
- id: plainexec
  call: '0x147c622b1439676d3276b114017f72e5501a893f'
  fn: execute(bytes32,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: a plain address cannot call execute on the account
  for:
  - notes
- id: plainexecutor
  call: '0x147c622b1439676d3276b114017f72e5501a893f'
  fn: executeFromExecutor(bytes32,bytes)(bytes[])
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x710c9497'
  says: an address that is not an installed executor is refused (InvalidExecutor)
  for:
  - notes
- id: init
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 112
  - 115
  has: if (ValidationId.unwrap(vs.rootValidator) != bytes21(0) || bytes3(address(this).code) == EIP7702_PREFIX)
    { revert AlreadyInitialized(); }
  says: initialize refuses only while a root validator is set or the code is an EIP-7702 delegation
  for:
  - notes
- id: initset
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 123
  - 126
  has: '_setRootValidator(_rootValidator); ValidationConfig memory config = ValidationConfig({nonce: uint32(1),
    hook: hook}); vs.currentNonce = 1; _installValidation(_rootValidator, config, validatorData, hookData);'
  says: initialize installs the caller's validator as the root
  for:
  - notes
- id: initcall
  call: '0x147c622b1439676d3276b114017f72e5501a893f'
  fn: initialize(bytes21,address,bytes,bytes,bytes[])()
  args:
  - '0x01abababababababababababababababababababab'
  - '0x0000000000000000000000000000000000000000'
  - 0x
  - 0x
  - []
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x0dc149f0'
  says: today initialize reverts AlreadyInitialized at this account
  for:
  - notes
- id: changeroot
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 135
  - 149
  has: if (vType != VALIDATION_TYPE_VALIDATOR && vType != VALIDATION_TYPE_PERMISSION) { revert InvalidValidationType();
    } _setRootValidator(_rootValidator);
  says: the account can set a validator or permission as its root through changeRootValidator
  for:
  - action
  - justification
- id: roottype
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  line: 140
  has: ) external payable onlyEntryPointOrSelfOrRoot {
  says: changeRootValidator runs for the EntryPoint (a user operation signed by the root) or the account itself
  for:
  - action
  - justification
- id: optx
  tx: '0x06198e8e75c5ce85bc745b0cce0800abacf8e749b334e07d9ee8bafa3ee198dc'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a bundle carrying the account's user operation went through EntryPoint v0.7
  for:
  - evidence-3
- id: opok
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0xc3f0a8b0d1f26daea4e89a13822cb536a8b5544f710bf462c659b3427590c952'
  - '0x000000000000000000000000147c622b1439676d3276b114017f72e5501a893f'
  from: 25885371
  to: 25885371
  has: 000027a676f2722adfecc11211a86bfc5181d280074bc9a700000000000000000000000000000000000000000000000000000000000000000000000000000001
  says: the account's user operation with a root-mode nonce succeeded
  for:
  - evidence-3
- id: modwin
  logs: '0x147c622b1439676d3276b114017f72e5501a893f'
  topic: '0xd21d0b289f126c4b473ea641963e766833c2f13866e4ff480abd787c100ef123'
  from: 25884916
  to: 25886915
  count: 0
  says: no module was installed in the delegation's first 2,000 blocks
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: nomods
  logs: '0x147c622b1439676d3276b114017f72e5501a893f'
  topic: '0xd21d0b289f126c4b473ea641963e766833c2f13866e4ff480abd787c100ef123'
  from: 25884916
  to: 26438999
  count: 0
  says: the account installed no module (validator, executor, fallback or hook) since its delegation began at block
    25,884,916
  for:
  - what
- id: r-chroot-nonce
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 150
  - 153
  has: 'ValidationConfig memory config = ValidationConfig({nonce: uint32(vs.currentNonce), hook: hook});'
  says: changeRootValidator installs a new root with nonce currentNonce, which _installValidation then rejects at
    currentNonce 0
  for:
  - action
- id: r-install-then-root
  call: '0x147c622b1439676d3276b114017f72e5501a893f'
  data: '0xe9ae5c530100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000004200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000260000000000000000000000000147c622b1439676d3276b114017f72e5501a893f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001849517e29f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000845adb2c711129d4f3966735ed98a9f09fc4ce57000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000f40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000001422222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000147c622b1439676d3276b114017f72e5501a893f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e452141cd901845adb2c711129d4f3966735ed98a9f09fc4ce5700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000142222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x147c622b1439676d3276b114017f72e5501a893f'
  is: 0x
  says: one batched execute from the account, installModule(ECDSA validator) then changeRootValidator, succeeds
  for:
  - action
- id: r-replay-deleg
  replay: '0xa313c4ad1c579e0cbdf31456a087d51c00f70ffc4de9e447a7a5877a5f02a77d'
  run: eip8151
  ok: true
  says: a Kernel 0.3.3 account's own-key user operation still passes under EIP-8151 while delegated
  for:
  - evidence-2
- id: r-replay-real
  replay: '0xa313c4ad1c579e0cbdf31456a087d51c00f70ffc4de9e447a7a5877a5f02a77d'
  run: eip8151_self_real_code
  ok: false
  says: the same operation fails once the account holds the logic as real code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-147c622b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: funds-loss comes from initialize being open to the first caller, which any real-code
    Kernel 0.3.3 with no root has with or without EIP-8151 (Kernel.sol 111-115, no recovery in the guard); what
    EIP-8151 causes is the own key stopping counting, so impact should be funds-locked; what-3 / evidence-2: drop
    ''initialize goes to the first caller'' (or label it a separate hazard of moving to real code, not an EIP-8151
    effect); use the self-real-code replay as the evidence; action check: changeRoot (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (61.22 ETH, 1.79 WBTC) on ZeroDev Kernel 0.3.3 (verified) since block 25,884,916:
    root validator unset and currentNonce 0, and the reader''s log read shows no ModuleInstalled, ValidatorInstalled,
    RootValidatorUpdated or SelectorSet since the delegation, so user operations, enable-mode signatures and ERC-1271
    replies pass only on the account''s own key (ValidationManager line 539). Re-rated LOW -> INFORMATIONAL PQ-20.
    Reader''s corrections on the refuter''s objections: impact funds-loss -> funds-locked (the open initialize at
    Kernel.sol 111-115 reads no signature, so it is a hazard of any real-code Kernel with no root, not an EIP-8151
    effect; moved to ruled_out); evidence-2 now cites the study''s replay of a copy''s real user operation (passes
    delegated under EIP-8151, fails as real code) instead of initialize; the action now says install a validator
    and make it root, backed by the refuter''s batched installModule+changeRootValidator call from the account (changeRootValidator
    alone reverts InvalidNonce). Removed the author''s logs question: answered from logs (no module installed).
    Resubmitted ACCEPTED.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (119,406 to 91,633) and family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "349dce5ccfdc9860a4620534bfe1b526dabfd17260896b89e1d4c78b1fe0223f"
related: [kernel-d27ea857-rotate-signer-before-migrating]
---

## What happens

This account runs Kernel logic through an EIP-7702 delegation, which keeps working. No validator is installed, so its user operations and signatures count only if they recover to the account. As real code its key stops counting and it cannot send: its funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0xd6cedde84be40893d153be9d467cd6ad37875b28#code) accepts a root signature only if ECDSA recovers the account's own address.
- A [real user operation](https://etherscan.io/tx/0xa313c4ad1c579e0cbdf31456a087d51c00f70ffc4de9e447a7a5877a5f02a77d) of another account on this logic passes under EIP-8151 while delegated and fails once the logic is real code.
- The [account](https://etherscan.io/address/0x147c622b1439676d3276b114017f72e5501a893f) holds 61.22 ETH and 1.79 WBTC and [signed a user operation](https://etherscan.io/tx/0x06198e8e75c5ce85bc745b0cce0800abacf8e749b334e07d9ee8bafa3ee198dc) with its own key.

## Reviewer notes

### Mechanism

EOA (nonce 1) delegated by EIP-7702 to Kernel 0.3.3 since block 25,884,916. Under a delegation initialize always reverts (Kernel 113), so rootValidator stays zero, whose type byte 0x00 is both ROOT and 7702 (Constants 40-41). At the block rootValidator() is zero and currentNonce() is 0; every validator or permission install goes through _installValidation, which raises currentNonce from 0 (230-234), so none was installed. A root user operation uses the root id (Kernel 244-246) and goes to _verify7702Signature (337-339): ECDSA.recover(hash, sig) == address(this) (539). A validator id that is not installed reverts (254-256); isValidSignature takes the same 7702 branch (452-453); enable mode needs the root signature (414-415). execute, installModule and changeRootValidator accept only the EntryPoint or the account (88-103; with a zero root the hook branch calls address(0) and reverts). As real code the account no longer recovers to itself under EIP-8151 and cannot send (EIP-3607). initialize then passes its guard (root zero, code not 0xef0100) and installs the caller's validator as root (113-126): the first caller controls the account. changeRootValidator from the account sets a validator or permission root (135-155), which also keeps initialize closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 91,633 accounts delegate to this code.
- Ruled out: an installed validator or permission: currentNonce() is 0 and rootValidator() zero; any install raises currentNonce.
- Ruled out: a plain caller: execute reverts and executeFromExecutor reverts InvalidExecutor from a plain address.
- Ruled out: funds-locked: as real code initialize is no longer closed by the delegation prefix, so the account opens to the first caller; today initialize reverts AlreadyInitialized here.
- Ruled out: fixed-gas-recovery: Solady's ECDSA.recover forwards all remaining gas.
- Ruled out: breaks-by-itself: the family replays are other accounts' transactions (0xa313...a77d reverts under eip8151_self_real_code for 0x0015...9196); not cited.
- Ruled out: unused-implementation: a live account (61.22 ETH, user operations in blocks 25,885,354 and 25,885,371); the other 119,405 accounts are their own rows.
- Ruled out: executors or fallback selectors: not readable without their addresses; no logs at all from the account in blocks 25,884,916 to 25,886,915; the rest is a question.
- Ruled out: an executor or fallback beside the own key: no ModuleInstalled event from the account between its delegation (block 25,884,916, no code at 25,884,915) and the block; answered by the reader from the logs.
- Ruled out: funds-loss via initialize: its guard (Kernel.sol 111-115) reads no signature, so with real code and no root it opens with or without EIP-8151; not an EIP-8151 effect (reader set impact funds-locked).

### History

- 2026-11-19: reported.
- 2026-12-01: reviewed again, rewritten.
- 2026-12-24: copies 119,406 -> 91,633 (#3670).
