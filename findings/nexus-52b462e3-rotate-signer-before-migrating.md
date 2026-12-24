---
id: nexus-52b462e3-rotate-signer-before-migrating
format: 2
title: Nexus account's stored owner key to rotate before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the validator asks code, not a recovery, so no vouch reaches it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52b462e3a9ff6f9821b7ea06f4586154666723da'
  name: Nexus
  project: biconomy
  code: verified
  code_url: https://etherscan.io/address/0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a#code
  proxy_of: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  copies: 44187
  family: 4eea404f9f4884a4e1ff006dad6ccaf4
  upgradeable: 'yes'
value:
  usd: 1791
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: Have the owner sign a user operation that sets another plain owner on both validators before that account
  takes real code.
evidence_level: source
checks:
- id: acct-code
  code: '0x52b462e3a9ff6f9821b7ea06f4586154666723da'
  is: contract
  bytes: 107
  says: the account is a 107-byte proxy contract, not a 7702-delegated account
  for:
  - notes
- id: accountid
  call: '0x52b462e3a9ff6f9821b7ea06f4586154666723da'
  fn: accountId()(string)
  is: biconomy.nexus.1.2.0
  says: the account names itself biconomy.nexus.1.2.0
  for:
  - project
- id: initialized
  call: '0x52b462e3a9ff6f9821b7ea06f4586154666723da'
  fn: isInitialized()(bool)
  is: true
  says: the account is initialized
  for:
  - notes
- id: validators
  call: '0x52b462e3a9ff6f9821b7ea06f4586154666723da'
  fn: getValidatorsPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 20
  is:
  - - '0xadeff5a0684392c4c273a9c638d1db8c5dfd0098'
  - '0x0000000000000000000000000000000000000001'
  says: the only validator module installed on the account is 0xadeff5a0684392c4c273a9c638d1db8c5dfd0098
  for:
  - what
- id: executors
  call: '0x52b462e3a9ff6f9821b7ea06f4586154666723da'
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
  call: '0x52b462e3a9ff6f9821b7ea06f4586154666723da'
  fn: getActiveHook()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no hook is set on the account
  for:
  - notes
- id: defaultvalidator
  bytecode: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  has: 7f000000000000000000000000b46b4773c5f53ff941533f5dfeffd0713f5f9f8e
  says: the implementation's code holds SuperValidator 0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e as a constant
  for:
  - notes
- id: mmhandle
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/base/ModuleManager.sol
  lines:
  - 643
  - 645
  has: return _DEFAULT_VALIDATOR;
  says: a zero validator in the nonce selects the default validator
  for:
  - notes
