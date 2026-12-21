---
id: eigenyieldsvaultfactory-7c3cac49-rotate-signer-before-migrating
format: 2
title: EigenYields vault factory's auth signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the auth signer moves its account to real code; the operations multisig can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c3cac4921829761ada048ce30dd6c505f14efa6'
  name: EigenYieldsVaultFactory
  code: verified
  code_url: https://etherscan.io/address/0x0d5788563aa8e21aba129de7f287375bf6d3cc88#code
  proxy_of: '0x0d5788563aa8e21aba129de7f287375bf6d3cc88'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd5a42d0d0d67631c5b4fec668fed2247550dde21'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the auth signer with setAuthSigner from the operations multisig before moving that key's account
  to real code.
evidence_level: source
checks:
- id: deploy
  source: '0x0d5788563aa8e21aba129de7f287375bf6d3cc88'
  file: src/factory/EigenYieldsVaultFactory.sol
  lines:
  - 188
  - 190
  has: AuthLibrary.checkVaultDeployAuth(
  says: deployVault checks the deploy signature against store.authSigner before deploying
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x0d5788563aa8e21aba129de7f287375bf6d3cc88'
  file: src/libraries/AuthLibrary.sol
  line: 141
  has: address recovered = digest.toEthSignedMessageHash().recover(sig.authSignature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x0d5788563aa8e21aba129de7f287375bf6d3cc88'
  file: src/libraries/AuthLibrary.sol
  lines:
  - 142
  - 143
  has: if (recovered != expected) {
  says: a recovered address other than the stored signer reverts
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x0d5788563aa8e21aba129de7f287375bf6d3cc88'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 189
  - 190
  has: if (signer == address(0)) {
  says: a recovery that returns nothing makes ECDSA.recover revert
  for:
  - what
- id: rotate
  source: '0x0d5788563aa8e21aba129de7f287375bf6d3cc88'
  file: src/factory/EigenYieldsVaultFactory.sol
  lines:
  - 142
  - 147
  has: function setAuthSigner(address authSigner) external onlyRole(RolesLibrary.OPERATIONS_MULTISIG) {
  says: the operations multisig role can store a new auth signer
  for:
  - action
  - evidence-2
  - justification
- id: migrate
  source: '0x0d5788563aa8e21aba129de7f287375bf6d3cc88'
  file: src/factory/EigenYieldsVaultFactory.sol
  line: 151
  has: IMigrationManager(vault).migrateAuthSigner(authSigner);
  says: setAuthSigner pushes the new signer to every deployed vault
  for:
  - evidence-2
- id: impl
  storage: '0x7c3cac4921829761ada048ce30dd6c505f14efa6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000d5788563aa8e21aba129de7f287375bf6d3cc88'
  says: the proxy runs the EigenYieldsVaultFactory implementation
  for:
  - notes
- id: initialized
  storage: '0x7c3cac4921829761ada048ce30dd6c505f14efa6'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy has been initialized
  for:
  - what
- id: signer
  storage: '0x7c3cac4921829761ada048ce30dd6c505f14efa6'
  slot: '0x685f8b4b9cedc85093b3791383094a99bd4aadc9d4f66f676010e42995951f13'
  is: '0x000000000000000000000000baec53bc125334ab0304a72d41edcedeec1086b6'
  says: the stored auth signer is 0xbaec53bc
  for:
  - what
- id: signer-eoa
  code: '0xbaec53bc125334ab0304a72d41edcedeec1086b6'
  is: empty
  says: the auth signer has no code
  for:
  - what
- id: signer-live
  nonce: '0xbaec53bc125334ab0304a72d41edcedeec1086b6'
  min: 24
  says: the auth signer has sent transactions
  for:
  - notes
- id: vaults
  storage: '0x7c3cac4921829761ada048ce30dd6c505f14efa6'
  slot: '0x685f8b4b9cedc85093b3791383094a99bd4aadc9d4f66f676010e42995951f15'
  is: '0x0000000000000000000000000000000000000000000000000000000000000009'
  says: the factory's vault set holds nine vaults
  for:
  - what
- id: isvault
  call: '0x7c3cac4921829761ada048ce30dd6c505f14efa6'
  fn: isValidVault(address)(bool)
  args:
  - '0x6299e521c4447e12f1b3b32e2830374ac339040f'
  is: 'true'
  says: 0x6299e521 is a vault this factory deployed
  for:
  - what
- id: acctrole
  call: '0x80f0c782110b0aec3ffa96f86b8721f1bb131eee'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x8d43416800000000000000000000000000000000000000000000000000000000'
  - '0x7c3cac4921829761ada048ce30dd6c505f14efa6'
  is: 'true'
  says: the accountant grants this factory the VAULT_FACTORY role that initializeVaultTreasury requires
  for:
  - what
- id: opsrole
  call: '0x7c3cac4921829761ada048ce30dd6c505f14efa6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8a8b5c700000000000000000000000000000000000000000000000000000000'
  - '0xe46cfb087d2b2b272498f82ae4ef0b60b6dcef51'
  is: 'true'
  says: Safe 0xe46cfb08 holds the operations multisig role
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: safeowner
  call: '0xe46cfb087d2b2b272498f82ae4ef0b60b6dcef51'
  fn: isOwner(address)(bool)
  args:
  - '0xbaec53bc125334ab0304a72d41edcedeec1086b6'
  is: 'true'
  says: the auth signer is one of the operations Safe's owners, so the team holds the key
  for:
  - action
  - whose
- id: threshold
  call: '0xe46cfb087d2b2b272498f82ae4ef0b60b6dcef51'
  fn: getThreshold()(uint256)
  is: '3'
  says: the operations Safe needs three signatures
  for:
  - justification
- id: adminowner
  call: '0xd5a42d0d0d67631c5b4fec668fed2247550dde21'
  fn: owner()(address)
  is: '0xe46cfb087d2b2b272498f82ae4ef0b60b6dcef51'
  says: the operations Safe owns the ProxyAdmin and can upgrade the factory
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7c3cac4921829761ada048ce30dd6c505f14efa6'
  is: '0'
  says: the factory holds no ETH
  for:
  - notes
- id: nopause
  selector: '0x0d5788563aa8e21aba129de7f287375bf6d3cc88'
  fn: pause()
  absent: true
  says: the factory code has no pause function
  for:
  - what
- id: nopaused
  selector: '0x0d5788563aa8e21aba129de7f287375bf6d3cc88'
  fn: paused()
  absent: true
  says: the factory code has no paused flag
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
- who: r-7c3cac49, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EigenYieldsVaultFactory proxy (initialized, 9 vaults deployed, no pause): deployVault accepts only
    an ECDSA signature from the stored auth signer 0xbaec53bc (an EOA), with no ERC-1271 path. INFORMATIONAL PQ-17
    migration notice: the path is live and breaks only if that signer moves its account to code. Fix: the 3-of-3
    operations Safe 0xe46cfb08 holds the role behind setAuthSigner (which also pushes the new signer to the 9 vaults)
    and owns the ProxyAdmin; the auth signer is one of its owners but could still approve via approveHash or ERC-1271
    after migrating. No project set (none backed). Refuter agreed; no corrections.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deployVault (EigenYieldsVaultFactory.sol 188-190) needs store.authSigner's ECDSA signature (AuthLibrary 141-143), no ERC-1271; setAuthSigner (142-154) lets the ops Safe rotate; path live"
  claims: "a22e59eef6206ae772be83d846e77836c20eddc25ded05587025f7c94768946c"
related: []
---

## What happens

This factory deploys a new vault only with an ECDSA signature from its stored auth signer, an ordinary account. It is in use: it has deployed nine vaults, and nothing pauses it. If that signer moves its account to real code, deployments revert; an EIP-7702 delegation keeps working.

## Evidence

- [deployVault](https://etherscan.io/address/0x0d5788563aa8e21aba129de7f287375bf6d3cc88#code) checks the stored auth signer's ECDSA signature before it deploys a vault.
- [setAuthSigner](https://etherscan.io/address/0x0d5788563aa8e21aba129de7f287375bf6d3cc88#code) lets the operations multisig replace the signer here and in every vault the factory deployed.

## Reviewer notes

### Mechanism

The proxy 0x7c3cac49 (EIP-1967 implementation slot: 0x0d578856, EigenYieldsVaultFactory) is initialized (Initializable slot 1) and keeps its state in the struct at keccak256('storage.eigenyields.vault.factory') - 1. deployVault (EigenYieldsVaultFactory.sol 182-220) calls AuthLibrary.checkVaultDeployAuth with store.authSigner (188-190), which hashes the caller, factory, name, configId, chain id and expiry block and calls recoverAndVerify (AuthLibrary.sol 137-145): expiry check, OpenZeppelin ECDSA.recover over the eth_sign hash (141), which reverts on a zero result (ECDSA.sol 189-190), then recovered != expected reverts (142-143). store.authSigner at the block is 0xbaec53bc, an account with no code and nonce 24. Other guards on the path: the expiry and the Create2 salt are the caller's inputs; the vault initializer checks only the caller's parameters; the accountant's initializeVaultTreasury requires VAULT_FACTORY, which the accountant grants this proxy. There is no pause on the factory. setAuthSigner (142-154) is onlyRole(OPERATIONS_MULTISIG), held by Safe 0xe46cfb08 (1.4.1, threshold 3 of 3 owners, one of them the auth signer); it stores the new signer and calls migrateAuthSigner on each of the nine vaults (151). The same Safe owns the ProxyAdmin 0xd5a42d0d, so it can also upgrade the factory.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: recoverAndVerify has none, it only compares the ECDSA-recovered address (AuthLibrary.sol 141-143).
- Ruled out: a direct path: deployVault is the factory's only function that deploys a vault, and it always checks the signature (lines 182-190); the operations Safe can upgrade the proxy through the ProxyAdmin it owns.
- Ruled out: a dormant or closed path: the proxy is initialized, its auth signer is set to a live key, nine vaults are registered, the factory has no pause, and the accountant grants it the VAULT_FACTORY role it requires.
- Ruled out: a gas effect under EIP-8151 alone: the recovery uses Solidity ecrecover, which forwards all remaining gas; no replay exists for this address.
- Ruled out: the deployed vaults (e.g. 0x6299e521) check the same auth signer for deposit requests and settlements; they are separate addresses, and setAuthSigner here updates them too.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
