---
id: nexus-f045bef4-rotate-signer-before-migrating
format: 2
title: Funds lock if the owner's account takes real code that cannot answer ERC-1271
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code with no ERC-1271 answer; the owner can move the
  funds first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf045bef421f43e2144a394929abe3612c6af6962'
  name: Nexus
  project: biconomy
  code: verified
  code_url: https://etherscan.io/address/0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a#code
  proxy_of: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  copies: 44187
  family: 4eea404f9f4884a4e1ff006dad6ccaf4
  upgradeable: 'yes'
value:
  usd: 3622
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: Confirm the owner's new code answers ERC-1271 for this validator's signatures before that account takes
  real code, or move the funds first.
evidence_level: source
checks:
- id: acct-code
  code: '0xf045bef421f43e2144a394929abe3612c6af6962'
  is: contract
  bytes: 107
  says: the account holds real code, a 107-byte EIP-1967 proxy, not an EIP-7702 delegation
  for:
  - notes
- id: accountid
  call: '0xf045bef421f43e2144a394929abe3612c6af6962'
  fn: accountId()(string)
  is: biconomy.nexus.1.2.0
  says: 'the account names itself and its team: biconomy.nexus.1.2.0'
  for:
  - project
- id: default-validator
  call: '0xf045bef421f43e2144a394929abe3612c6af6962'
  data: '0x9517e29f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b46b4773c5f53ff941533f5dfeffd0713f5f9f8e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  reverts_with: '0xabc3af79'
  says: installing 0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e as a validator reverts DefaultValidatorAlreadyInstalled,
    thrown only for the default
  for:
  - what
- id: v-owner
  call: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  fn: getAccountOwner(address)(address)
  args:
  - '0xf045bef421f43e2144a394929abe3612c6af6962'
  is: '0x0c9e25f360807da04549a69baec94c9fda1d41a7'
  says: the default validator stores owner 0x0c9e25f360807da04549a69baec94c9fda1d41a7 for this account
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: dest-owner
  call: '0xadeff5a0684392c4c273a9c638d1db8c5dfd0098'
  fn: getAccountOwner(address)(address)
  args:
  - '0xf045bef421f43e2144a394929abe3612c6af6962'
  is: '0x0c9e25f360807da04549a69baec94c9fda1d41a7'
  says: the account's other installed validator, SuperDestinationValidator, stores the same owner
  for:
  - notes
- id: v-init
  call: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  fn: isInitialized(address)(bool)
  args:
  - '0xf045bef421f43e2144a394929abe3612c6af6962'
  is: true
  says: the default validator reports this account as initialized
  for:
  - notes
- id: v-ecdsa
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  lines:
  - 199
  - 204
  has: signer = ECDSA.recover(ethSignedMessageHash, sigData.signature);
  says: an EOA owner's signature is recovered with plain ECDSA
  for:
  - evidence-1
  - what
- id: v-compare
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  lines:
  - 240
  - 244
  has: return signer == _accountOwners[sender] && isValid;
  says: the recovered signer must equal the owner stored for the account (the sender itself only for a 7702 sender)
  for:
  - evidence-1
  - what
