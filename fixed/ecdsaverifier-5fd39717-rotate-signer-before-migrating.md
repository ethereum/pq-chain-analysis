---
id: ecdsaverifier-5fd39717-rotate-signer-before-migrating
format: 2
title: A smart account's owner key stops counting once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code; it can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5fd3971775bf216c5b9a83ea5d42ec2949477dd4'
  name: EcdsaVerifier
  project: tectonic-labs
  code: verified
  code_url: https://etherscan.io/address/0x5fd3971775bf216c5b9a83ea5d42ec2949477dd4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before an owner's account takes real code, have the account enable a post-quantum scheme or reinstall the
  validator with a new key.
evidence_level: source
checks:
- id: scheme-arg
  source: '0x5fd3971775bf216c5b9a83ea5d42ec2949477dd4'
  file: contracts/verifiers/EcdsaVerifier.sol
  lines:
  - 13
  - 19
  has: address owner = address(bytes20(publicKey));
  says: 'the third argument is a 20-byte address: the owner the signature must recover to'
  for:
  - evidence-1
  - what
- id: compare
  source: '0x5fd3971775bf216c5b9a83ea5d42ec2949477dd4'
  file: contracts/verifiers/EcdsaVerifier.sol
  lines:
  - 27
  - 34
  has: address recovered = ECDSA.recover(hash, signature);
  says: the signature is recovered and accepted only when it recovers to that owner (raw hash, then the EIP-191
    hash)
  for:
  - evidence-1
  - justification
  - what
- id: recover-gas
  source: '0x5fd3971775bf216c5b9a83ea5d42ec2949477dd4'
  file: node_modules/solady/src/utils/ECDSA.sol
  lines:
  - 50
  - 76
  has: staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20)
  says: the recovery forwards all remaining gas to the precompile, so the higher cold price does not stop it
  for:
  - notes
- id: recover-revert
  source: '0x5fd3971775bf216c5b9a83ea5d42ec2949477dd4'
  file: node_modules/solady/src/utils/ECDSA.sol
  lines:
  - 50
  - 76
  has: if returndatasize() { break }
  says: empty precompile output makes the recovery revert (the loop falls through to the InvalidSignature revert)
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151 as pinned: the precompile returns the address only for empty code or a 7702 delegation indicator,
    empty output otherwise'
  for:
  - what
- id: module-frame
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  lines:
  - 132
  - 151
  has: address owner = getOwner(msg.sender);
  says: operation validation reads the account's stored owner and hands the signature and that owner to the signature
    verifier
  for:
  - evidence-2
  - what
- id: module-ecdsa
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  lines:
  - 307
  - 324
  has: bool valid = signatureVerifier.verifySignature(
  says: for the ECDSA scheme the verifier is called with the owner address as the signer to match
  for:
  - evidence-2
- id: registry-route
  source: '0xe3484e0277791812a81d69c271b19c2284d24f5d'
  file: contracts/core/SignatureVerifier.sol
  lines:
  - 88
  - 93
  has: return verifier.verifyScheme(message, signature, publicKey);
  says: the registry hands the signature to the verifier registered for the signature's scheme
  for:
  - notes
- id: registered
  storage: '0x1761ed801dd7a8aa00117a5fa180dd12ff3bbb1c'
  slot: '0xad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb5'
  is: '0x5fd3971775bf216c5b9a83ea5d42ec2949477dd4'
  says: the registry's ECDSA-scheme verifier is this address at the block
  for:
  - evidence-2
- id: ecdsa-allowed
  storage: '0x1761ed801dd7a8aa00117a5fa180dd12ff3bbb1c'
  slot: '0xa6eef7e35abe7026729641147f7915573c7e97b47efa546f5f6e3230263bcb49'
  is: 1
  says: the ECDSA scheme is globally enabled in the registry at the block
  for:
  - notes
- id: module-registry
  bytecode: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  has: 1761ed801dd7a8aa00117a5fa180dd12ff3bbb1c
  says: the validator module's default signature verifier is that registry (its address is baked into the module's
    code)
  for:
  - evidence-2
