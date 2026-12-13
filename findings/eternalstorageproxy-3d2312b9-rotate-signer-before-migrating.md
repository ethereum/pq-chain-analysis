---
id: eternalstorageproxy-3d2312b9-rotate-signer-before-migrating
format: 2
title: Bridge validator key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the one validator's account takes real code; the validator contract's owner can add another.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3d2312b94046792ebe00eb77cacf8bd058f3b312"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3d2312b94046792ebe00eb77cacf8bd058f3b312#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xb4265633387dae42a822c5daf2f90c8d799c9455"
value:
  usd: 7
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Add a new validator with addValidator, then remove the old one, before the validator's account moves to real code.
evidence_level: source
checks:
- id: impl
  call: "0x3d2312b94046792ebe00eb77cacf8bd058f3b312"
  fn: implementation()(address)
  is: "0xf1e85f146b1eafeee0ed6f7e29dd1599286542ed"
  says: the proxy runs XDaiForeignBridge 0xf1e85f14
  for: [notes]
- id: exec
  source: "0xf1e85f146b1eafeee0ed6f7e29dd1599286542ed"
  file: contracts/upgradeable_contracts/BasicForeignBridge.sol
  lines: [22, 23]
  has: "Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);"
  says: executeSignatures checks the validator signatures before it releases a transfer
  for: [what, evidence-1]
- id: ecdsa
  source: "0xf1e85f146b1eafeee0ed6f7e29dd1599286542ed"
  file: contracts/libraries/Message.sol
  lines: [137, 138]
  has: "require(_validatorContract.isValidator(recoveredAddress));"
  says: each signature is recovered with ecrecover and the signer must be a listed validator
  for: [what, evidence-1, justification]
- id: pay
  source: "0xf1e85f146b1eafeee0ed6f7e29dd1599286542ed"
  file: contracts/upgradeable_contracts/erc20_to_native/ForeignBridgeErcToNative.sol
  line: 59
  has: "return erc20token().transfer(_recipient, _unshiftValue(_amount));"
  says: a release transfers the bridge's token to the recipient
  for: [what]
- id: vc
  call: "0x3d2312b94046792ebe00eb77cacf8bd058f3b312"
  fn: validatorContract()(address)
  is: "0x48a31b5af89730786415e33123fe52f9f59e0258"
  says: the bridge's validator contract is 0x48a31b5a
  for: [notes]
- id: req
  call: "0x48a31b5af89730786415e33123fe52f9f59e0258"
  fn: requiredSignatures()(uint256)
  is: "1"
  says: one validator signature releases a transfer
  for: [what, justification]
- id: list
  call: "0x48a31b5af89730786415e33123fe52f9f59e0258"
  fn: validatorList()(address[])
  is: ["0xc18516ce413cb899bc3f8bba4c204bf97be990e6"]
  says: the validator contract lists one validator
  for: [what, evidence-2]
- id: val-eoa
  code: "0xc18516ce413cb899bc3f8bba4c204bf97be990e6"
  is: empty
  says: the validator has no code at the block
  for: [notes]
- id: vimpl
  call: "0x48a31b5af89730786415e33123fe52f9f59e0258"
  fn: implementation()(address)
  is: "0xdd753b50922a74a5365a124aa016f61a1ba871b0"
  says: the validator contract runs BridgeValidators 0xdd753b50
  for: [notes]
- id: add-src
  source: "0xdd753b50922a74a5365a124aa016f61a1ba871b0"
  file: contracts/upgradeable_contracts/BridgeValidators.sol
  lines: [44, 52]
  has: "function addValidator(address _validator) external onlyOwner {"
  says: the owner can add and remove validators
  for: [action, justification, evidence-2]
- id: v-owner
  call: "0x48a31b5af89730786415e33123fe52f9f59e0258"
  fn: owner()(address)
  is: "0xb4265633387dae42a822c5daf2f90c8d799c9455"
  says: the validator contract's owner
  for: [action, justification]
- id: add-owner
  call: "0x48a31b5af89730786415e33123fe52f9f59e0258"
  fn: addValidator(address)()
  args: ["0x000000000000000000000000000000000000dead"]
  from: "0xb4265633387dae42a822c5daf2f90c8d799c9455"
  is: ""
  says: the owner's addValidator goes through at the block
  for: [action, justification]
- id: add-stranger
  call: "0x48a31b5af89730786415e33123fe52f9f59e0258"
  fn: addValidator(address)()
  args: ["0x000000000000000000000000000000000000dead"]
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: anyone else is refused
  for: [justification]
- id: dai
  call: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  fn: balanceOf(address)(uint256)
  args: ["0x3d2312b94046792ebe00eb77cacf8bd058f3b312"]
  is: "7019999998000000000"
  says: the bridge holds about 7.02 USDS
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Reread: a release needs the one listed validator ECDSA signature; the validator contract owner can add another validator; matches the migration notice."
  claims: "165479a7ef7da4ef89da88926b94dfade9039396d6a0656d127a0d8ce75a8eb4"
related: []
---

## What happens

This token bridge releases a transfer only on ECDSA signatures of the validators its validator contract lists; one
validator is listed and one signature is enough. If that validator's account takes real code, its signature stops
counting and releases stop until the owner adds another validator.

## Evidence

- [executeSignatures](https://etherscan.io/address/0xf1e85f146b1eafeee0ed6f7e29dd1599286542ed#code) recovers each signature with ecrecover and requires a listed validator.
- [The validator contract](https://etherscan.io/address/0x48a31b5af89730786415e33123fe52f9f59e0258#readContract) lists one validator; its owner adds and removes validators.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy of XDaiForeignBridge. executeSignatures (BasicForeignBridge lines 22-40) calls
Message.hasEnoughValidSignatures (lines 109-142), which recovers requiredSignatures signatures with ecrecover and
requires each signer to be a validator of the validator contract, then pays out the bridge's token (line 59). The
validator contract (BridgeValidators 0xdd753b50) lists one validator and requires one signature; its owner adds and
removes validators (lines 44-52). Under EIP-8151 a validator with real code is not recovered; the owner adds a new one
first.

### Checks

- Header facts at block 26,590,000; row 436 of the post-snapshot proxy rows (#524), family `0x7188bb1d`, alone in its
  family. The scaffold read no proxy slot (this proxy keeps its implementation in its own storage); implementation()
  names it.
- The validator has no code and nonce 1; the owner has no code and nonce 0. The owner's addValidator returns at the
  block; a stranger's reverts.
- Same shape as the registry's card for the bridge at 0x7301cfa0 (one validator, owner-managed).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified bridge and validator contracts (task #561).
