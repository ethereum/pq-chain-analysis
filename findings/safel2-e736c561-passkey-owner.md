---
id: safel2-e736c561-passkey-owner
format: 2
title: "A Safe owned by a passkey a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "One P-256 passkey moves the funds; its owners can add a post-quantum signer, drop the passkey and the guardian."
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-13
block: 26620000
contract:
  address: "0xe736c561280e7d8ec723cb00a015b33ed5fbc482"
  name: "SafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe736c561280e7d8ec723cb00a015b33ed5fbc482#code
  proxy_of: "0x29fcb43b46531bca003ddc8fcb67ffe91900c762"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 5635
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Add a post-quantum signer contract as owner and remove the passkey owner, and replace the recovery guardian key."
evidence_level: source
primitive: p256
checks:
- id: owners
  call: "0xe736c561280e7d8ec723cb00a015b33ed5fbc482"
  fn: "getOwners()(address[])"
  is: ["0x41e77e61d61ddc3c3936e742bf5e2517ddd61e8d"]
  says: "the Safe has 1 owner(s): 0x41e77e61"
  for: [what, evidence-1, notes]
- id: threshold
  call: "0xe736c561280e7d8ec723cb00a015b33ed5fbc482"
  fn: "getThreshold()(uint256)"
  is: "1"
  says: "a transaction needs 1 owner approval(s), and the Safe moves what it holds only with them, so its funds are the owners'"
  for: [what, justification, whose]
- id: signer-1
  bytecode: "0x41e77e61d61ddc3c3936e742bf5e2517ddd61e8d"
  has: "000000000000000000000000a86e0054c51e4894d88762a017ecc5e5235f5dba"
  says: "owner 0x41e77e61 is a Safe WebAuthn signer proxy whose code fixes its verifiers word (0xa86e0054 only)"
  for: [what, evidence-2]
- id: verifier-first
  call: "0xa86e0054c51e4894d88762a017ecc5e5235f5dba"
  data: "0x29b4c99c132b69183d5ca437f1531783b3351d2da7360367ea77ce5b336242668f52155b9df37a9ab4b2f64923069396a1a4d7d982699538f2067d90b1f6e0cf7a086e4d464c4a7a7fb84b132d9b854244dce9b658dbb56c1b49595b431b88d4ab55d78c2d82699fa39bd96ad301d1ba1a0eacab9bcb3ae2d7661535aca2e57a93dfe6152fdd50a822ede74fad92e98418b59783540ea78df0099f46cf3f19b2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the FCLP256Verifier 0xa86e0054, which answers first, returns 1 for a valid P-256 signature at the block"
  for: [evidence-2, notes]
- id: signer-key
  call: "0x1d31f259ee307358a26dfb23eb365939e8641195"
  fn: "getSigner(uint256,uint256,uint176)(address)"
  args: ["0xc5e5b6c232c96ce8f9248c248abe0ebaac0988144175a891461487c81a8470b0", "0xcf7982c8dc61305fd4a8d7c862429db95a6102c435af195c9722f4f370b2974c", "0x000000000000000000000000a86e0054c51e4894d88762a017ecc5e5235f5dba"]
  is: "0x41e77e61d61ddc3c3936e742bf5e2517ddd61e8d"
  says: "the Safe signer factory derives this owner from that P-256 public key and the FCL verifier"
  for: [what, evidence-2]
- id: p256-precompile-first
  source: "0x4e27b51350e6c2083ee19011120f50dafec5ca50"
  file: "contracts/libraries/P256.sol"
  line: 156
  has: "success = verifySignatureAllowMalleability(IP256Verifier(precompileVerifier), message, r, s, x, y);"
  says: "the signer tries the precompile word first"
  for: [what, evidence-2]
- id: p256-fallback
  source: "0x4e27b51350e6c2083ee19011120f50dafec5ca50"
  file: "contracts/libraries/P256.sol"
  line: 165
  has: "success = verifySignatureAllowMalleability(IP256Verifier(fallbackVerifier), message, r, s, x, y);"
  says: "and the fallback verifier when that fails"
  for: [what, evidence-2]