- id: mmrotate
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/base/ModuleManager.sol
  line: 62
  has: Nexus.execute(_DEFAULT_VALIDATOR.onInstall
  says: the account initializes the default validator by calling its install function through execute
  for:
  - notes
- id: svstored
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  line: 244
  has: return signer == _accountOwners[sender] && isValid;
  says: the default validator accepts a signature only from the owner stored for the account
  for:
  - evidence-1
  - what
- id: svowner
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  line: 172
  has: if (owner.code.length == 0 || _is7702Account(owner.code)) {
  says: the owner is treated as a plain key while it has no code or only a 7702 delegation
  for:
  - evidence-1
  - justification
  - what
- id: sv1271
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  line: 186
  has: try IERC1271(owner).isValidSignature(messageHash, sigData.signature) returns (bytes4 result) {
  says: an owner with real code is asked through its own approve call instead of a signature recovery
  for:
  - evidence-1
  - justification
  - what
- id: svrevert
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  line: 192
  has: revert NOT_EIP1271_SIGNER();
  says: the validator refuses an owner whose real code does not answer
  for:
  - justification
  - what
- id: selfowner
  call: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  fn: getAccountOwner(address)(address)
  args:
  - '0x52b462e3a9ff6f9821b7ea06f4586154666723da'
  is: '0x4a24fd841e74c28309bca5730b40679e18c5fca0'
  says: the default validator stores owner 0x4a24fd841e74c28309bca5730b40679e18c5fca0 for this account
  for:
  - what
  - whose
- id: dstowner
  call: '0xadeff5a0684392c4c273a9c638d1db8c5dfd0098'
  fn: getAccountOwner(address)(address)
  args:
  - '0x52b462e3a9ff6f9821b7ea06f4586154666723da'
  is: '0x4a24fd841e74c28309bca5730b40679e18c5fca0'
  says: the installed bridge validator stores the same owner for this account
  for:
  - evidence-2
  - what
- id: ownereoa
  code: '0x4a24fd841e74c28309bca5730b40679e18c5fca0'
  is: empty
  says: the stored owner has no code at the block
  for:
  - what
  - whose
- id: ownernonce
  nonce: '0x4a24fd841e74c28309bca5730b40679e18c5fca0'
  is: 895
  says: the stored owner has sent 895 transactions
  for:
  - whose
- id: dstcheck
  source: '0xadeff5a0684392c4c273a9c638d1db8c5dfd0098'
  file: src/validators/SuperDestinationValidator.sol
  line: 56
  has: bool isValid = _isSignatureValid(signer, sender, sigData.validUntil);
  says: the bridge validator checks signatures with the same stored-owner rule
  for:
  - evidence-2
  - what
- id: dstexec
  call: '0x6ac58e854798d4aae5989b18ad5a1c0ff17817ef'
  fn: SUPER_DESTINATION_VALIDATOR()(address)
  is: '0xadeff5a0684392c4c273a9c638d1db8c5dfd0098'
  says: the installed bridge executor checks its signatures through 0xadeff5a0684392c4c273a9c638d1db8c5dfd0098
  for:
  - evidence-2
- id: dstnouserop
  source: '0xadeff5a0684392c4c273a9c638d1db8c5dfd0098'
  file: src/validators/SuperDestinationValidator.sol
  line: 28
  has: revert NOT_IMPLEMENTED();
  says: the installed bridge validator refuses user operations itself
  for:
  - notes
- id: execute
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/Nexus.sol
  line: 149
  has: function execute(ExecutionMode mode, bytes calldata executionCalldata) external payable onlyEntryPoint withHook
    {
  says: execution goes through the account's execute, callable only by the entry point
  for:
  - action
  - evidence-3
  - what
- id: epguard
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/base/BaseAccount.sol
  line: 44
  has: require(msg.sender == _ENTRYPOINT, AccountAccessUnauthorized());
  says: onlyEntryPoint refuses any other caller
  for:
  - notes
- id: upgrade
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/Nexus.sol
  line: 510
  has: onlyEntryPointOrSelf
  says: the implementation upgrade is callable only by the entry point or the account itself
  for:
  - notes
- id: rotate
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  lines:
  - 73
  - 88
  has: _accountOwners[msg.sender]
  says: the validators' install and uninstall functions, called by the account, set and replace the stored owner
  for:
  - action
  - justification
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x52b462e3a9ff6f9821b7ea06f4586154666723da'
  is: '992591284858596607'
  says: the account holds 0.992591284858596607 WETH
  for:
  - evidence-3
  - what
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: an EIP-7702 delegation keeps recovering; real code needs the account's own vouch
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
  note: "tools/verify_card.py, another model, from --prepare: The card is a sound migration notice. All 26 re-run checks match their says and the header facts re-read clean, including the WETH balance my own gateway reads confirm (0.992591284858596607). The mechanism is read end to end: the 107-byte initialized proxy, the immutable default SuperValidator plus the installed SuperDestinationValidator both ending in the stored-owner comparison for owner 0x4a24fd84 (a plain wallet, 895 transactions, no code, my reads on both validators), the ERC-1271 branch for a real-code owner, EntryPoint-only execution, and owner replacement only through the account's own validated frames. The corrected unfixed no-vouch line is right: for a real-code owner the validator never recovers a signature (line 172 branches on the owner's code), it asks the code, so the amendment's vouch never reaches these checks. INFORMATIONAL funds-locked follows the migration-notice rubric."
  claims: "9d006027eb77c10552d21cc60f80296f6811127939f05f440be60b0d9332ff55"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: once the owner has real code the validator asks it through ERC-1271 instead of recovering, so the vouch cannot reach the check; checks ok on node"
  claims: "56f703258651d0b1f00353581bc2413c2790286430aa5ab43b84787c4441172c"
related: []
---

## What happens

Operations pass only on the owner key the validators store. That key counts while its account is a plain key or a 7702 delegation. With real code there the validator asks its code by ERC-1271 instead of recovering, so no vouch reaches the check; nothing validates and the 0.99 WETH locks.

## Evidence

- [The default validator](https://etherscan.io/address/0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e#code) accepts an operation only when the signer matches the owner it stores; an owner with real code must approve instead.
- [The installed bridge validator](https://etherscan.io/address/0xadeff5a0684392c4c273a9c638d1db8c5dfd0098#code) stores the same owner for the account and checks the bridge executor's signatures against it.
- [The account](https://etherscan.io/address/0x52b462e3a9ff6f9821b7ea06f4586154666723da#code) holds 0.9926 WETH, and its execution is entry-point-only, so nothing moves while validation fails.

## Reviewer notes

### Mechanism

The address is an initialized 107-byte ERC-1967 proxy of Nexus 0xa3aa…5b3a. One validator module is installed, SuperDestinationValidator 0xadeff5…0098, whose validateUserOp reverts; a zero validator nonce falls through to the immutable default, SuperValidator 0xb46b…8f8e. The bridge executor 0x6ac58e…17ef checks its signatures through 0xadeff5…0098. Both validators share SuperValidatorBase and store owner 0x4a24…fcA0 for this account, a plain account with 895 sent transactions and no code. SuperValidator.validateUserOp (lines 47-58) requires the account initialized, recovers a signer (_processSignatureForAccountType, 166-192: ECDSA while the owner has no code or a delegation prefix; with real code there, ERC-1271, then revert NOT_EIP1271_SIGNER), then requires the signer to equal the stored owner (line 244). The account's ERC-1271 (Nexus.sol 367-385) routes to the same validators; execute is EntryPoint-only (Nexus.sol 149) and the upgrade onlyEntryPointOrSelf (Nexus.sol 510). onUninstall then onInstall (SuperValidatorBase.sol 73-88), through execute (ModuleManager.sol 62), replace the owner. The vouch cannot reach the check: once the owner has code the validator asks it through ERC-1271 instead of ecrecover (checks svowner, sv1271, svrevert).

### Checks

- Header facts: this address alone, at block 26,438,999; 44,187 addresses run this code.
- Ruled out: The copied own-key card: both validators store a separate owner for this account; the own-key branch runs only while the account's code is a 7702 delegation, and this address is an initialized proxy.
- Stays no-vouch: once the owner has code the validator asks its code through ERC-1271 instead of recovering, so the vouch cannot reach the check whoever sends (checks svowner, sv1271, svrevert).
- Ruled out: A signature checked later: the bridge executor checks the intent's signature in the same call, before it acts (its lines 119-123); migration voids only the signer's pending intent.
- Ruled out: A signature-free path: execute is EntryPoint-only, the upgrade onlyEntryPointOrSelf, and the fallback calls installed handlers; nothing moves funds or replaces the owner without the owner key.
- Ruled out: A break with nobody migrating: no fixed gas stipend sits on the recovery, nothing fails until the owner's account takes real code, and the owner is live.
- Ruled out: An unused address: the account is initialized, one validator and two executors are installed, and it holds 0.9926 WETH.
- Ruled out: The row's copy count: 44,187 belongs to the delegation-code family; this is a separate Nexus 1.2.0 proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: the validator asks the owner's code instead of recovering, so the vouch cannot reach the check; stays no-vouch.
