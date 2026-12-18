---
id: nexus-ba5fffb2-rotate-signer-before-migrating
format: 2
title: Nexus account owner key to rotate before its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the account can name another owner or an answering
  contract first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba5fffb2392148be68ad3ba8277c017e2aea812f'
  name: Nexus
  project: superform
  code: verified
  code_url: https://etherscan.io/address/0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a#code
  proxy_of: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  copies: 44187
  family: 4eea404f9f4884a4e1ff006dad6ccaf4
  upgradeable: 'yes'
value:
  usd: 3984
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: Have the owner sign a user operation that sets a fresh plain-address owner in both validators, before the
  owner's account takes real code.
evidence_level: source
checks:
- id: acct-code
  code: '0xba5fffb2392148be68ad3ba8277c017e2aea812f'
  is: contract
  bytes: 107
  says: the account holds real code, a 107-byte proxy, not an EIP-7702 delegation
  for:
  - notes
- id: impl
  call: '0xba5fffb2392148be68ad3ba8277c017e2aea812f'
  fn: getImplementation()(address)
  is: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  says: the account's implementation is 0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a
  for:
  - what
- id: accountid
  call: '0xba5fffb2392148be68ad3ba8277c017e2aea812f'
  fn: accountId()(string)
  is: biconomy.nexus.1.2.0
  says: the account names itself biconomy.nexus.1.2.0
  for:
  - what
- id: initialized
  call: '0xba5fffb2392148be68ad3ba8277c017e2aea812f'
  fn: isInitialized()(bool)
  is: true
  says: the account is initialized
  for:
  - notes
- id: default-const
  bytecode: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  has: '0x7f000000000000000000000000b46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  says: the implementation's code carries the address 0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e
  for:
  - notes
- id: n-constructor
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/base/ModuleManager.sol
  line: 69
  has: IValidator(_defaultValidator).onInstall(_initData);
  says: the implementation's constructor installs the default validator on deployment
  for:
  - notes
- id: n-default
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/base/ModuleManager.sol
  line: 645
  has: return _DEFAULT_VALIDATOR;
  says: a zero validator in the nonce selects the default validator
  for:
  - what
- id: default-init
  call: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  fn: isInitialized(address)(bool)
  args:
  - '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  is: true
  says: the validator 0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e holds initialization state for the implementation's
    own deployment
  for:
  - notes
- id: default-owner
  call: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  fn: getAccountOwner(address)(address)
  args:
  - '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  is: '0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  says: the implementation's deployment recorded the placeholder owner in the validator
  for:
  - notes
- id: validators-list
  call: '0xba5fffb2392148be68ad3ba8277c017e2aea812f'
  fn: getValidatorsPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 20
  is:
  - - '0xadeff5a0684392c4c273a9c638d1db8c5dfd0098'
  - '0x0000000000000000000000000000000000000001'
  says: one validator module is installed on the account
  for:
  - notes
- id: executors-list
  call: '0xba5fffb2392148be68ad3ba8277c017e2aea812f'
  fn: getExecutorsPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 20
  is:
  - - '0x6ac58e854798d4aae5989b18ad5a1c0ff17817ef'
    - '0x9cc8edcc41154aafc74d261ad3d87140d21f6281'
  - '0x0000000000000000000000000000000000000001'
  says: two executor modules are installed on the account
  for:
  - notes
- id: hook
  call: '0xba5fffb2392148be68ad3ba8277c017e2aea812f'
  fn: getActiveHook()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no hook is set on the account
  for:
  - notes
- id: dest-revert
  source: '0xadeff5a0684392c4c273a9c638d1db8c5dfd0098'
  file: src/validators/SuperDestinationValidator.sol
  lines:
  - 26
  - 28
  has: revert NOT_IMPLEMENTED();
  says: the installed validator refuses standard user operations
  for:
  - notes
- id: dest-executor
  source: '0x6ac58e854798d4aae5989b18ad5a1c0ff17817ef'
  file: src/executors/SuperDestinationExecutor.sol
  line: 119
  has: isValidDestinationSignature
  says: a bridge delivery is checked with the destination validator
  for:
  - evidence-3
  - what
