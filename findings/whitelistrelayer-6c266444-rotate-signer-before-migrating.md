---
id: whitelistrelayer-6c266444-rotate-signer-before-migrating
format: 2
title: WhitelistRelayer signers must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed path not active at the block; a manager role can replace a signer before its account takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c26644431181435124ce1a7d418d32155969a93'
  name: WhitelistRelayer
  code: verified
  code_url: https://etherscan.io/address/0x6c26644431181435124ce1a7d418d32155969a93#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have a platform manager or users manager set signers with setPlatformSigner or setUserWalletConfig, and
  rotate them before real code.
evidence_level: source
checks:
- id: code
  code: '0x6c26644431181435124ce1a7d418d32155969a93'
  is: contract
  bytes: 24219
  says: the address holds the 24,219-byte WhitelistRelayer code
  for:
  - notes
- id: impl-slot
  storage: '0x6c26644431181435124ce1a7d418d32155969a93'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: this address is not a proxy'
  for:
  - notes
- id: token
  call: '0x6c26644431181435124ce1a7d418d32155969a93'
  fn: token()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: token() reads 0x0 at the block
  for:
  - notes
- id: entry-point
  call: '0x6c26644431181435124ce1a7d418d32155969a93'
  fn: entryPoint()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: entryPoint() reads 0x0 at the block
  for:
  - evidence-3
  - justification
  - what
- id: whitelist
  call: '0x6c26644431181435124ce1a7d418d32155969a93'
  fn: getWhitelistLength()(uint256)
  is: 0
  says: getWhitelistLength() is 0 at the block
  for:
  - notes
- id: manual-wallet
  call: '0x6c26644431181435124ce1a7d418d32155969a93'
  fn: manualOperationsWallet()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: manual mode is off at the block
  for:
  - notes
- id: paused
  call: '0x6c26644431181435124ce1a7d418d32155969a93'
  fn: paused()(bool)
  is: false
  says: the relayer is not paused at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6c26644431181435124ce1a7d418d32155969a93'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
- id: nonce
  nonce: '0x6c26644431181435124ce1a7d418d32155969a93'
  is: 1
  says: 'the address has sent no transaction: its nonce is 1'
  for:
  - notes
- id: recover-helpers
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  lines:
  - 702
  - 732
  has: return ECDSAUpgradeable.recover(digest, signature);
  says: all three payload recovery helpers recover the signer with ECDSA
  for:
  - evidence-1
  - what
