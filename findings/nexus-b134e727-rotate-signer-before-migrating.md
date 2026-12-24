---
id: nexus-b134e727-rotate-signer-before-migrating
format: 2
title: Account's funds lock if its owner moves to real code that cannot vouch
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code with no ERC-1271 answer; a delegation keeps working.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb134e727b79392947520714330231a10c6393e52'
  name: Nexus
  code: verified
  code_url: https://etherscan.io/address/0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a#code
  proxy_of: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  copies: 44187
  family: 4eea404f9f4884a4e1ff006dad6ccaf4
  upgradeable: 'yes'
value:
  usd: 1624
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: Replace the stored owner through the account before the owner key's account takes real code, or move that
  key to code that answers ERC-1271.
evidence_level: source
checks:
- id: account-not-7702
  code: '0xb134e727b79392947520714330231a10c6393e52'
  is: contract
  bytes: 107
  says: the address is a 107-byte contract, not an EIP-7702 delegation
  for:
  - notes
- id: account-id
  call: '0xb134e727b79392947520714330231a10c6393e52'
  fn: accountId()(string)
  is: biconomy.nexus.1.2.0
  says: the account names itself Biconomy Nexus 1.2.0
  for:
  - notes
- id: init
  call: '0xb134e727b79392947520714330231a10c6393e52'
  fn: isInitialized()(bool)
  is: true
  says: the account is initialized at the block
  for:
  - notes
- id: installed-validator
  call: '0xb134e727b79392947520714330231a10c6393e52'
  fn: getValidatorsPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 20
  is:
  - - '0xadeff5a0684392c4c273a9c638d1db8c5dfd0098'
  - '0x0000000000000000000000000000000000000001'
  says: one validator module is installed, the SuperDestinationValidator
  for:
  - notes
- id: installed-executors
  call: '0xb134e727b79392947520714330231a10c6393e52'
  fn: getExecutorsPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 20
  is:
  - - '0x6ac58e854798d4aae5989b18ad5a1c0ff17817ef'
    - '0x9cc8edcc41154aafc74d261ad3d87140d21f6281'
  - '0x0000000000000000000000000000000000000001'
  says: two executor modules are installed, both SuperDestinationExecutors of the same flow
  for:
  - notes
- id: dflt-const
  bytecode: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  has: 7f000000000000000000000000b46b4773c5f53ff941533f5dfeffd0713f5f9f8e
  says: the implementation's bytecode holds SuperValidator 0xb46b…9f8e as its immutable default validator
  for:
  - notes