- id: dest-validate
  source: '0xadeff5a0684392c4c273a9c638d1db8c5dfd0098'
  file: src/validators/SuperDestinationValidator.sol
  line: 56
  has: _isSignatureValid(signer, sender
  says: the destination validator ends in the same stored-owner check
  for:
  - evidence-3
  - what
- id: n-validate
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/Nexus.sol
  line: 139
  has: _handleValidator(op.nonce.getValidator())
  says: the account hands each user operation to a validator
  for:
  - what
- id: v-userop
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidator.sol
  line: 58
  has: _isSignatureValid(signer, _userOp.sender
  says: the default validator's user-operation check ends in the owner comparison
  for:
  - what
- id: v-ecdsa
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  line: 203
  has: ECDSA.recover(ethSignedMessageHash
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: v-isvalid
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  line: 244
  has: signer == _accountOwners[sender]
  says: the recovered signer must be the owner stored for the account
  for:
  - evidence-1
  - what
- id: v-owner-branch
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  line: 172
  has: owner.code.length == 0 || _is7702Account(owner.code)
  says: an owner with no code or an EIP-7702 delegation is checked as a plain signature
  for:
  - justification
  - what
- id: v-erc1271
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  lines:
  - 181
  - 192
  has: IERC1271(owner).isValidSignature
  says: an owner with real code must answer through its contract, or the check reverts
  for:
  - justification
  - what
- id: v-oninstall
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  lines:
  - 73
  - 87
  has: _accountOwners[msg.sender] = owner;
  says: the owner is recorded under the account that calls the validator, so only the account can set it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: n-execute
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/Nexus.sol
  line: 149
  has: onlyEntryPoint
  says: execute is callable only by the EntryPoint
  for:
  - action
  - what
- id: n-entrypoint
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/base/BaseAccount.sol
  line: 44
  has: require(msg.sender == _ENTRYPOINT
  says: onlyEntryPoint refuses any other caller
  for:
  - what
- id: n-executor
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/base/ModuleManager.sol
  line: 75
  has: executors.contains(msg.sender)
  says: delivering through an executor needs an installed executor module
  for:
  - what
- id: owner
  call: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  fn: getAccountOwner(address)(address)
  args:
  - '0xba5fffb2392148be68ad3ba8277c017e2aea812f'
  is: '0x533b64ce10ab2d8a0daedc614b77932b9bbef395'
  says: the default validator stores owner 0x533b64ce10ab2d8a0daedc614b77932b9bbef395 for the account
  for:
  - action
  - what
  - whose
- id: owner-dest
  call: '0xadeff5a0684392c4c273a9c638d1db8c5dfd0098'
  fn: getAccountOwner(address)(address)
  args:
  - '0xba5fffb2392148be68ad3ba8277c017e2aea812f'
  is: '0x533b64ce10ab2d8a0daedc614b77932b9bbef395'
  says: the installed validator stores the same owner for the account
  for:
  - what
- id: owner-code
  code: '0x533b64ce10ab2d8a0daedc614b77932b9bbef395'
  is: empty
  says: the owner has no code at the block
  for:
  - what
  - whose
- id: owner-nonce
  nonce: '0x533b64ce10ab2d8a0daedc614b77932b9bbef395'
  is: 11
  says: the owner has nonce 11
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xba5fffb2392148be68ad3ba8277c017e2aea812f'
  is: '3984690474'
  says: the account holds 3,984.690474 USDC
  for:
  - whose
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint192)
  args:
  - '0xba5fffb2392148be68ad3ba8277c017e2aea812f'
  - 0
  is: '1'
  says: the account's nonce at the EntryPoint is 1
  for:
  - notes
- id: team
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  line: 15
  has: '@author Superform Labs'
  says: the default validator's source names Superform Labs as its author
  for:
  - project
  - what
- id: team-dest
  source: '0xadeff5a0684392c4c273a9c638d1db8c5dfd0098'
  file: src/validators/SuperDestinationValidator.sol
  line: 10
  has: '@author Superform Labs'
  says: the installed validator's source names Superform Labs as its author
  for:
  - notes
- id: ec-line
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile, with no fixed gas amount
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover fail for an account that holds real code
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: The corrected card is sound. All 35 re-run checks match their says and the header facts re-read clean. The only change since the accepted _z3xmqdz brief is the added unfixed no-vouch line with its ruled_out reason: a PQ-17 card with funds at stake must say why the amended text does not cover it, and the reason is correct - for a real-code owner this validator branches on the owner's code (line 172) and asks the code through a Safe-style check then ERC-1271, never recovering, so a transient-storage vouch never reaches the check. The trimmed ruled_out entries keep every claim's substance."
  claims: "2b60953759cb67be6e18c4648417eb213ad423315ebd72346fe404ca3b524267"
related: []
---

## What happens

This account moves funds only when a Superform validator recovers the stored owner's ECDSA signature. User operations and bridge deliveries end in the same check. The owner has no code; if its account takes real code, only its new contract can answer for the signature, or the funds lock.

## Evidence

- [SuperValidator](https://repo.sourcify.dev/1/0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e) recovers each user operation's signature and matches it with the owner stored for the account.
- [onInstall](https://repo.sourcify.dev/1/0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e) stores the owner under the account that calls the validator, so only the account can set a new one.
- [SuperDestinationExecutor](https://repo.sourcify.dev/1/0x6ac58e854798D4aae5989B18ad5a1C0fF17817EF) checks a bridge delivery with the same validator logic, against the same stored owner.

## Reviewer notes

### Mechanism

The address is a 107-byte ERC-1967 proxy of Nexus 0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a, initialized, with one validator module installed (SuperDestinationValidator, whose validateUserOp reverts) and two Superform executors. Nexus hands each user operation to the validator named in the nonce (Nexus.sol line 139); a zero validator selects the default (ModuleManager.sol line 645), which the code fixes as SuperValidator 0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e: the constructor installs it (ModuleManager.sol line 69), and the validator holds state for the implementation's own deployment. Both validators end the same way: the signature over keccak256(abi.encode("SuperValidator", merkleRoot)) is recovered with ECDSA (SuperValidatorBase.sol line 203) and the recovered signer must equal the owner stored for the account (line 244). Both validators store owner 0x533b64ce10aB2D8a0daEDc614b77932B9BbEF395, a key with no code. An owner with real code is asked through its contract instead (Safe-style validation, then ERC-1271, lines 181-192) and refused with NOT_EIP1271_SIGNER otherwise; the bridge path reaches the same owner comparison through isValidDestinationSignature (SuperDestinationValidator.sol line 102). onInstall and onUninstall set or clear the owner keyed by the caller (lines 73-87), so only the account itself can rotate: execute is EntryPoint-only (Nexus.sol line 149), executeFromExecutor needs an installed executor (ModuleManager.sol line 75), and no hook is set.

### Checks

- Header facts: this address alone, at block 26,438,999; 44,187 addresses run this code.
- Ruled out: The row's old root issue: the address is a 107-byte proxy, not an EIP-7702 delegation, and its validators compare signatures with a stored owner, never with the account itself; the own-key mechanism does not describe it, so the row is refiled under the migration notice.
- Ruled out: A break with nobody migrating: the stored owner has no code, so the plain ECDSA branch recovers and the account works at the block; no fixed gas amount sits on the precompile recovery.
- Ruled out: An ERC-1271 route: the validator does ask a contract owner (Safe-style, then ERC-1271), so a migrated owner that answers keeps working; the notice covers an owner whose new contract does not answer.
- Ruled out: A bypass through the installed executors: both are Superform's, and the destination path also ends in the stored-owner check, as do the account's ERC-1271 and module-enable entries.
- Ruled out: Copies: 44,187 addresses run this Nexus code, each with its own stored owner; this card judges this address alone.
- Ruled out: the amended text's vouch: for a real-code owner the validator never recovers (line 172 branches on the owner's code), it asks the code, so a vouch in transient storage never reaches these checks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
