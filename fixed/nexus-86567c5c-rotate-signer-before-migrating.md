---
id: nexus-86567c5c-rotate-signer-before-migrating
format: 2
title: Nexus account owner key to rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86567c5cb9bd001e8f6ce1b60b95038275a26d37'
  name: Nexus
  project: biconomy
  code: verified
  code_url: https://etherscan.io/address/0x0000000020fe2f30453074ad916edeb653ec7e9d#code
  proxy_of: '0x0000000020fe2f30453074ad916edeb653ec7e9d'
  copies: 190
  family: 9838bff7d89f6b86476e2b3e8b65ff31
  upgradeable: 'yes'
value:
  usd: 21
  whose: users
  basis: held
activity:
  txs_90d: 26
impact: funds-locked
action: Have the owner sign a user operation calling transferOwnership to another plain address before its account
  takes real code.
evidence_level: source
checks:
- id: acct-code
  code: '0x86567c5cb9bd001e8f6ce1b60b95038275a26d37'
  is: contract
  bytes: 107
  says: the account holds real code, a 107-byte proxy, not an EIP-7702 delegation
  for:
  - notes
- id: impl
  call: '0x86567c5cb9bd001e8f6ce1b60b95038275a26d37'
  fn: getImplementation()(address)
  is: '0x0000000020fe2f30453074ad916edeb653ec7e9d'
  says: the account runs Nexus 0x0000000020fe2f30453074ad916edeb653ec7e9d
  for:
  - notes
- id: accountid
  call: '0x86567c5cb9bd001e8f6ce1b60b95038275a26d37'
  fn: accountId()(string)
  is: biconomy.nexus.1.3.1
  says: the account names itself biconomy.nexus.1.3.1
  for:
  - notes
- id: initialized
  call: '0x86567c5cb9bd001e8f6ce1b60b95038275a26d37'
  fn: isInitialized()(bool)
  is: true
  says: the account is initialized
  for:
  - notes
- id: default
  call: '0x86567c5cb9bd001e8f6ce1b60b95038275a26d37'
  fn: getDefaultValidator()(address)
  is: '0x0000000002d3cc5642a748b6783f32c032616e03'
  says: the default validator is 0x0000000002d3cc5642a748b6783f32c032616e03
  for:
  - evidence-1
  - what
- id: validators-empty
  call: '0x86567c5cb9bd001e8f6ce1b60b95038275a26d37'
  fn: getValidatorsPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 20
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no other validator is installed on the account
  for:
  - evidence-1
  - what
- id: executors-empty
  call: '0x86567c5cb9bd001e8f6ce1b60b95038275a26d37'
  fn: getExecutorsPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 20
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no executor module is installed on the account
  for:
  - what
- id: hook
  call: '0x86567c5cb9bd001e8f6ce1b60b95038275a26d37'
  fn: getActiveHook()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no hook is set on the account
  for:
  - notes
- id: v-name
  call: '0x0000000002d3cc5642a748b6783f32c032616e03'
  fn: name()(string)
  is: K1MeeValidator
  says: the default validator is K1MeeValidator
  for:
  - notes
- id: v-version
  call: '0x0000000002d3cc5642a748b6783f32c032616e03'
  fn: version()(string)
  is: 1.1.0
  says: the validator reports version 1.1.0
  for:
  - notes
- id: owner
  call: '0x0000000002d3cc5642a748b6783f32c032616e03'
  fn: getOwner(address)(address)
  args:
  - '0x86567c5cb9bd001e8f6ce1b60b95038275a26d37'
  is: '0x015a226aecc0f61d160b1dcc596cbe3ed9919ff1'
  says: the validator's stored owner for this account is 0x015a226aecc0f61d160b1dcc596cbe3ed9919ff1
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: owner-code
  code: '0x015a226aecc0f61d160b1dcc596cbe3ed9919ff1'
  is: empty
  says: the owner has no code at the block
  for:
  - justification
  - whose
- id: owner-nonce
  nonce: '0x015a226aecc0f61d160b1dcc596cbe3ed9919ff1'
  is: 23
  says: the owner has nonce 23
  for:
  - whose
- id: v-userop
  source: '0x0000000002d3cc5642a748b6783f32c032616e03'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  line: 176
  has: address owner = getOwner(userOp.sender);
  says: validateUserOp checks the operation against the account's stored owner
  for:
  - evidence-1
  - what
