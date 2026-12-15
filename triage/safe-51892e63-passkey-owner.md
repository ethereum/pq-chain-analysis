---
id: safe-51892e63-passkey-owner
format: 2
title: "A Safe owned by passkeys a quantum computer could forge"
status: candidate
severity: MEDIUM
justification: "One P-256 passkey moves the funds; its owners can add a post-quantum signer and remove the passkey."
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-13
block: 26620000
contract:
  address: "0x51892e63f59fe46f9857813311efafac67db61e1"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x51892e63f59fe46f9857813311efafac67db61e1#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 635
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Add a post-quantum signer contract as owner and remove the passkey owner, and remove the Delay module or its key."
evidence_level: source
primitive: sw_p256
checks:
- id: owners
  call: "0x51892e63f59fe46f9857813311efafac67db61e1"
  fn: "getOwners()(address[])"
  is: ["0x8868665c9873e2b024989f3cf4b2eee76a1e3748", "0xbab31e1c40a0a74c56733d59af96d69f611a71a1"]
  says: "the Safe has 2 owner(s): 0x8868665c, 0xbab31e1c"
  for: [what, evidence-1, notes]
- id: threshold
  call: "0x51892e63f59fe46f9857813311efafac67db61e1"
  fn: "getThreshold()(uint256)"
  is: "1"
  says: "a transaction needs 1 owner approval(s), and the Safe moves what it holds only with them, so its funds are the owners'"
  for: [what, justification, whose]
- id: signer-1
  bytecode: "0xbab31e1c40a0a74c56733d59af96d69f611a71a1"
  has: "000000000000000000000000c2b78104907f722dabac4c69f826a522b2754de4"
  says: "owner 0xbab31e1c is a Safe WebAuthn signer proxy whose code fixes its verifiers word (0xc2b78104 only)"
  for: [what, evidence-2]
- id: signer-2
  bytecode: "0x8868665c9873e2b024989f3cf4b2eee76a1e3748"
  has: "000000000000000000000000c2b78104907f722dabac4c69f826a522b2754de4"
  says: "owner 0x8868665c is a Safe WebAuthn signer proxy whose code fixes its verifiers word (0xc2b78104 only)"
  for: [what, evidence-2]
- id: verifier-first
  call: "0xc2b78104907f722dabac4c69f826a522b2754de4"
  data: "0x29b4c99c132b69183d5ca437f1531783b3351d2da7360367ea77ce5b336242668f52155b9df37a9ab4b2f64923069396a1a4d7d982699538f2067d90b1f6e0cf7a086e4d464c4a7a7fb84b132d9b854244dce9b658dbb56c1b49595b431b88d4ab55d78c2d82699fa39bd96ad301d1ba1a0eacab9bcb3ae2d7661535aca2e57a93dfe6152fdd50a822ede74fad92e98418b59783540ea78df0099f46cf3f19b2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "Daimo's P256Verifier, which answers first, returns 1 for a valid P-256 signature at the block"
  for: [evidence-2, notes]
- id: p256-precompile-first
  source: "0x1d31f259ee307358a26dfb23eb365939e8641195"
  file: "contracts/libraries/P256.sol"
  line: 156
  has: "success = verifySignatureAllowMalleability(IP256Verifier(precompileVerifier), message, r, s, x, y);"
  says: "the signer tries the precompile word first"
  for: [what, evidence-2]
- id: p256-fallback
  source: "0x1d31f259ee307358a26dfb23eb365939e8641195"
  file: "contracts/libraries/P256.sol"
  line: 165
  has: "success = verifySignatureAllowMalleability(IP256Verifier(fallbackVerifier), message, r, s, x, y);"
  says: "and the fallback verifier when that fails"
  for: [what, evidence-2]
- id: webauthn
  source: "0x1d31f259ee307358a26dfb23eb365939e8641195"
  file: "contracts/SafeWebAuthnSignerSingleton.sol"
  line: 21
  has: "success = WebAuthn.verifySignature(message, signature, WebAuthn.USER_VERIFICATION, x, y, verifiers);"
  says: "the signer accepts a WebAuthn assertion checked as a P-256 signature against its stored key"
  for: [what, evidence-2]
- id: erc1271
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 315
  has: "require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE, \"GS024\");"
  says: "the Safe asks a contract owner through isValidSignature, so a post-quantum signer contract can be an owner"
  for: [what, action, evidence-1]
- id: add-owner
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/base/OwnerManager.sol"
  line: 58
  has: "function addOwnerWithThreshold(address owner, uint256 _threshold) public authorized {"
  says: "the owners can add an owner and set the threshold"
  for: [justification, action]
- id: remove-owner
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/base/OwnerManager.sol"
  line: 78
  has: "function removeOwner(address prevOwner, address owner, uint256 _threshold) public authorized {"
  says: "and remove one"
  for: [justification, action]