- id: install-flow
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  lines:
  - 181
  - 196
  has: function onInstall(bytes calldata data) external virtual override {
  says: installing the validator (a call from the account) writes the owner from the install data
  for:
  - action
- id: uninstall-flow
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  lines:
  - 198
  - 220
  has: _setOwner(msg.sender, address(0))
  says: uninstalling clears the stored owner, so a reinstall writes a new one
  for:
  - action
  - justification
- id: self-flows
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 330
  - 341
  has: onlyEntryPointOrSelfOrRoot
  says: executing and installing or uninstalling a module run only through the entry point or the account itself
  for:
  - action
  - justification
- id: entry-frame
  source: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  file: src/Kernel.sol
  lines:
  - 229
  - 236
  has: onlyEntryPoint
  says: the account's operation check runs inside the entry point's validation, so the transaction is the bundler's
  for:
  - what
- id: account
  call: '0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  fn: getOwner(address)(address)
  args:
  - '0x9d814f261d84875dddcd420ac8b88188589dadc8'
  is: '0x0e02affb488031a0203e740a1ba3966750e83671'
  says: at the block the validator stores this owner for a live account
  for:
  - evidence-3
  - whose
- id: root-now
  call: '0x9d814f261d84875dddcd420ac8b88188589dadc8'
  fn: rootValidator()(bytes21)
  is: '0x0178fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  says: the account's root validator is this module (the validator type byte plus its address)
  for:
  - evidence-3
- id: ownerkey
  code: '0x0e02affb488031a0203e740a1ba3966750e83671'
  is: empty
  says: the owner key is a plain account (no code) today
  for:
  - evidence-3
  - whose
- id: ownernonce
  nonce: '0x0e02affb488031a0203e740a1ba3966750e83671'
  is: 0
  says: the owner key has never sent a transaction
  for:
  - notes
- id: account-ecdsa-off
  call: '0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  fn: isSchemeAllowed(address,uint256)(bool)
  args:
  - '0x9d814f261d84875dddcd420ac8b88188589dadc8'
  - 0
  is: false
  says: the account found has turned the ECDSA scheme off in the validator
  for:
  - evidence-3
- id: account-hybrid
  call: '0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  fn: isSchemeAllowed(address,uint256)(bool)
  args:
  - '0x9d814f261d84875dddcd420ac8b88188589dadc8'
  - 2
  is: true
  says: the same account has one of the validator's other schemes on instead
  for:
  - action
- id: install-tx
  tx: '0x9bd3dcf3cc6989426e15c4d3de1c791073b12c0c8611ffef398c059edc2f87db'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the account's install ran as a bundled operation through the v0.7 entry point
  for:
  - evidence-3
- id: install-owner
  logs: '0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  topic: '0xb9312e2100469bd44e3f762c248f4dcc8d7788906fabf34f79db45920c37e269'
  topics:
  - '0x0000000000000000000000009d814f261d84875dddcd420ac8b88188589dadc8'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000e02affb488031a0203e740a1ba3966750e83671'
  from: 24672090
  to: 24672090
  count: 1
  says: that operation wrote the owner into the validator's storage
  for:
  - evidence-3
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9d814f261d84875dddcd420ac8b88188589dadc8'
  is: '128548987672791'
  says: the account holds ETH that moves only through its validator's checks
  for:
  - whose
- id: namespace
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/libraries/CoreValidatorStorageLib.sol
  lines:
  - 5
  - 18
  has: erc7201:tectonic.storage.CoreValidator
  says: the validator's own storage namespace names tectonic
  for:
  - project
- id: team
  ref: https://github.com/tectonic-labs/bedrock/blob/ce96ac1b1624266e2f79b88361fc0c97dda65094/README.md
  says: 'the team''s own repository: Tectonic''s common cryptography library; the deployed module''s storage namespace
    is tectonic'
  for:
  - project
- id: "entrypoint"
  logs: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  topic: "0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f"
  topics: [null, "0x0000000000000000000000000a1c6b7863090bab1b9af0d42a376195eee6aa64"]
  from: 24686148
  to: 24686148
  min: 1
  says: "EntryPoint v0.7 ran an operation of an account that uses it"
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
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5fd39717, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-177, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A stateless EcdsaVerifier (verified source) in a post-quantum-ready smart-account stack: the TectonicValidator
    module passes the Kernel account''s stored owner and the verifier accepts a signature only when it recovers
    to that owner; Solady''s recovery reverts when the precompile answers empty. PQ-17, INFORMATIONAL, with unfixed:
    no-vouch — the check runs in entry-point validation where nothing runs the owner''s code first, and the key
    changes only through the account''s own gated install/uninstall flows, so the replacement path dies with the
    migration (unlike the lane''s covered config-owner cards, where a live setter survives any migration); the card
    stays in findings/. The author''s draft was accepted with the caller chain proven on chain (module proxy, registry
    mapping scheme 0 to this verifier, a real install transaction); the refuter agreed after 13 attempts including
    the no-key-setter probe; the model check accepted. State at the block: the checked account has already turned
    the ECDSA scheme off and a hybrid scheme on — the stack''s own migration path working.'
- who: "reader-177"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the verifier recovers with all remaining gas and compares with the caller-passed owner, the module's key changes run only through the account's own gated install/uninstall flows (no owner setter), the real install transaction wrote a plain key, and the checked account has already switched schemes, so the no-vouch reason stands \u2014 the replacement path dies with the migration, unlike the lane's covered config-owner cards"
  claims: "b21a5ac96078f206ab45c159f118098087b90e4b104dfd909e463b21cbb093eb"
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
  claims: "8b2ceab5439aec5195a5699793797e57c32d9a3d8ed28e2bd75f6b87178fe1f8"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: compare shows the check runs in the account's own validation, and handleops-open shows the owner bundles its own operation on EntryPoint v0.7: covered"
  claims: "8b2ceab5439aec5195a5699793797e57c32d9a3d8ed28e2bd75f6b87178fe1f8"
related: []
---

## What happens

This verifier accepts a signature only when it recovers to the owner the caller passes. The check runs while an account's operation is validated. An owner whose account takes real code can send its operation itself through EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- [verifyScheme](https://etherscan.io/address/0x5fd3971775bf216c5b9a83ea5d42ec2949477dd4#code) accepts a signature only when it recovers to the 20-byte owner address the caller passes.
- [The validator module](https://etherscan.io/address/0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5#code) passes the account's stored owner to the registry, which routes the ECDSA scheme to this contract.
- [A real install](https://etherscan.io/tx/0x9bd3dcf3cc6989426e15c4d3de1c791073b12c0c8611ffef398c059edc2f87db) wrote a plain key as the account's owner; the account has since turned this scheme off.

## Reviewer notes

### Mechanism

The address is one scheme verifier of a post-quantum-ready smart-account stack. A registry (proxy 0x1761Ed801dD7A8Aa00117A5fA180dd12fF3bbb1c) maps each scheme id to a verifier; its ECDSA scheme (0) is this EcdsaVerifier, read from the registry's storage at the block. A Kernel v3 account (implementation 0xd6cedde84be40893d153be9d467cd6ad37875b28) takes a validator module as its root validator; the module here is the TectonicValidator (proxy 0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5, implementation 0x346cdc35d7d78eb406c98530fe2fb846ab794426). In validateUserOp the module reads getOwner(msg.sender) - the per-account owner it wrote at install and clears at uninstall - and hands the signature and that owner to the registry's verifySignature, which dispatches by the signature's scheme to verifiers[schemeId].verifyScheme; for scheme 0 that is this contract: the library's recover forwards all remaining gas to the precompile and reverts on empty output (returndatasize 0). The owner signs its own operation and can send handleOps itself on EntryPoint v0.7, so its own wallet runs first and vouches. Changing the key runs through the account itself: execute and the module install and uninstall calls are onlyEntryPointOrSelfOrRoot, so while only ECDSA validates, an owner whose account has taken code can change nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed-gas failure: the recovery forwards all remaining gas to the precompile (staticcall(gas(), 1, ...)), so the higher cold price does not stop it.
- Ruled out: An ERC-1271 path for a migrated owner inside this verifier: none - the comparison is strict equality with the passed owner; the stack's ERC-1271 scheme is a different verifier's path.
- Ruled out: The path is not closed: the registry enables the ECDSA scheme globally, the module lets each account re-enable it by its own call, and the account found has it off with another scheme on.
- Ruled out: The account found also runs a second, unverified validator; which of its checks the account's operations use was not established here.
- Ruled out: This card is the ECDSA scheme's verifier alone; the registry's Falcon, Falcon-with-ECDSA and ERC-1271 verifiers are other addresses.
- Ruled out: No replay of this stack is in the study's record; the failure rests on the pinned EIP text and the library's empty-output handling.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