- id: nonce-validator
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/base/ModuleManager.sol
  lines:
  - 643
  - 645
  has: if (validator == address(0)) { return _DEFAULT_VALIDATOR;
  says: a user operation whose nonce names no validator goes to the default validator
  for:
  - notes
- id: nexus-validate
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/Nexus.sol
  lines:
  - 139
  - 141
  has: validationData = IValidator(validator).validateUserOp(userOp, userOpHash);
  says: the account hands each user operation to the chosen validator module
  for:
  - notes
- id: execute-entry-only
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/Nexus.sol
  line: 149
  has: function execute(ExecutionMode mode, bytes calldata executionCalldata) external payable onlyEntryPoint withHook
    {
  says: execute, the account's way to move funds, runs only for the EntryPoint
  for:
  - evidence-3
  - what
- id: base-entry-only
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/base/BaseAccount.sol
  line: 44
  has: require(msg.sender == _ENTRYPOINT, AccountAccessUnauthorized());
  says: onlyEntryPoint refuses any other caller
  for:
  - justification
  - notes
- id: install-self
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/Nexus.sol
  line: 231
  has: function installModule(uint256 moduleTypeId, address module, bytes calldata initData) external payable virtual
    override onlyEntryPointOrSelf {
  says: installModule, the way to install a validator with a new owner, is callable only by the EntryPoint or the
    account
  for:
  - action
  - what
- id: upgrade-self
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/Nexus.sol
  line: 510
  has: function _authorizeUpgrade(address newImplementation) internal virtual override(UUPSUpgradeable) onlyEntryPointOrSelf
    {
  says: the UUPS upgrade is authorized only for the EntryPoint or the account, with no separate admin
  for:
  - notes
- id: v-userop
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidator.sol
  lines:
  - 47
  - 58
  has: bool isValid = _isSignatureValid(signer, _userOp.sender, sigData.validUntil, sigData.validAfter);
  says: validateUserOp requires the account initialized, verifies the merkle proof and checks the signer against
    the account
  for:
  - what
- id: v-branches
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  lines:
  - 169
  - 192
  has: if (owner.code.length == 0 || _is7702Account(owner.code)) {
  says: an owner without code or with a delegation is checked by plain ECDSA; an owner with real code is asked through
    ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: v-7702-owner
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  lines:
  - 172
  - 173
  has: return _processECDSASignature(sigData);
  says: an owner whose account holds an EIP-7702 delegation keeps the plain ECDSA path
  for:
  - evidence-2
  - what
- id: v-recover
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  lines:
  - 199
  - 204
  has: signer = ECDSA.recover(ethSignedMessageHash, sigData.signature);
  says: the stored-owner path recovers the signature with ECDSA
  for:
  - what
- id: v-match
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  lines:
  - 240
  - 244
  has: return signer == _accountOwners[sender] && isValid;
  says: the recovered signer must equal the owner stored for the account
  for:
  - evidence-1
  - what
- id: entry-point
  call: '0xb134e727b79392947520714330231a10c6393e52'
  fn: entryPoint()(address)
  args: []
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the account uses EntryPoint v0.7, which calls validateUserOp
  for:
  - justification
  - what
- id: deposit
  call: '0xb134e727b79392947520714330231a10c6393e52'
  fn: getDeposit()(uint256)
  args: []
  is: '0'
  says: the account has no EntryPoint deposit at the block
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb134e727b79392947520714330231a10c6393e52'
  is: '3261434411'
  says: the account holds 3,261,434,411 wei ETH at the block, the prefund a bundler can take
  for:
  - justification
- id: v-owner-set
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  lines:
  - 73
  - 79
  has: _accountOwners[msg.sender] = owner;
  says: onInstall stores the owner for the account that installs the validator, and reverts if that account is already
    initialized
  for:
  - action
  - what
- id: oz-ecrecover
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the precompile directly, with all gas forwarded, so no fixed gas amount can fall short
  for:
  - notes
- id: dst-refuses
  source: '0xadeff5a0684392c4c273a9c638d1db8c5dfd0098'
  file: src/validators/SuperDestinationValidator.sol
  lines:
  - 26
  - 29
  has: revert NOT_IMPLEMENTED();
  says: the installed destination validator reverts on user operations; it serves only cross-chain destination checks
  for:
  - notes
- id: dst-exec-gated
  source: '0x6ac58e854798d4aae5989b18ad5a1c0ff17817ef'
  file: src/executors/SuperDestinationExecutor.sol
  lines:
  - 119
  - 123
  has: if (validationResult != DESTINATION_SIGNATURE_MAGIC_VALUE) revert INVALID_SIGNATURE();
  says: the installed destination executor pays out only when the destination validator approves an owner-signed
    merkle root
  for:
  - what
- id: owner-stored
  call: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  fn: getAccountOwner(address)(address)
  args:
  - '0xb134e727b79392947520714330231a10c6393e52'
  is: '0x35c4215c641ce82fe97a052a03e618fea2a505fb'
  says: the default validator stores 0x35c4…05fb as this account's owner
  for:
  - evidence-1
  - what
  - whose
- id: owner-stored-dst
  call: '0xadeff5a0684392c4c273a9c638d1db8c5dfd0098'
  fn: getAccountOwner(address)(address)
  args:
  - '0xb134e727b79392947520714330231a10c6393e52'
  is: '0x35c4215c641ce82fe97a052a03e618fea2a505fb'
  says: the installed destination validator stores the same owner for this account
  for:
  - notes
- id: owner-eoa
  code: '0x35c4215c641ce82fe97a052a03e618fea2a505fb'
  is: empty
  says: 'the stored owner has no code today: a plain private key'
  for:
  - whose
- id: owner-nonce
  nonce: '0x35c4215c641ce82fe97a052a03e618fea2a505fb'
  is: 83
  says: the owner key has sent 83 transactions and is in use
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb134e727b79392947520714330231a10c6393e52'
  is: '899776183111281266'
  says: the account holds 0.899776183111281266 WETH
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: The card is a sound migration notice. All 27 re-run checks match their says and the header facts re-read clean, including the WETH balance my own gateway reads confirm (0.899776183111281266). The mechanism is read end to end: the 107-byte initialized proxy, the immutable default SuperValidator plus the installed SuperDestinationValidator both ending in the stored-owner comparison for owner 0x35c4215c (a plain wallet, 83 transactions, no code, my reads on both validators), the plain-ECDSA branch for a no-code or delegated owner, the ERC-1271 branch that reverts when a real-code owner does not answer, EntryPoint-only execution, and owner replacement only through the account's own validated frames. The corrected unfixed no-vouch line is right: for a real-code owner the validator skips recovery (lines 172-173) and asks the code, so the amendment's vouch never enters. INFORMATIONAL funds-locked follows the migration-notice rubric."
  claims: "4093584ba93aecc2dc95e8f282591f61fbd90bfa09a3a8d6436246058c95ac5b"
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the owner's account takes real code with no ERC-1271 answer; the EntryPoint earns nothing and the vouch never enters, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "e059466605fbeead4aaab39124ce9977d663c3fe562dacd4feb9141ca2780b05"
related: []
---

## What happens

The account acts only on signatures its stored owner key signs. If that key's account takes real code, the validator asks the code through ERC-1271; a delegation keeps plain ECDSA. The EntryPoint sends the check and earns nothing; the vouch never enters, so code that cannot answer locks the account.

## Evidence

- [SuperValidator](https://etherscan.io/address/0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e#code) accepts an operation only when the signature recovers the owner stored for this account (0x35C4…).
- An owner with real code is asked through ERC-1271; a delegated owner keeps plain ECDSA: [SuperValidatorBase](https://etherscan.io/address/0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e#code).
- The account holds 0.8998 WETH and its execute runs only for the EntryPoint: [Nexus](https://etherscan.io/address/0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a#code).

## Reviewer notes

### Mechanism

This address is an ERC-1967 proxy to the verified Nexus 1.2.0 implementation 0xa3aa31f8…5b3a, initialized at the block. A user operation's nonce names a validator, or none names the default SuperValidator 0xb46b…9f8e; the installed one refuses user operations. validateUserOp verifies a merkle proof over the operation hash, then _processSignatureForAccountType (SuperValidatorBase.sol lines 157-193): the sender is this proxy, not a 7702 account, so it reads _accountOwners[sender], stored by onInstall (lines 73-81). An owner without code is checked with ECDSA recovery against the stored owner (lines 199-204, 240-244); the stored owner is 0x35c4…05fb, an EOA. Real code on the owner makes lines 181-192 ask it through ERC-1271; a 7702 delegation keeps the ECDSA path (lines 172-173). The EntryPoint calls validateUserOp and earns nothing; a bundler that sends the transaction is paid the gas fee from the prefund (no deposit and 3,261,434,411 wei ETH; checks entry-point, deposit, eth), but no sender can make the vouch apply: a real-code owner is asked through ERC-1271, not ecrecover. Execution runs only for the EntryPoint (Nexus.sol line 149) or an installed executor. onInstall is keyed to msg.sender; installModule and the UUPS upgrade are onlyEntryPointOrSelf (Nexus.sol lines 231, 510), so replacing the stored owner needs the account itself through the EntryPoint — the current key's signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 44,187 addresses run this code.
- Ruled out: the copied own-key fault: a 107-byte proxy, not 7702, so the validator's own-key branch (lines 240-242) never applies and an owner is stored.
- Ruled out: no fixed-gas recovery: OpenZeppelin ECDSA forwards all gas (ECDSA.sol line 148).
- Ruled out: a signature-free exit: execute is EntryPoint-only (Nexus.sol line 149, BaseAccount.sol line 44); the destination executor pays out only on the validator's approval (lines 119-123).
- Ruled out: an owner settable by anyone: onInstall is keyed to msg.sender, so only the account sets its owner; both validators return 0x35c4215c641ce82fe97a052a03e618fea2a505fb.
- Ruled out: a dead owner: 0x35c4215c641ce82fe97a052a03e618fea2a505fb has no code and 83 transactions at the block.
- Ruled out: no ERC-1271 path: found one (lines 181-192); the notice covers code that does not answer. The vouch never enters: a real-code owner skips recovery (lines 172-173).
- Stays no-vouch: the EntryPoint sends validateUserOp and earns nothing (entry-point); the vouch never enters because a real-code owner takes the ERC-1271 branch (v-branches).
- Ruled out: a pending cross-chain intent: none in the dossier's tables for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the EntryPoint sends the check and earns nothing; the vouch never enters, so no-vouch stays.