- id: self-only
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/common/SelfAuthorized.sol"
  line: 10
  has: "require(msg.sender == address(this), \"GS031\");"
  says: "both run only as the Safe calling itself, which takes the owners' threshold"
  for: [justification]
- id: singleton
  storage: "0x51892e63f59fe46f9857813311efafac67db61e1"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "the proxy runs singleton 0x41675c09 (1.4.1)"
  for: [notes]
- id: modules
  call: "0x51892e63f59fe46f9857813311efafac67db61e1"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [["0x79ab2ade21a0f49a63f2520fcc0ee999ab2c549c"], "0x0000000000000000000000000000000000000001"]
  says: "enabled modules: 0x79ab2ade"
  for: [notes]
- id: guard
  storage: "0x51892e63f59fe46f9857813311efafac67db61e1"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "no transaction guard is set"
  for: [notes]
- id: delay-modules
  call: "0x79ab2ade21a0f49a63f2520fcc0ee999ab2c549c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [["0xfef7a367cf1bdf406fb14dc18006e40be0be962e"], "0x0000000000000000000000000000000000000001"]
  says: "the Delay module has its own module 0xfef7a367"
  for: [what, notes]
- id: delay-key
  code: "0xfef7a367cf1bdf406fb14dc18006e40be0be962e"
  is: "empty"
  says: "0xfef7a367 has no code: a plain account"
  for: [what, notes]
- id: delay-cooldown
  call: "0x79ab2ade21a0f49a63f2520fcc0ee999ab2c549c"
  fn: "txCooldown()(uint256)"
  is: "7776000"
  says: "a queued transaction waits 90 days"
  for: [what, notes]
- id: delay-queue
  source: "0x79ab2ade21a0f49a63f2520fcc0ee999ab2c549c"
  file: "contracts/Delay.sol"
  line: 135
  has: ") public override moduleOnly returns (bool success) {"
  says: "that module queues Safe transactions"
  for: [notes]
- id: delay-run
  source: "0x79ab2ade21a0f49a63f2520fcc0ee999ab2c549c"
  file: "contracts/Delay.sol"
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "anyone runs a queued one after the cooldown"
  for: [notes]
- id: delay-skip
  source: "0x79ab2ade21a0f49a63f2520fcc0ee999ab2c549c"
  file: "contracts/Delay.sol"
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the Safe, its owner, can skip queued transactions"
  for: [notes, action]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related: [p256verifier-c2b78104-p256-verifier]
---

## What happens

This Safe runs a transaction that either of its 2 owners approves, and every owner is a passkey checked as a P-256 signature. Forging a passkey from its public key moves everything it holds. A Delay module adds a key that can queue transactions.

## Evidence

- The [Safe](https://etherscan.io/address/0x51892e63f59fe46f9857813311efafac67db61e1) needs 1 of 2 owners, and both are passkey signers.
- Each owner is a [passkey signer](https://etherscan.io/address/0x1d31f259ee307358a26dfb23eb365939e8641195#code) checked as P-256; it uses Daimo's verifier only.
- Its [Delay module](https://etherscan.io/address/0x79ab2ade21a0f49a63f2520fcc0ee999ab2c549c#code) lets a module account without code queue Safe transactions that run after 90 days.

## Reviewer notes

### Mechanism

execTransaction runs once 1 owner approval checks out. An EOA owner's approval is recovered with ecrecover; a contract owner is asked through isValidSignature (Safe.sol 315). Passkey owner(s) 0xbab31e1c40a0a74c56733d59af96d69f611a71a1, 0x8868665c9873e2b024989f3cf4b2eee76a1e3748 are Safe WebAuthn signer proxies: each fixes its key x, y and a verifiers word in its code and checks a WebAuthn assertion as a P-256 signature (SafeWebAuthnSignerSingleton 21; P256.sol 153-165). It calls Daimo's P256Verifier only. A quantum attacker who derives a key from its stored public key signs as that owner. addOwnerWithThreshold and removeOwner run only as the Safe calling itself, so the owners can add a post-quantum signer contract and drop the old owners: MEDIUM, the owners migrating. The Zodiac Delay module (owner, avatar and target are this Safe) has its own module, an account without code, which can queue Safe transactions that anyone runs after the 90-day cooldown unless the Safe skips them with setTxNonce.

### Checks

- The passkey signers and their verifiers words come from the signer factory's Created logs (an explorer lead) and are read here from each signer's code.
- The Safe Transaction Service lists the Safes these signers own, a lead; owners and threshold are read here on chain.
- eth_getCode at block 26,620,000: 171 bytes
- Safe proxy: slot 0 at block 26,620,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,620,000: no answer
- Sourcify/Blockscout/Routescan for 0x51892e63f59fe46f9857813311efafac67db61e1: verified, name GnosisSafeProxy
- Sourcify/Blockscout/Routescan for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,620,000: 0.20 ETH + 2 priced tokens = $635

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26620000.
- 2026-12-15: judgment written for #2726; proposed MEDIUM.