- id: webauthn
  source: "0x4e27b51350e6c2083ee19011120f50dafec5ca50"
  file: "contracts/SafeWebAuthnSignerSingleton.sol"
  line: 21
  has: "success = WebAuthn.verifySignature(message, signature, WebAuthn.USER_VERIFICATION, x, y, verifiers);"
  says: "the signer accepts a WebAuthn assertion checked as a P-256 signature against its stored key"
  for: [what, evidence-2]
- id: erc1271
  source: "0x29fcb43b46531bca003ddc8fcb67ffe91900c762"
  file: "contracts/Safe.sol"
  line: 315
  has: "require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE, \"GS024\");"
  says: "the Safe asks a contract owner through isValidSignature, so a post-quantum signer contract can be an owner"
  for: [what, action, evidence-1]
- id: add-owner
  source: "0x29fcb43b46531bca003ddc8fcb67ffe91900c762"
  file: "contracts/base/OwnerManager.sol"
  line: 58
  has: "function addOwnerWithThreshold(address owner, uint256 _threshold) public authorized {"
  says: "the owners can add an owner and set the threshold"
  for: [justification, action]
- id: remove-owner
  source: "0x29fcb43b46531bca003ddc8fcb67ffe91900c762"
  file: "contracts/base/OwnerManager.sol"
  line: 78
  has: "function removeOwner(address prevOwner, address owner, uint256 _threshold) public authorized {"
  says: "and remove one"
  for: [justification, action]
- id: self-only
  source: "0x29fcb43b46531bca003ddc8fcb67ffe91900c762"
  file: "contracts/common/SelfAuthorized.sol"
  line: 10
  has: "require(msg.sender == address(this), \"GS031\");"
  says: "both run only as the Safe calling itself, which takes the owners' threshold"
  for: [justification]
- id: singleton
  storage: "0xe736c561280e7d8ec723cb00a015b33ed5fbc482"
  slot: "0x0"
  is: "0x00000000000000000000000029fcb43b46531bca003ddc8fcb67ffe91900c762"
  says: "the proxy runs singleton 0x29fcb43b (1.4.1 (L2))"
  for: [notes]
- id: modules
  call: "0xe736c561280e7d8ec723cb00a015b33ed5fbc482"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [["0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2", "0xa581c4a4db7175302464ff3c06380bc3270b4037"], "0x0000000000000000000000000000000000000001"]
  says: "enabled modules: 0x088f6cfd, 0xa581c4a4"
  for: [notes]
- id: guard
  storage: "0xe736c561280e7d8ec723cb00a015b33ed5fbc482"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "no transaction guard is set"
  for: [notes]
- id: module-4337
  source: "0xa581c4a4db7175302464ff3c06380bc3270b4037"
  file: "Safe4337Module.sol"
  line: 2046
  has: "try ISafe(payable(userOp.sender)).checkSignatures(keccak256(operationData), operationData, signatures) {"
  says: "the other enabled module, Safe4337Module, accepts a user operation only on the Safe's own owner signatures, so it adds no key"
  for: [notes]
- id: guardians
  call: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  fn: "getGuardians(address)(address[])"
  args: ["0xe736c561280e7d8ec723cb00a015b33ed5fbc482"]
  is: ["0x49cb500185f3921023a53e094c4c1f451fd57fae"]
  says: "the recovery module lists one guardian, 0x49cb5001"
  for: [what, action, notes, evidence-3]
- id: guardian-threshold
  call: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  fn: "threshold(address)(uint256)"
  args: ["0xe736c561280e7d8ec723cb00a015b33ed5fbc482"]
  is: "1"
  says: "one guardian approval is enough"
  for: [what, action, notes, evidence-3]
- id: guardian-eoa
  code: "0x49cb500185f3921023a53e094c4c1f451fd57fae"
  is: "empty"
  says: "the guardian has no code: an ECDSA key"
  for: [what, action, evidence-3]
- id: guardian-set
  source: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  file: "candide-contracts/contracts/modules/social_recovery/storage/GuardianStorage.sol"
  line: 69
  has: "function revokeGuardianWithThreshold(address _prevGuardian, address _guardian, uint256 _threshold) external onlyWhenModuleIsEnabled() {"
  says: "the Safe itself revokes a guardian and sets a new one, so its owners can drop that key"
  for: [action, justification]
