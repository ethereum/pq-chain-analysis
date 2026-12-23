---
id: ecdsavalidator-9895a7b3-rotate-signer-before-migrating
format: 2
title: Account owners' keys stop counting here if they move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves to code that never vouches; it can vouch and submit itself, or install
  a new owner.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9895a7b30a9dfcfbb1cd8f41595d2ad15fdcc9c3'
  name: ECDSAValidator
  code: verified
  code_url: https://etherscan.io/address/0x9895a7b30a9dfcfbb1cd8f41595d2ad15fdcc9c3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before an owner's account takes real code, reinstall this module with a new owner, or use code that vouches.
evidence_level: source
checks:
- id: op
  source: '0x9895a7b30a9dfcfbb1cd8f41595d2ad15fdcc9c3'
  file: src/validators/ECDSAValidator.sol
  lines:
  - 63
  - 75
  has: return _verifySignature(userOpHash, userOp.signature, owner)
  says: validateUserOp accepts only when the stored owner of the calling account matches
  for:
  - evidence-1
  - justification
  - what
- id: sig
  source: '0x9895a7b30a9dfcfbb1cd8f41595d2ad15fdcc9c3'
  file: src/validators/ECDSAValidator.sol
  lines:
  - 85
  - 95
  has: 'return _verifySignature(hash, sig, owner) ? ERC1271_MAGICVALUE : ERC1271_INVALID;'
  says: isValidSignatureWithSender accepts only when the stored owner matches
  for:
  - evidence-1
  - what