- id: v-getowner
  source: '0x0000000002d3cc5642a748b6783f32c032616e03'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  line: 280
  has: 'return owner == address(0) ? smartAccount : owner;'
  says: getOwner returns the stored owner when one is set
  for:
  - evidence-1
  - what
- id: v-ecdsa
  source: '0x0000000002d3cc5642a748b6783f32c032616e03'
  file: contracts/lib/util/EcdsaHelperLib.sol
  lines:
  - 34
  - 36
  has: if (hash.tryRecover(signature) == expectedSigner) return true;
  says: the owner check compares ECDSA recoveries with the owner, with no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: v-transfer
  source: '0x0000000002d3cc5642a748b6783f32c032616e03'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  lines:
  - 112
  - 118
  has: smartAccountOwners[msg.sender] = newOwner;
  says: transferOwnership, called by the account, replaces its owner
  for:
  - action
  - evidence-2
  - justification
- id: v-noteoa
  source: '0x0000000002d3cc5642a748b6783f32c032616e03'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  line: 365
  has: return (size > 0) && (size != 23);
  says: a new owner with real code is refused; an EIP-7702 delegation passes
  for:
  - action
  - evidence-2
- id: n-validate
  source: '0x0000000020fe2f30453074ad916edeb653ec7e9d'
  file: contracts/nexus/Nexus.sol
  line: 140
  has: validationData = IValidator(validator).validateUserOp(userOp, userOpHash);
  says: Nexus hands each user operation to a validator module
  for:
  - what
- id: n-default
  source: '0x0000000020fe2f30453074ad916edeb653ec7e9d'
  file: contracts/nexus/base/ModuleManager.sol
  line: 688
  has: validator = _DEFAULT_VALIDATOR;
  says: a zero validator in the nonce selects the default validator
  for:
  - what