- id: v-ownkey
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  lines:
  - 166
  - 173
  has: if (owner.code.length == 0 || _is7702Account(owner.code)) {
  says: an owner with real code skips the ECDSA branch; a 7702-delegated owner is treated as an EOA
  for:
  - action
  - justification
  - what
- id: v-erc1271
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  lines:
  - 186
  - 192
  has: try IERC1271(owner).isValidSignature(messageHash, sigData.signature) returns (bytes4 result) {
  says: a contract owner is asked through ERC-1271 and the check reverts with NOT_EIP1271_SIGNER when it does not
    answer
  for:
  - action
  - justification
  - what
- id: v-oninstall
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  lines:
  - 73
  - 80
  has: _accountOwners[msg.sender] = owner;
  says: the owner is set only at installation by the installing account, and no other function writes it
  for:
  - notes
- id: v-team
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidator.sol
  line: 14
  has: /// @author Superform Labs
  says: the default validator's verified source names Superform Labs as its author
  for:
  - what
- id: n-execute
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/Nexus.sol
  line: 149
  has: function execute(ExecutionMode mode, bytes calldata executionCalldata) external payable onlyEntryPoint withHook
    {
  says: execute is callable only by the EntryPoint
  for:
  - evidence-2
  - what
- id: n-entrypoint
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/base/BaseAccount.sol
  line: 44
  has: require(msg.sender == _ENTRYPOINT, AccountAccessUnauthorized());
  says: onlyEntryPoint refuses any other caller
  for:
  - evidence-2
  - what
- id: n-install
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/Nexus.sol
  line: 231
  has: function installModule(uint256 moduleTypeId, address module, bytes calldata initData) external payable virtual
    override onlyEntryPointOrSelf {
  says: installing a module needs the EntryPoint or a self-call
  for:
  - evidence-2
  - what
- id: n-upgrade
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/Nexus.sol
  line: 510
  has: function _authorizeUpgrade(address newImplementation) internal virtual override(UUPSUpgradeable) onlyEntryPointOrSelf
    {
  says: upgrading the account's implementation needs the EntryPoint or a self-call
  for:
  - evidence-2
  - what
- id: n-handle
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/base/ModuleManager.sol
  lines:
  - 644
  - 645
  has: if (validator == address(0)) { return _DEFAULT_VALIDATOR;
  says: a zero validator in the nonce selects the default validator
  for:
  - notes
- id: n-default
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/base/ModuleManager.sol
  lines:
  - 220
  - 221
  has: revert DefaultValidatorAlreadyInstalled();
  says: installing a validator equal to the default reverts, the only throw of this error
  for:
  - notes
- id: n-ctor
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/base/ModuleManager.sol
  line: 70
  has: _DEFAULT_VALIDATOR = _defaultValidator;
  says: the default validator is fixed in the implementation at deployment
  for:
  - notes
- id: owner-code
  code: '0x0c9e25f360807da04549a69baec94c9fda1d41a7'
  is: empty
  says: the stored owner is an EOA with no code
  for:
  - evidence-3
  - whose
- id: owner-nonce
  nonce: '0x0c9e25f360807da04549a69baec94c9fda1d41a7'
  is: 1560
  says: the owner key is a live wallet with 1,560 transactions
  for:
  - evidence-3
  - whose
- id: acct-balance
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf045bef421f43e2144a394929abe3612c6af6962'
  is: '2007001219324185690'
  says: the account holds 2.007 WETH
  for:
  - evidence-3
  - whose
- id: executor-gate
  source: '0x9cc8edcc41154aafc74d261ad3d87140d21f6281'
  file: src/executors/SuperExecutorBase.sol
  lines:
  - 108
  - 112
  has: if (!_initialized[msg.sender]) { revert NOT_INITIALIZED();
  says: the installed SuperExecutor runs only for a caller that installed it, so its path starts in the account's
    own frame
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: 0x
  says: EntryPoint v0.7 handleOps accepts a coded caller (Multicall3), so the owner can send its own operation
  for:
  - what
  - justification
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: The card is a sound migration notice. All 24 re-run checks match their says and the header facts re-read clean. The mechanism is read end to end: the 107-byte proxy shape, the default-validator identity proven on chain by the DefaultValidatorAlreadyInstalled revert (thrown only for the default), the recover-and-compare against the stored owner, the branch table for owner code states (no code or 7702 delegation recovers; real code is asked through Safe-style then ERC-1271, refusing otherwise), and every entry EntryPoint-gated. The unfixed no-vouch line is right: for a real-code owner the validator never recovers, it asks the code, so the amendment's transient-storage vouch never reaches the check. INFORMATIONAL funds-locked follows the migration-notice rubric, and the action names the ERC-1271 confirmation or the move-first alternative. My own gateway reads agree on the owner (no code, 1,560 transactions) and the 2.007 WETH."
  claims: "b9be0e6b9ea05331b27aabe849e9fd9b92669002dc308df6ff6cedabdd60e53d"
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the owner's account takes real code with no ERC-1271 answer; the owner can move the funds first.; checks re-ran on the node at the block"
  claims: "682f3962539a469b69dc2d583a4d7226fe27348fe735e874674fdeea3de97f22"
related: []
---

## What happens

This Nexus proxy validates with an owner key its default validator stores: Superform's SuperValidator. The owner can send its own operation on EntryPoint v0.7, but real code is asked through ERC-1271, not ecrecover, so the vouch never applies; code that cannot answer locks the account.

## Evidence

- [SuperValidator](https://repo.sourcify.dev/contracts/full_match/1/0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e/) recovers each signature with ECDSA and compares it with the account's stored owner.
- [Nexus](https://etherscan.io/address/0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a#code) runs calls only for the EntryPoint: execution, module changes and upgrades need a validated operation.
- [The account](https://etherscan.io/address/0xf045bef421f43e2144a394929abe3612c6af6962) holds 2.007 WETH; its owner key is an ordinary wallet with 1,560 transactions.

## Reviewer notes

### Mechanism

A 107-byte EIP-1967 proxy on verified Nexus 1.2.0. validateUserOp takes the validator from the nonce; zero selects the default. Installing 0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e reverts with DefaultValidatorAlreadyInstalled, thrown only for the default: it is the default validator, Superform's SuperValidator, not K1MeeValidator. After its initialized check it reads the signature: a 0xef0100 sender is its own ECDSA signer; otherwise the owner stored for the account is checked - no code or a 7702 delegation through ECDSA.recover, real code through Safe's check then ERC-1271, reverting NOT_EIP1271_SIGNER when neither answers. The recovered signer must equal the stored owner, or the sender for a 7702 sender. The owner mapping is written only in onInstall; module calls need onlyEntryPointOrSelf, and the default validator cannot be installed again; the account can install another validator or upgrade. Every entry is onlyEntryPoint: failed validation moves nothing. Under EIP-8151 the owner is an EOA now; a 7702-delegated owner still recovers as an EOA; real code skips the ECDSA branch, and only that code's ERC-1271 answer decides. The vouch does not reach here: the owner can send its own operation on EntryPoint v0.7, which accepts a coded caller (check handleops-open), but for real code the validator asks ERC-1271 instead of recovering, so no-vouch stays.

### Checks

- Header facts: this address alone, at block 26,438,999; 44,187 addresses run this code.
- Ruled out: erc1271: a contract owner is already asked through ERC-1271 (lines 186-192), so a migrated owner whose code answers still counts.
- Ruled out: breaks-by-itself: the stored owner is an EOA at the block and a 7702 delegation still recovers; nothing fails without a migration, and the dossier lists no replay or trace window.
- Ruled out: wrong-code: the copied card's fault runs through K1MeeValidator, not this account's path; this is a 107-byte proxy with a stored owner, not an EIP-7702 delegation.
- Ruled out: an executor path: the installed executors are Superform modules whose entry refuses a caller that did not install them (SuperExecutorBase.sol lines 108-112), so calls reach them only from the account's validated frame.
- Ruled out: copies: the 44,187 count belongs to the copied card's delegation family, not this card; this card judges this address alone.
- Sender ruling: the owner can send its own operation on EntryPoint v0.7 (check handleops-open); still not covered, because for real code the validator asks ERC-1271 instead of recovering (checks v-ownkey, v-erc1271), so the vouch is never consulted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the owner can send its own operation on EntryPoint v0.7, but real code is asked through ERC-1271, not ecrecover, so the vouch never reaches the check; stays no-vouch.