- id: verify
  source: '0x9895a7b30a9dfcfbb1cd8f41595d2ad15fdcc9c3'
  file: src/validators/ECDSAValidator.sol
  lines:
  - 53
  - 61
  has: if (signer == ECDSA.tryRecoverCalldata(hash, sig)) {
  says: _verifySignature compares the owner with the ECDSA recovery of the hash or its eth-signed form, with no
    other branch
  for:
  - evidence-1
  - what
- id: install
  source: '0x9895a7b30a9dfcfbb1cd8f41595d2ad15fdcc9c3'
  file: src/validators/ECDSAValidator.sol
  lines:
  - 30
  - 37
  has: ecdsaValidatorStorage[msg.sender].owner = owner;
  says: onInstall stores a non-zero owner for the calling account when none is set
  for:
  - action
  - evidence-2
  - justification
- id: uninstall
  source: '0x9895a7b30a9dfcfbb1cd8f41595d2ad15fdcc9c3'
  file: src/validators/ECDSAValidator.sol
  lines:
  - 39
  - 42
  has: delete ecdsaValidatorStorage[msg.sender];
  says: onUninstall deletes the calling account's owner, so a new one can be installed
  for:
  - action
  - evidence-2
  - justification
- id: probe-ok
  call: '0x9895a7b30a9dfcfbb1cd8f41595d2ad15fdcc9c3'
  fn: validateSignatureWithData(bytes32,bytes,bytes)(bool)
  args:
  - '0x0ebcb1dbd46fd3f98e23335ddbb6514bc12e2938a9a0aa8c9e61b4a80d8ba2b6'
  - '0xe322be22f9de4f1db4be7dac90308d44fa98c041ad6218b693b064d0c3320c026aa6d34851c6727e0b7760486f847c4c6753eda6eff83a1c1cf56246904953a41b'
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 'true'
  says: a test key's ECDSA signature is accepted for that key's address
  for:
  - what
- id: probe-bad
  call: '0x9895a7b30a9dfcfbb1cd8f41595d2ad15fdcc9c3'
  fn: validateSignatureWithData(bytes32,bytes,bytes)(bool)
  args:
  - '0x0ebcb1dbd46fd3f98e23335ddbb6514bc12e2938a9a0aa8c9e61b4a80d8ba2b6'
  - '0xe322be22f9de4f1db4be7dac90308d44fa98c041ad6218b693b064d0c3320c026aa6d34851c6727e0b7760486f847c4c6753eda6eff83a1c1cf56246904953a41b'
  - '0x000000000000000000000000000000000000beef'
  is: 'false'
  says: the same signature is refused for any other owner
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless that account's own code vouched earlier in
    the transaction
  for:
  - what
- id: ep-open
  source: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  file: contracts/core/EntryPoint.sol
  lines:
  - 174
  - 177
  has: ) public nonReentrant {
  says: EntryPoint v0.7 handleOps takes calls from anyone, so an owner can submit its own operation
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9895a7b3, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-178, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ECDSAValidator module: each account stores one owner here, and user operations and ERC-1271 signatures
    pass only when ECDSA recovers it; an account rotates its owner by uninstalling and reinstalling the module.
    PQ-17 INFORMATIONAL, covered, so no unfixed. Corrections by the reader (the refuter agreed with the author''s
    no-vouch): the owner can vouch and submit its own operation because EntryPoint v0.7 handleOps takes calls from
    anyone (EntryPoint.sol 174-177, check ep-open; the module takes PackedUserOperation), and after the verify_card
    rejection the Mechanism sentence saying the vouch does not reach it is removed. Which accounts use the module
    stays an open question.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stored-owner ECDSA checks (op, sig, verify at the cited lines, probes), uninstall/reinstall rotation (install, uninstall) and EntryPoint v0.7 handleOps open to any caller (ep-open) back every claim"
  claims: "65bced11d27d4bfc4d86e74daf787d6d9f306825e55d9f810fb1c00e36c698fb"
related: []
---

## What happens

This module approves an account's operations and signatures only when ECDSA recovers the owner that account stored here. An owner with real code can still vouch and submit the operation itself, since anyone may call the EntryPoint; an EIP-7702 delegation keeps working.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x9895a7b30a9dfcfbb1cd8f41595d2ad15fdcc9c3#code) and isValidSignatureWithSender accept only when ECDSA recovers the owner stored for the calling account; neither asks the owner by ERC-1271.
- [onUninstall](https://etherscan.io/address/0x9895a7b30a9dfcfbb1cd8f41595d2ad15fdcc9c3#code) deletes an account's owner and onInstall then stores a new non-zero one, so the account can replace its owner.

## Reviewer notes

### Mechanism

onInstall (lines 30-37) stores, once per calling account, the 20-byte owner it is given and refuses zero; onUninstall (lines 39-42) deletes it, so the account rotates by uninstalling and reinstalling. validateUserOp (lines 63-75) and isValidSignatureWithSender (lines 85-95) read the stored owner, return failure when it is unset, and call _verifySignature (lines 53-61), which compares the owner with solady tryRecoverCalldata of the raw hash and then of its eth-signed form; tryRecoverCalldata forwards all gas to the precompile (ECDSA.sol line 223) and yields zero on failure, and a zero owner never matches. The stateless entry points validateSignatureWithData and validateSignatureWithDataWithSender (lines 97-117) do the same against an owner passed in by the calling contract. A call at the block with a test key's signature returns true for that key and false for another address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: tryRecoverCalldata passes gas() to the precompile (ECDSA.sol line 223).
- Ruled out: an empty recovery taken as a match: an unset owner fails (lines 54, 71, 93), so an owner with real code is refused, not bypassed.
- Ruled out: an ERC-1271 path for an owner with code: _verifySignature only compares ECDSA recoveries (lines 53-61).
- Ruled out: a proxy or an upgrade path: the scaffold read no proxy slot, no DELEGATECALL and no owner; the module holds no ETH or priced tokens.
- Ruled out: the stateless entry points (lines 97-117) check an owner chosen by the calling contract; rotating that owner is the caller's business, not this module's.

### Questions

- Which accounts use this module? Its OwnerRegistered logs before block 26,438,999 list the accounts that installed it and their owners, and whether any of them holds funds with no other validator (then impact would be funds-locked).
- The earlier note says module 0x933401632d92bc7005d7415242171a55e20004ba staticcalls this module's validateSignatureWithData in EntryPoint v0.7 transactions; which transaction shows it, and with which owner?

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