- id: mint-user
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  line: 753
  has: if (recoverMintPayloadSigner(payload, userSignature) != userInfo[payload.to].signer) {
  says: mint requires the user signature to recover to the wallet's stored signer
  for:
  - evidence-1
  - what
- id: mint-platform
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  line: 757
  has: if (recoverMintPayloadSigner(payload, platformSignature) != platformSigner) {
  says: mint requires the platform signature to recover to the stored platform signer
  for:
  - evidence-1
  - what
- id: burn-user
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  line: 779
  has: if (recoverBurnPayloadSigner(payload, userSignature) != userInfo[payload.from].signer) {
  says: burn requires the user signature to recover to the wallet's stored signer
  for:
  - evidence-1
  - what
- id: burn-platform
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  line: 783
  has: if (recoverBurnPayloadSigner(payload, platformSignature) != platformSigner) {
  says: burn requires the platform signature to recover to the stored platform signer
  for:
  - evidence-1
  - what
- id: transfer-platform
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  line: 798
  has: if (recoverTransferPayloadSigner(payload, platformSignature) != platformSigner) {
  says: transfer requires the platform signature to recover to the stored platform signer
  for:
  - evidence-1
  - what
- id: transfer-sender
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  lines:
  - 803
  - 804
  has: from = walletForSigner[fromSigner];
  says: the sender's recovered signer maps to its wallet
  for:
  - evidence-1
  - what
- id: transfer-receiver
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  lines:
  - 831
  - 832
  has: to = walletForSigner[toSigner];
  says: the receiver's recovered signer maps to its wallet
  for:
  - evidence-1
  - what
- id: transfer-explicit
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  line: 836
  has: if (payload.to != address(0) && userInfo[payload.to].signer != toSigner)
  says: an explicit receiver's stored signer must equal the recovered signer
  for:
  - evidence-1
  - what
- id: set-platform
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  lines:
  - 241
  - 248
  has: platformSigner = newSigner;
  says: setPlatformSigner replaces the stored platform signer
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: set-platform-head
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  line: 241
  has: function setPlatformSigner(address newSigner) external onlyPlatformManager {
  says: setPlatformSigner is callable only through the platform manager modifier
  for:
  - evidence-2
- id: platform-guard
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  lines:
  - 99
  - 104
  has: if (!hasRole(PLATFORM_MANAGER_ROLE, msg.sender)) {
  says: onlyPlatformManager requires the caller to hold the platform manager role
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: set-user
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  lines:
  - 296
  - 300
  has: ) external onlyUsersManager whenNotPaused {
  says: setUserWalletConfig requires the users manager role and an unpaused contract
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: users-guard
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  lines:
  - 87
  - 92
  has: if (!hasRole(USERS_MANAGER_ROLE, msg.sender)) {
  says: onlyUsersManager requires the caller to hold the users manager role
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: user-add
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  line: 310
  has: _addSignerForAccount(account, signer);
  says: setUserWalletConfig calls _addSignerForAccount for a new signer
  for:
  - evidence-2
- id: user-write
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  line: 497
  has: userInfo[account].signer = signer;
  says: _addSignerForAccount overwrites the wallet's stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: user-map
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  line: 498
  has: walletForSigner[signer] = account;
  says: _addSignerForAccount maps the new signer to the wallet
  for:
  - evidence-2
- id: init-fn
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  lines:
  - 142
  - 150
  has: ) external virtual initializer {
  says: init is external, guarded by the initializer modifier
  for:
  - notes
- id: init-admin
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  line: 176
  has: _grantRole(DEFAULT_ADMIN_ROLE, admin);
  says: init grants the default admin role to the admin argument
  for:
  - evidence-2
  - justification
- id: init-signer
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  line: 181
  has: platformSigner = platformSignerAddress;
  says: init sets the stored platform signer
  for:
  - notes
- id: manual-guard
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  lines:
  - 123
  - 128
  has: if (manualOperationsWallet != address(0)) {
  says: signed mint and burn revert while manual mode is set
  for:
  - notes
- id: entrypoint-guard
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/external/account-abstraction@0.8/contracts/core/BaseAccount.sol
  lines:
  - 94
  - 99
  has: msg.sender == address(entryPoint()),
  says: operation entry points require the caller to be the configured EntryPoint
  for:
  - evidence-3
  - justification
  - what
- id: validate-userop
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  lines:
  - 545
  - 550
  has: ) public virtual override whenNotPaused returns (uint256 validationData) {
  says: validateUserOp is callable by the EntryPoint and paused-gated
  for:
  - evidence-3
  - what
- id: ecrecover-call
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: '@openzeppelin-new/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - justification
  - what
- id: ecdsa-zero
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: '@openzeppelin-new/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 140
  - 142
  has: if (signer == address(0)) {
  says: an empty recovery is returned as InvalidSignature
  for:
  - justification
  - what
- id: ecdsa-throw
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: '@openzeppelin-new/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts when the signature is invalid
  for:
  - justification
  - what
- id: ecdsa-recover
  source: '0x6c26644431181435124ce1a7d418d32155969a93'
  file: '@openzeppelin-new/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 88
  - 91
  has: _throwError(error);
  says: recover throws the error tryRecover returns
  for:
  - what
- id: no-1271
  selector: '0x6c26644431181435124ce1a7d418d32155969a93'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x6c26644431181435124ce1a7d418d32155969a93'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing for a recovered account with real code; a 7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: setter-platform-reverts
  call: '0x6c26644431181435124ce1a7d418d32155969a93'
  fn: setPlatformSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000005'
  from: '0x0000000000000000000000000000000000000009'
  reverts_with: '0xc529d5e4'
  says: setPlatformSigner reverts with OnlyPlatformManager for a caller without the role
  for:
  - notes
- id: setter-user-reverts
  call: '0x6c26644431181435124ce1a7d418d32155969a93'
  fn: setUserWalletConfig(address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000005'
  - '0x0000000000000000000000000000000000000006'
  - '0x0000000000000000000000000000000000000007'
  from: '0x0000000000000000000000000000000000000009'
  reverts_with: '0xcd47b63e'
  says: setUserWalletConfig reverts with OnlyUsersManager for a caller without the role
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6c266444, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WhitelistRelayer: mint, burn and transfer need ECDSA signatures from a platform signer and the wallet''s
    signer; the path is not active at the block (entryPoint() reads 0x0), and the platform manager and users manager
    roles can set signers with setPlatformSigner and setUserWalletConfig. A signer with real code is refused; INFORMATIONAL
    PQ-17 migration notice. Correction: removed the setup-state wording and framed the path as not active; refuter
    agreed with the rest.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: mint/burn/transfer compare ECDSA recoveries with stored platformSigner and userInfo signer; setPlatformSigner/setUserWalletConfig replace them; entryPoint() 0x0 leaves it dormant."
  claims: "2a032a851c1c5239017f6b59c3125a669766752e713da0a33e55aebfa377a365"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: mint/burn/transfer compare ECDSA recoveries with stored platformSigner and userInfo signer; setPlatformSigner/setUserWalletConfig replace them; entryPoint() 0x0 leaves it dormant."
  claims: "2a032a851c1c5239017f6b59c3125a669766752e713da0a33e55aebfa377a365"
related: []
---

## What happens

Mint, burn and transfer need ECDSA signatures from a platform signer and the wallet's signer. The path is not active at the block; a platform manager or users manager can set signers with setPlatformSigner or setUserWalletConfig. A signer with real code is refused until replaced; 7702 still works.

## Evidence

- [The relayer's source](https://etherscan.io/address/0x6c26644431181435124ce1a7d418d32155969a93#code) recovers each signature with ECDSA and compares it with the stored platform signer or wallet signer.
- [setPlatformSigner and setUserWalletConfig](https://etherscan.io/address/0x6c26644431181435124ce1a7d418d32155969a93#code) replace the platform key and a wallet's signer; each needs a manager role.
- [The relayer](https://etherscan.io/address/0x6c26644431181435124ce1a7d418d32155969a93#readContract) reverts in its signed entry points at the block; its manager roles can set signers with setPlatformSigner and setUserWalletConfig.

## Reviewer notes

### Mechanism

WhitelistRelayer runs here (24,219 bytes verified). validateUserOp (545-640, whenNotPaused) calls _validateMint (736-760), _validateBurn (762-786) or _validateTransfer (788-844); these require the EntryPoint (BaseAccount.sol 94-99), recover ECDSA signatures via the recover*PayloadSigner helpers (702-732), and compare them with platformSigner and userInfo[account].signer or walletForSigner. setPlatformSigner (241-248, onlyPlatformManager) writes platformSigner; setUserWalletConfig (296-328, onlyUsersManager whenNotPaused) calls _addSignerForAccount (481-502) to write userInfo[account].signer and walletForSigner[signer]. init (WhitelistRelayer.sol 142-194) grants DEFAULT_ADMIN_ROLE and sets the platform signer, token and entry point. ECDSAUpgradeable.tryRecover calls ecrecover (139) and treats an empty result as InvalidSignature (140-142); recover reverts (27). Neither ERC-1271 selector is present. Under EIP-8151 ecrecover returns nothing for real code (a 7702 delegation still recovers), so such a signer's signatures revert until a role holder replaces the key. At the block the signed entry points revert: entryPoint() reads 0x0; the platform manager and users manager roles can set signers with setPlatformSigner and setUserWalletConfig.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is in the code; every recovery calls ECDSAUpgradeable.recover directly (lines 709, 720, 731).
- Ruled out: A fixed gas amount: ecrecover is called from Solidity with no gas operand (ECDSAUpgradeable.sol 139); no replay in the dossier.
- Ruled out: A signature rechecked later: signatures are checked and the operation runs in the same call or user operation; nothing is checked later.
- Ruled out: Closed for good: no. The signed path is not active at the block, but init (lines 142-194) grants DEFAULT_ADMIN_ROLE, so the manager roles and their setters can be set up.
- Ruled out: A live signed path: no. entryPoint() reads 0x0 at the block, so operations revert at _requireFromEntryPoint.
- Ruled out: A proxy or copy: the EIP-1967 slot is empty, not a clone; dossier copies and dependents empty and study runs table proxies_here 0. The active proxy 0x8180107a65b37cdc65f458762df9ea842d62fda5 points to a different implementation 0xb896883de2f33008004795ac31b71b3ab11e9039, not this address.
- Ruled out: A direct unsigned path: manualMint and manualBurn need MANUAL_MINTER_ROLE and manual mode (manualOperationsWallet nonzero, lines 123-128); manual mode is off at the block.
- Ruled out: Value at stake: value $0 and 0 ETH via Multicall3; nonce 1 and 0 transactions in 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
