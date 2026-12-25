---
id: contract-03430afa-signer-upgrade-only
format: 2
title: Smart account stops working if its owner's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; a registered upgrade that replaces the owner
  avoids it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03430afa57c3529f455be5ca94933f732fb51376'
  code: bytecode
  code_url: https://etherscan.io/address/0x03430afa57c3529f455be5ca94933f732fb51376#code
  proxy_of: '0xe32ae3f132aa67d29dae09e82b72bbf2b7d55937'
  copies: 38
  family: fbf7d5b75c90451a4f897a065d951d6c
  upgradeable: 'yes'
  admin: '0x2ea67e1dba18b83f312512ef2799690159be99db'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-vouch
action: Register an implementation that can replace the owner key, and have the owner upgrade to it before its account
  takes real code.
evidence_level: bytecode
checks:
- id: validate-sel
  selector: '0xe32ae3f132aa67d29dae09e82b72bbf2b7d55937'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the implementation has the ERC-4337 validateUserOp function
  for:
  - evidence-1
- id: validate-owner
  bytecode: '0xe32ae3f132aa67d29dae09e82b72bbf2b7d55937'
  has: 60325462010000900473ffffffffffffffffffffffffffffffffffffffff908116911614613585576001
  says: the recovered address is compared with the owner in slot 0x32 and validation returns failure (1) when it
    differs
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xe32ae3f132aa67d29dae09e82b72bbf2b7d55937'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a static call to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: ep-only
  bytecode: '0xe32ae3f132aa67d29dae09e82b72bbf2b7d55937'
  has: 3373ffffffffffffffffffffffffffffffffffffffff7f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d27891614611c15576040517f08c379a000000000000000000000000000000000000000000000000000000000815260206004820152600e60248201527f6e6f7420456e747279506f696e74
  says: execute and executeBatch revert with 'not EntryPoint' unless the caller is the EntryPoint 0x5ff1...2789
  for:
  - evidence-2
  - what
- id: upgrade-guard
  bytecode: '0xe32ae3f132aa67d29dae09e82b72bbf2b7d55937'
  has: 3373ffffffffffffffffffffffffffffffffffffffff7f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d2789161480613ac8575060325462010000900473ffffffffffffffffffffffffffffffffffffffff1633145b80613ad257503330145b611c1557
  says: the upgrade authorisation accepts the EntryPoint, the stored owner or the account itself as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: registry-check
  call: '0x74c949ce260936f621102be7c168b9033ce9d13e'
  data: '0x248fdf88000000000000000000000000e32ae3f132aa67d29dae09e82b72bbf2b7d55937'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the registry the upgrade consults returns true for the current implementation, so the registry is live
  for:
  - evidence-2
- id: initializer
  bytecode: '0xe32ae3f132aa67d29dae09e82b72bbf2b7d55937'
  has: 496e697469616c697a61626c653a20636f6e747261637420697320616c726561
  says: 'initialize, the only place the owner is written, is behind the ''Initializable: contract is already initialized''
    guard'
  for:
  - what
- id: no-transfer-ownership
  selector: '0xe32ae3f132aa67d29dae09e82b72bbf2b7d55937'
  fn: transferOwnership(address)
  absent: true
  says: the implementation has no transferOwnership
  for:
  - action
  - what
- id: no-set-owner
  selector: '0xe32ae3f132aa67d29dae09e82b72bbf2b7d55937'
  fn: setOwner(address)
  absent: true
  says: the implementation has no setOwner
  for:
  - action
  - what
- id: owner-slot
  storage: '0x03430afa57c3529f455be5ca94933f732fb51376'
  slot: '0x32'
  is: '0x000000000000000000002ea67e1dba18b83f312512ef2799690159be99db0001'
  says: the account is initialized (low byte 1) and its owner is 0x2ea67e1dba18b83f312512ef2799690159be99db
  for:
  - evidence-3
  - what
  - whose
- id: owner-code
  code: '0x2ea67e1dba18b83f312512ef2799690159be99db'
  is: empty
  says: the owner has no code at the block, so its signatures still recover
  for:
  - evidence-3
  - whose
- id: not-in-registry
  bytecode: '0xe32ae3f132aa67d29dae09e82b72bbf2b7d55937'
  has: 696d706c656d656e746174696f6e206e6f7420696e207265676973747279
  says: the upgrade reverts 'implementation not in registry' for an unregistered target
  for:
  - action
  - justification
  - what
- id: registry-list
  call: '0x74c949ce260936f621102be7c168b9033ce9d13e'
  data: '0xa27ca9b3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e32ae3f132aa67d29dae09e82b72bbf2b7d55937'
  says: the registry's implementation list holds one entry, the current implementation
  for:
  - action
  - what
- id: registry-owner-eoa
  code: '0x977958aba332656978c5dddda6fb007e9bf1d2d3'
  is: empty
  says: the registry owner is an account without code
  for:
  - notes
- id: registry-owner
  call: '0x74c949ce260936f621102be7c168b9033ce9d13e'
  fn: owner()(address)
  is: '0x977958aba332656978c5dddda6fb007e9bf1d2d3'
  says: the registry's owner is 0x9779...d2d3
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-03430afa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the owner cannot upgrade to an implementation with a new owner key; upgradeTo needs a
    registry-listed implementation and the registry lists only the current one; the card should say Halliday''s
    registry owner must register an implementation that can replace the owner, then the owner upgrades before migrating.;
    what-2: ''until the owner upgrades the account'' is not open to the owner today for the same reason; until a
    new implementation is registered, operations stop for good.; justification (the card was edited after this answer)'
