---
id: zoramodulemanager-850a7c6f-signed-shortcut-lost
format: 2
title: Signed module approvals stop working for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a user whose account takes real code loses the signed approval; the direct call still sets it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x850a7c6fe2cf48eea1393554c8a3ba23f20cc401'
  name: ZoraModuleManager
  project: zora
  code: verified
  code_url: https://etherscan.io/address/0x850a7c6fe2cf48eea1393554c8a3ba23f20cc401#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users who plan to move their account to real code to set module approvals with setApprovalForModule
  from that account.
evidence_level: source
checks:
- id: ecdsa
  source: '0x850a7c6fe2cf48eea1393554c8a3ba23f20cc401'
  file: contracts/ZoraModuleManager.sol
  line: 188
  has: address recoveredAddress = ecrecover(digest, _v, _r, _s);
  says: setApprovalForModuleBySig recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: match-user
  source: '0x850a7c6fe2cf48eea1393554c8a3ba23f20cc401'
  file: contracts/ZoraModuleManager.sol
  line: 190
  has: require(recoveredAddress != address(0) && recoveredAddress == _user, "ZMM::setApprovalForModuleBySig invalid
    signature");
  says: the recovered address must be the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: store
  source: '0x850a7c6fe2cf48eea1393554c8a3ba23f20cc401'
  file: contracts/ZoraModuleManager.sol
  line: 279
  has: userApprovals[_user][_module] = _approved;
  says: both paths write the user's approval of a module
  for:
  - what
- id: registered-guard
  source: '0x850a7c6fe2cf48eea1393554c8a3ba23f20cc401'
  file: contracts/ZoraModuleManager.sol
  line: 277
  has: require(moduleRegistered[_module], "ZMM::must be registered module");
  says: an approval needs a registered module
  for:
  - what
- id: direct
  source: '0x850a7c6fe2cf48eea1393554c8a3ba23f20cc401'
  file: contracts/ZoraModuleManager.sol
  lines:
  - 95
  - 96
  has: _setApprovalForModule(_module, msg.sender, _approved);
  says: setApprovalForModule sets the same approval for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: batch
  source: '0x850a7c6fe2cf48eea1393554c8a3ba23f20cc401'
  file: contracts/ZoraModuleManager.sol
  line: 131
  has: _setApprovalForModule(_modules[i], msg.sender, _approved);
  says: setBatchApprovalForModules does the same for several modules
  for:
  - action
- id: team
  source: '0x850a7c6fe2cf48eea1393554c8a3ba23f20cc401'
  file: contracts/ZoraModuleManager.sol
  line: 19
  has: keccak256(bytes("ZORA")),
  says: the contract's EIP-712 domain name is ZORA
  for:
  - project
- id: reg-asks
  call: '0x850a7c6fe2cf48eea1393554c8a3ba23f20cc401'
  fn: moduleRegistered(address)(bool)
  args:
  - '0x6170b3c3a54c3d8c854934cbc314ed479b2b29a3'
  is: true
  says: this module is registered at the block, so approvals for it go through
  for:
  - what
- id: reg-other
  call: '0x850a7c6fe2cf48eea1393554c8a3ba23f20cc401'
  fn: moduleRegistered(address)(bool)
  args:
  - '0x5f7072e1fa7c01dfac7cf54289621afaad2184d0'
  is: true
  says: a second module is registered at the block
  for:
  - what
- id: no-1271
  bytecode: '0x850a7c6fe2cf48eea1393554c8a3ba23f20cc401'
  has: 1626ba7e
  absent: true
  says: the runtime code does not hold the ERC-1271 selector, so it never asks a signer with code
  for:
  - evidence-1
  - what
- id: sel-direct
  selector: '0x850a7c6fe2cf48eea1393554c8a3ba23f20cc401'
  fn: setApprovalForModule(address,bool)
  says: the direct approval function is in the deployed code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-850a7c6f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Signed module approvals stop working for
    accounts with real code; setApprovalForModule does the same by a direct call; live (two modules registered).
    The refuter agreed; the card check accepted. project zora rests on a source check of the EIP-712 domain line.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setApprovalForModuleBySig ecrecovers and requires signer == _user (ZoraModuleManager.sol:188,190), no 1271; setApprovalForModule (95-96) does the same act directly; modules registered at block"
  claims: "8431d9d1f4fe11131aded85b2d60b81947ab5a2fee07024fc71b38877c27ce68"
related: []
---

## What happens

This manager records which registered modules each user approves. A user approves by a direct call or by an ECDSA signature anyone submits. Both paths are open. An account that takes real code loses the signed path but keeps the direct call; an EIP-7702 delegation still works.

## Evidence

- [setApprovalForModuleBySig](https://etherscan.io/address/0x850a7c6fe2cf48eea1393554c8a3ba23f20cc401#code) accepts only an ECDSA signer equal to the user; it never asks the user's account.
- [setApprovalForModule](https://etherscan.io/address/0x850a7c6fe2cf48eea1393554c8a3ba23f20cc401#code) sets the same approval for the caller with no signature.

## Reviewer notes

### Mechanism

setApprovalForModuleBySig (ZoraModuleManager.sol 169-193) checks the deadline (178; 0 means none), hashes an EIP-712 SignedApproval with the user's nonce, which it increments (184), recovers the signer with ecrecover (188) and requires it to be non-zero and equal to _user (190), then calls _setApprovalForModule (192), which requires the module to be registered (277) and writes userApprovals[_user][_module] (279). setApprovalForModule (95-97) and setBatchApprovalForModules (129-133) call the same private function with msg.sender. Modules are registered by the registrar (registerModule 226, onlyRegistrar 43). At the block, two modules users approved are registered, so the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a user with real code: the source calls no isValidSignature, and the runtime code lacks the selector 1626ba7e.
- Ruled out: a closed or dormant path: the only state guard is moduleRegistered, true for the modules read at the block; the deadline is the signer's own argument and the nonce is a per-user counter with no cap.
- Ruled out: a stored or fixed signer (PQ-17): the recovered address is compared with the user named in the call, and the same user can act directly (PQ-19).
- Ruled out: a gas amount fixed in the code (PQ-14): ecrecover is called through the Solidity builtin, which forwards all gas.
- Ruled out: an implementation used only behind proxies: the dossier lists no proxy or contract that runs this code; the address was set up by its constructor (registrar, fee token) and has registered modules of its own (moduleRegistered reads).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
