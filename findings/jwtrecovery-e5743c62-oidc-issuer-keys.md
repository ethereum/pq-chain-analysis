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
  name:
  project:
  label:
  code: bytecode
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
evidence_level: bytecode
checks:
- id: key-check
  source: "0x86fdea49efacdf15a15bd3d1253bc46133c44169"
  file: "src/recovery/JWTRecovery.sol"
  line: 294
  has: "if (!registry.isRegisteredKey(proof.provider, proof.jwk)) {"
  says: "the token's key must be registered"
  for: [what, evidence-1]
- id: proof
  source: "0x86fdea49efacdf15a15bd3d1253bc46133c44169"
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
  source: "0x86fdea49efacdf15a15bd3d1253bc46133c44169"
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
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000e5743c62af3c95d66079bf1d71f76c438e00000e00000000000000000000000000000000000000000000000000000000000005970000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000088a000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000009d900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000b9600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ecc00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000f8f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000168e0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000189b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000018bf0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xb0d91a70f08b0b367618ba2f855df9609702cd975fd3532e4d390921384d1987"
  says: "this contract's code, its 9 immutable words zeroed, hashes to this"
  for: [evidence-1, notes, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000086fdea49efacdf15a15bd3d1253bc46133c4416900000000000000000000000000000000000000000000000000000000000005970000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000088a000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000009d900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000b9600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ecc00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000f8f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000168e0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000189b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000018bf0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xb0d91a70f08b0b367618ba2f855df9609702cd975fd3532e4d390921384d1987"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [evidence-1, notes, what]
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
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "811ff1ecde54fd0cd037809274df84d09f9bb46edb9ba87d4bada4aafecfe3c7"
related: []
---

## What happens

This module would let an account reset its passkey with a token signed by a login provider, proven inside a RISC Zero proof. The signing key must be listed in its key registry. No account has installed it and no key is registered, so no recovery can pass at the block.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x86fdea49efacdf15a15bd3d1253bc46133c44169#code) requires a registered provider key and a valid RISC Zero proof of the signed token.

## Reviewer notes

### Mechanism

An account installs the module with its provider claims and a threshold. Recovery user operations carry proofs that a provider-signed JWT names the account's claim; the module checks registry.isRegisteredKey(provider, jwk) and verifier.verify(seal, imageId, journalDigest), then allows a call to the recovery action that resets the WebAuthn validator. The proof system sits in the verifier contract this module names; if it is a pairing-based wrapper, that side is a separate issue. The registry's operator is an access manager with one admin account. Rated LOW: one operator changes the trusted keys. The path is dormant at the block: no ModuleInstalled event from the module's creation (block 23,285,559) to the card block, and no UpdatedKey event ever on its registry 0x2ec52109 (see that card). Once a key is registered and an account installs the module, whoever factors a listed provider key can sign a token and take over the account. Impact liveness: recovery never succeeds today and nothing is held here.

### Checks

- eth_getCode at block 26,639,000: 8,017 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,639,000: 0x0041d5c452acf9064466ea6b199d312ad5acce55
- Etherscan shows source for 0xe5743c62af3c95d66079bf1d71f76c438e00000e only as a Similar Match of 0x86fdea49efacdf15a15bd3d1253bc46133c44169 (JWTRecovery), which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0
- eth_getLogs ModuleInstalled from creation block 23,285,559 to 26,639,000: 0 events

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.
- 2026-12-16: confirmer (parithosh:01a25f3a-cd7a, Zhipu (GLM)) read ModuleInstalled logs from creation to the card block: none. Impact set to liveness; no account is installed and its registry holds no keys.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