- id: guardian-confirm
  source: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  file: "candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol"
  line: 129
  has: "require(isGuardian(_wallet, msg.sender), \"SM: sender not a guardian\");"
  says: "the guardian confirms a recovery from its own account"
  for: [notes, evidence-3]
- id: guardian-period
  source: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  file: "candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol"
  line: 228
  has: "require(uint64(block.timestamp) >= request.executeAfter, \"SM: recovery period still pending\");"
  says: "a recovery is finalised after its recovery period"
  for: [notes, evidence-3]
- id: guardian-swap
  source: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  file: "candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol"
  line: 237
  has: "bool success = safe.execTransactionFromModule({"
  says: "finalising removes the Safe's owners through the module"
  for: [what, notes, evidence-3]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27920-bd92-773c-b9e2-2c0699a66576, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: one owner, the signer factory's proxy for a P-256 key and the FCL verifier 0xa86e0054, at threshold 1; the SocialRecoveryModule lists one guardian without code at threshold 1, and finalizeRecovery removes the owners and installs new ones. The Safe itself revokes a guardian, so the owners can drop that key, and the fix is their own migration: MEDIUM. PQ-9 fits a passkey-only wallet and classical-exposure its category. No other card covers this address."
  claims: "1ac204de800ae838fd049b29e3bc7de09158604b8387ba3f496fa17c367ed3e9"
related: [fclp256verifier-a86e0054-p256-verifier]
---

## What happens

This Safe has one owner, a passkey checked as a P-256 signature, and runs any transaction it approves. Forging a passkey from its public key moves everything it holds. One ECDSA guardian key can also replace its owners.

## Evidence

- The [Safe](https://etherscan.io/address/0xe736c561280e7d8ec723cb00a015b33ed5fbc482) has one owner, a passkey signer, and needs only its approval.
- The owner is a [passkey signer](https://etherscan.io/address/0x4e27b51350e6c2083ee19011120f50dafec5ca50#code) checked as P-256; it uses the FCL verifier 0xa86e0054 only.
- Its [recovery module](https://etherscan.io/address/0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2#code) lets one guardian, an account without code, replace the owners after a waiting period.

## Reviewer notes

### Mechanism

execTransaction runs once 1 owner approval checks out. An EOA owner's approval is recovered with ecrecover; a contract owner is asked through isValidSignature (Safe.sol 315). Passkey owner(s) 0x41e77e61d61ddc3c3936e742bf5e2517ddd61e8d are Safe WebAuthn signer proxies: each fixes its key x, y and a verifiers word in its code and checks a WebAuthn assertion as a P-256 signature (SafeWebAuthnSignerSingleton 21; P256.sol 153-165). It calls the FCLP256Verifier 0xa86e0054 only. A quantum attacker who derives a key from its stored public key signs as that owner. addOwnerWithThreshold and removeOwner run only as the Safe calling itself, so the owners can add a post-quantum signer contract and drop the old owners: MEDIUM, the owners migrating. The SocialRecoveryModule lists one guardian, 0x49cb500185f3921023a53e094c4c1f451fd57fae, an account without code, at threshold 1: it can confirm a recovery from its own account and, after the module's recovery period, finalise it, which replaces the Safe's owners. That ECDSA key is a second authority over the wallet. The other module, Safe4337Module, checks user operations with the Safe's own owner signatures and adds no key.

### Checks

- The passkey signers and their verifiers words come from the signer factory's Created logs (an explorer lead) and are read here from each signer's code.
- The Safe Transaction Service lists the Safes these signers own, a lead; owners and threshold are read here on chain.
- eth_getCode at block 26,620,000: 171 bytes
- Safe proxy: slot 0 at block 26,620,000 holds the singleton 0x29fcb43b46531bca003ddc8fcb67ffe91900c762
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,620,000: no answer
- Sourcify/Blockscout/Routescan for 0xe736c561280e7d8ec723cb00a015b33ed5fbc482: verified, name GnosisSafeProxy
- Sourcify/Blockscout/Routescan for 0x29fcb43b46531bca003ddc8fcb67ffe91900c762: verified, name SafeL2
- value at block 26,620,000: 3.77 ETH + 0 priced tokens = $5,635

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26620000.
- 2026-12-15: judgment written for #2726; proposed MEDIUM.
