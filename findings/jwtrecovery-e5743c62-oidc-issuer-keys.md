---
id: jwtrecovery-e5743c62-oidc-issuer-keys
format: 2
title: Account recovery trusts login tokens whose RSA keys could be factored
status: confirmed
severity: LOW
justification: Forged issuer signatures pass its checks; one operator sets which issuer keys are trusted.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-15
block: 26639000
contract:
  address: "0xe5743c62af3c95d66079bf1d71f76c438e00000e"
  name: "JWTRecovery"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe5743c62af3c95d66079bf1d71f76c438e00000e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0041d5c452acf9064466ea6b199d312ad5acce55"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Register only provider keys you can withdraw quickly, and move recovery to post-quantum keys once providers offer them.
evidence_level: source
checks:
- id: key-check
  source: "0xe5743c62af3c95d66079bf1d71f76c438e00000e"
  file: "src/recovery/JWTRecovery.sol"
  line: 294
  has: "if (!registry.isRegisteredKey(proof.provider, proof.jwk)) {"
  says: "the token's key must be registered"
  for: [what, evidence-1]
- id: proof
  source: "0xe5743c62af3c95d66079bf1d71f76c438e00000e"
  file: "src/recovery/JWTRecovery.sol"
  line: 325
  has: "try verifier.verify(proof.seal, imageId, journalDigest) {"
  says: "a RISC Zero proof shows the token is validly signed"
  for: [what, evidence-1]
- id: registry
  call: "0xe5743c62af3c95d66079bf1d71f76c438e00000e"
  fn: "registry()(address)"
  is: "0x2ec521092e00ef24869da34ea9eaafd3548e9026"
  says: "the key registry this module trusts"
  for: [what, evidence-1]
- id: operator-roles
  call: "0x2ec521092e00ef24869da34ea9eaafd3548e9026"
  fn: "rolesOf(address)(uint256)"
  args: ["0x0041d5c452acf9064466ea6b199d312ad5acce55"]
  is: "3"
  says: "the access manager holds the operator and guardian roles that schedule key changes"
  for: [justification, action, notes]
- id: am-admin
  call: "0x0041d5c452acf9064466ea6b199d312ad5acce55"
  fn: "hasRole(uint64,address)(bool,uint32)"
  args: ["0", "0x0652516cc3d74d56fd096b9d28db9c306b9113fc"]
  is: [true, 0]
  says: "one account holds the access manager's admin role at the block"
  for: [justification, action, notes]
- id: am-admin-eoa
  code: "0x0652516cc3d74d56fd096b9d28db9c306b9113fc"
  is: "empty"
  says: "that admin is a plain account, not a contract"
  for: [justification, action, notes]
- id: verifier
  call: "0xe5743c62af3c95d66079bf1d71f76c438e00000e"
  fn: "verifier()(address)"
  is: "0x8eab2d97dfce405a1692a21b3ff3a172d593d319"
  says: "the proof verifier this module calls"
  for: [what, notes]
- id: verifier-code
  code: "0x8eab2d97dfce405a1692a21b3ff3a172d593d319"
  is: "contract"
  bytes: 2356
  says: "that verifier is a deployed contract"
  for: [notes]
- id: verifier-immutable
  source: "0xe5743c62af3c95d66079bf1d71f76c438e00000e"
  file: "src/recovery/JWTRecovery.sol"
  line: 34
  has: "IRiscZeroVerifier public immutable verifier;"
  says: "the verifier address is immutable and set only in the constructor"
  for: [notes]
- id: no-installs
  logs: "0xe5743c62af3c95d66079bf1d71f76c438e00000e"
  topic: "0xb4a437488482177b2d124ce7c50e57d8f8d42a9896b525c9c497ee0d533a95de"
  from: 23285559
  count: 0
  says: "no ModuleInstalled event from the module's creation to the block: no account ever installed it"
  for: [what, notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the verifier has code but no ModuleInstalled event ever fired and its key registry is empty, so recovery cannot run until a key is registered and the module installed"
  claims: "fdd526b1cbce894cedbf518e4d0ee5a6b7728daf06e11774ba8f259dc32b9fc0"
related: []
---

## What happens

This module would let an account reset its passkey with a token signed by a login provider, proven inside a RISC Zero proof. The signing key must be listed in its key registry. No account has installed it and no key is registered, so no recovery can pass at the block.

## Evidence

- [validateUserOp](https://etherscan.io/address/0xe5743c62af3c95d66079bf1d71f76c438e00000e#code) requires a registered provider key and a valid RISC Zero proof of the signed token.

## Reviewer notes

### Mechanism

An account installs the module with its provider claims and a threshold. Recovery user operations carry proofs that a provider-signed JWT names the account's claim; the module checks registry.isRegisteredKey(provider, jwk) and verifier.verify(seal, imageId, journalDigest), then allows a call to the recovery action that resets the WebAuthn validator. The proof system sits in the verifier contract this module names; if it is a pairing-based wrapper, that side is a separate issue. The registry's operator is an access manager with one admin account. Rated LOW: one operator changes the trusted keys. The path is dormant at the block: no ModuleInstalled event from the module's creation (block 23,285,559) to the card block, and no UpdatedKey event ever on its registry 0x2ec52109 (see that card). Once a key is registered and an account installs the module, whoever factors a listed provider key can sign a token and take over the account. Impact liveness: recovery never succeeds today and nothing is held here.

### Checks

- eth_getCode at block 26,639,000: 8,017 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,639,000: 0x0041d5c452acf9064466ea6b199d312ad5acce55
- Sourcify/Blockscout/Routescan for 0xe5743c62af3c95d66079bf1d71f76c438e00000e: verified, name JWTRecovery
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0
- eth_getLogs ModuleInstalled from creation block 23,285,559 to 26,639,000: 0 events

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.
- 2026-12-16: confirmer (parithosh:01a25f3a-cd7a, Zhipu (GLM)) read ModuleInstalled logs from creation to the card block: none. Impact set to liveness; no account is installed and its registry holds no keys.