- id: n-execute
  source: '0x0000000020fe2f30453074ad916edeb653ec7e9d'
  file: contracts/nexus/Nexus.sol
  line: 148
  has: function execute(ExecutionMode mode, bytes calldata executionCalldata) external payable onlyEntryPoint withHook
    {
  says: execute is callable only by the EntryPoint
  for:
  - what
- id: n-entrypoint
  source: '0x0000000020fe2f30453074ad916edeb653ec7e9d'
  file: contracts/nexus/base/BaseAccount.sol
  line: 40
  has: require(msg.sender == _ENTRYPOINT, AccountAccessUnauthorized());
  says: onlyEntryPoint refuses any other caller
  for:
  - what
- id: n-executor
  source: '0x0000000020fe2f30453074ad916edeb653ec7e9d'
  file: contracts/nexus/base/ModuleManager.sol
  line: 71
  has: require(_getAccountStorage().executors.contains(msg.sender), InvalidModule(msg.sender));
  says: executeFromExecutor needs an installed executor module
  for:
  - what
- id: n-7702
  source: '0x0000000020fe2f30453074ad916edeb653ec7e9d'
  file: contracts/nexus/base/ModuleManager.sol
  line: 676
  has: if eq(extcodesize(address()), 23) {
  says: the 7702 own-key branch needs 23 bytes of code at the account
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x86567c5cb9bd001e8f6ce1b60b95038275a26d37'
  is: '11364342630240102'
  says: the account holds 0.011364342630240102 ETH
  for:
  - what
- id: tx
  tx: '0x240b38ee84c72294ac89a4b14cccbece894ca6d287b2cd9550cda3490ed20619'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a bundle sent to the EntryPoint at block 26,405,189 succeeded
  for:
  - evidence-3
- id: uop-log
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - null
  - '0x00000000000000000000000086567c5cb9bd001e8f6ce1b60b95038275a26d37'
  from: 26405189
  to: 26405189
  count: 1
  says: the EntryPoint logged one user operation of this account at block 26,405,189
  for:
  - evidence-3
- id: entrypoint-used
  call: '0x86567c5cb9bd001e8f6ce1b60b95038275a26d37'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: "the account trusts EntryPoint v0.7"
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
- who: r-86567c5c, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Biconomy Nexus 1.3.1 proxy account (impl 0x0000...7e9d; 190 copies), not an EIP-7702 delegation.
    Moved 7702-own-key-only (LOW) -> rotate-signer-before-migrating, INFORMATIONAL PQ-17, funds-locked: the only
    validator, K1MeeValidator 1.1.0 0x0000...6e03, accepts a user operation only when ECDSA recovers the stored
    owner 0x015a...1ff1 (no code), no ERC-1271; execute is EntryPoint-only, no executor or hook; so a migrated owner
    leaves 0.0114 ETH stuck unless transferOwnership ran first. Note for the owner: the shared K1MeeValidator 0x0000...6e03
    has no card; the richest copy 0x4a5d...e18e is left to review.rows copies. Refuter agreed with no objection.'
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "4efa1e74878fa8e123dbdacb0665a77e7ad3e538d8a36e83387d58f898244905"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to EntryPoint v0.7 itself; its own wallet runs first in that transaction and vouches for its signature."
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "6136e7fc723648c0b9cf899ba1d7ebbfacc63d3f125926f4a773e09ab833dea9"
related: []
---

## What happens

This Nexus account runs user operations only when K1MeeValidator recovers its stored owner's ECDSA signature. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7, so its wallet runs first and vouches; a wallet that can't vouch leaves the funds locked.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x0000000002d3cc5642a748b6783f32c032616e03#code) of K1MeeValidator, the account's only validator, needs ECDSA to recover the stored owner.
- [transferOwnership](https://etherscan.io/address/0x0000000002d3cc5642a748b6783f32c032616e03#code) lets the account name a new owner, which must not have real code.
- The EntryPoint ran a user operation of this account in a [bundle](https://etherscan.io/tx/0x240b38ee84c72294ac89a4b14cccbece894ca6d287b2cd9550cda3490ed20619) at block 26,405,189.

## Reviewer notes

### Mechanism

The address is a 107-byte EIP-1967 proxy of Nexus 0x0000000020fe2f30453074ad916edeb653ec7e9d (accountId biconomy.nexus.1.3.1), initialized. validateUserOp (Nexus.sol lines 106-141) hands the operation to the validator named in the nonce; a zero validator means the default one (ModuleManager.sol line 688), K1MeeValidator 1.1.0 at 0x0000000002d3cc5642a748b6783f32c032616e03; no other validator is installed. K1MeeValidator.validateUserOp (line 176) reads the account's stored owner, and every signature mode ends in EcdsaHelperLib.isValidSignature (lines 34-35), which only compares ECDSA recoveries with that owner; there is no ERC-1271 call to the owner. The owner 0x015a226aecc0f61d160b1dcc596cbe3ed9919ff1 has no code and nonce 23. transferOwnership (lines 112-118), called by the account itself, so through a user operation the owner signs, replaces the owner with an address that has no real code (_isNotEoa, line 365, lets an EIP-7702 delegation through); installing another validator also needs the owner's operation. execute is EntryPoint-only (Nexus.sol line 148, BaseAccount.sol line 40) and executeFromExecutor needs an installed executor (ModuleManager.sol line 71); none is installed and no hook is set, so an owner that moves to real code without rotating leaves the account's 0.011364342630240102 ETH with no way out.

### Checks

- Header facts: this address alone, at block 26,438,999; 190 addresses run this code.
- Ruled out: The old root issue (own-key-only account logic): the own-key recoveries in initializeAccount (Nexus.sol line 375) and PREP mode run only for a 23-byte EIP-7702 delegation or an uninitialized account; this address is a 107-byte initialized proxy, so neither applies. This card replaces the old LOW card for this address.
- Ruled out: An ERC-1271 route for an owner with code: EcdsaHelperLib compares ECDSA recoveries only, and onInstall and transferOwnership refuse an owner with real code.
- Ruled out: Card k1meevalidator-00000000-ecdsa-validator is another K1MeeValidator deployment (0x00000000d12897ddadc2044614a9677b191a2d95) under quantum exposure, not this account's EIP-8151 notice; no card exists for 0x0000000002d3cc5642a748b6783f32c032616e03.
- Ruled out: A break with nobody migrating: the dossier lists no replay for this code and the recovery is not given a fixed gas amount in the sources read.
- Ruled out: Copies: 190 addresses run this proxy code, each with its own validator owner; the dossier's richest is 0x4a5d0531ae0d62520f5a0d6d6b893a8a9afde18e (about $62,965), not judged here.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