- who: reader-42, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC-4337 smart account (EIP-1967 proxy to unverified 0xe32a...5937, judged from bytecode, candidate):
    validateUserOp recovers the signature with ECDSA and compares it with the stored owner, no ERC-1271 path; execute
    accepts only the EntryPoint. No function replaces the owner, so moved from rotate-signer-before-migrating to
    signer-upgrade-only, INFORMATIONAL PQ-17 (was LOW), impact funds-locked. Reader''s corrections on the refuter''s
    objections (all upheld): the upgrade takes only implementations the registry 0x74c9...d13e lists, and at the
    block it lists only the current one, so the owner cannot avoid it alone; what-2, justification and action now
    say the registry owner (0x9779...d2d3, an EOA) must register an implementation that can replace the owner, and
    the owner upgrades before migrating. Added the refuter''s registry checks and a call for the registry owner;
    the author''s open registry question is answered by them.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Brief checks settle every claim: owner-only ECDSA in validateUserOp, EntryPoint-only execute, registry-gated upgrade; bytecode shows owner bits written only at 0x3618, via initialize"
  claims: "c1d7d84b680460d8c8e5fff03dcfe844b7d0f2b4c27bd7b6cdebe4225d5e4639"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "871c4fb31d3c423a7772ac4d8cf1ae0bdb9de7703fa00e861a2b3ea39ce3f923"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block. validateUserOp (EntryPoint-only) recovers the owner's ECDSA signature, and the session-key path recovers the owner's authorisation the same way; neither asks the owner through ERC-1271, and execute takes only the EntryPoint, so the key is never recovered where the owner's code could have run first and no vouch can be set: unfixed no-vouch holds. The upgrade's owner-caller branch is gated by the live registry, whose list holds only the current implementation, so after a migration the owner can escape only if the project registers a replacement first, as the action says."
  claims: "dc641af022ea665aa17c3e9670c9f914346b725ea4ccb3e06d9865271c21eff0"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "89327e57f7e1e5312fda19ae2c9cf06065b59f37ed68b07b90884f300113dff2"
related: []
---

## What happens

This ERC-4337 account runs calls only for the EntryPoint after ECDSA recovers its stored owner; no function replaces the owner. If the owner's account takes real code, operations stop and the owner's funds lock; validateUserOp runs before the owner's code can, so no vouch can be set.

## Evidence

- [validateUserOp](https://etherscan.io/address/0xe32ae3f132aa67d29dae09e82b72bbf2b7d55937#code) recovers the signature with ECDSA and fails the operation unless it matches the stored owner.
- [execute and executeBatch](https://etherscan.io/address/0xe32ae3f132aa67d29dae09e82b72bbf2b7d55937#code) accept only the EntryPoint; the owner may call the upgrade directly.
- [The owner](https://etherscan.io/address/0x2ea67e1dba18b83f312512ef2799690159be99db) is an account without code at the block.

## Reviewer notes

### Mechanism

EIP-1967 proxy to unverified 0xe32a...5937 (bytecode). validateUserOp (0x3a871cdd, 0x0fee) requires CALLER == EntryPoint 0x5ff1...2789, then validates the signature (0x2e05): a 65-byte signature is recovered over the eth-signed userOpHash and compared with the owner (slot 0x32, bytes 2-21, read at 0x2e9a); other formats carry a session key and its window whose owner authorisation ('Halliday Session Key:') is recovered and compared with the owner at 0x354a; mismatch returns 1. Recovery is OpenZeppelin ECDSA through the precompile with all gas (0x3d54). isValidSignature (0x06ab) recovers an EIP-712 'Halliday' hash and compares it with the owner. execute/executeBatch (via 0x1f6f, 0x0aa4) require CALLER == EntryPoint ('not EntryPoint', 0x27ad). The owner bytes of slot 0x32 are written only at 0x3618, reached only from initialize (0x2557) behind the Initializable guard; slot 0x32 shows initialized = 1. _authorizeUpgrade (0x2930-0x29e8) requires the registry 0x74c9...d13e to return true for the new implementation ('implementation not in registry'), then CALLER is EntryPoint, owner or the account itself ('only owner or entrypoint', 0x3a67). So the owner can be replaced only by upgrading the code. The registry lists only the current implementation at the block (a27ca9b3), so its owner (an account without code) must first register one that can replace the owner; the owner can then call the upgrade directly, also after its account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 38 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the implementation's only static calls go to the caller's version(), the registry, proxiableUUID, a token balanceOf and the ecrecover precompile; none asks the owner with 0x1626ba7e, which appears only in the dispatcher and the account's own isValidSignature answer.
- Ruled out: a direct path for the owner: execute and executeBatch revert with 'not EntryPoint' for any other caller, so the owner cannot act without a signature; only the upgrade accepts the owner as caller.
- Ruled out: the earlier removal note (owner checked through SignatureChecker, as in a Circle modular account template): that describes other code; this implementation compares the ECDSA result with the stored owner and has no SignatureChecker call.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x3d53-0x3d54); the dossier lists no replays, so nothing is shown to break under the change by itself.
- Ruled out: other copies: the family has 38 addresses; this card covers this account and its own owner only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

