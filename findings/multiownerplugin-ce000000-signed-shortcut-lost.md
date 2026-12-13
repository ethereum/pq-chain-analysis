---
id: multiownerplugin-ce000000-signed-shortcut-lost
format: 2
title: Account owners who move to real code lose signed operations without ERC-1271
status: confirmed
severity: INFORMATIONAL
justification: An owner that moves to real code with no ERC-1271 answer loses signed operations; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce0000007b008f50d762d155002600004cd6c647'
  name: MultiOwnerPlugin
  project: alchemy
  label: 'Alchemy: Multi Owner Plugin'
  code: verified
  code_url: https://etherscan.io/address/0xce0000007b008f50d762d155002600004cd6c647#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 175
impact: liveness
action: Tell account owners to give their new code an ERC-1271 answer, or to call their account directly, once they
  move to real code.
evidence_level: executed
checks:
- id: team
  source: '0xce0000007b008f50d762d155002600004cd6c647'
  file: src/plugins/owner/MultiOwnerPlugin.sol
  line: 44
  has: /// @author Alchemy
  says: the verified source names Alchemy as the plugin's author
  for:
  - project
  - what
- id: owns-account
  source: '0xce0000007b008f50d762d155002600004cd6c647'
  file: src/plugins/owner/MultiOwnerPlugin.sol
  line: 45
  has: This plugin allows more than one EOA or smart contract to own a modular account.
  says: the keys it checks are the owners of users' modular accounts
  for:
  - whose
- id: ecdsa-userop
  source: '0xce0000007b008f50d762d155002600004cd6c647'
  file: src/plugins/owner/MultiOwnerPlugin.sol
  lines:
  - 192
  - 196
  has: userOpHash.toEthSignedMessageHash().tryRecover(userOp.signature);
  says: a user operation's signature is recovered with ECDSA and passes when the recovered address is an owner
  for:
  - evidence-1
  - justification
  - what
- id: erc1271-fallback
  source: '0xce0000007b008f50d762d155002600004cd6c647'
  file: src/plugins/owner/MultiOwnerPlugin.sol
  line: 198
  has: if (_isValidERC1271OwnerTypeSignature(msg.sender, userOpHash, userOp.signature)) {
  says: when ECDSA does not match an owner, the owners are asked through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: erc1271-loop
  source: '0xce0000007b008f50d762d155002600004cd6c647'
  file: src/plugins/owner/MultiOwnerPlugin.sol
  line: 419
  has: SignatureChecker.isValidERC1271SignatureNow(owners_[i], digest, signature)
  says: each owner is asked through ERC-1271 with the same hash and signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: runtime-owner
  source: '0xce0000007b008f50d762d155002600004cd6c647'
  file: src/plugins/owner/MultiOwnerPlugin.sol
  line: 216
  has: if (sender != msg.sender && !isOwnerOf(msg.sender, sender)) {
  says: a direct call to the account passes when its sender is an owner or the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: execute-config
  call: '0xbe6a7cbefe858ba876e81e7e53068eae262b35ec'
  is: '0x000000000000000000000000be6a7cbefe858ba876e81e7e53068eae262b35ecce0000007b008f50d762d155002600004cd6c647010000000000000000000000ce0000007b008f50d762d155002600004cd6c647000000000000000000000000'
  says: an account using the plugin checks execute with the plugin's owner functions, for signed operations and
    direct calls
  data: '0x8d112184b61d27f600000000000000000000000000000000000000000000000000000000'
  for:
  - action
  - what
- id: owners-of-account
  call: '0xce0000007b008f50d762d155002600004cd6c647'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000596960b689109fc14830d46c33b0f31f9c3bc651'
  says: ownersOf(account) returns one owner, 0x596960b6..., the address given code in the replay
  data: '0x0c976227000000000000000000000000be6a7cbefe858ba876e81e7e53068eae262b35ec'
  for:
  - evidence-2
  - whose
- id: replay-code
  replay: '0xff08da28e114140e72f70fdf8c6b260b1d879bde8f5eb1773a53fecf2232c7bb'
  run: eip8151_signer_code
  ok: false
  says: with real code at the owner the operation fails under EIP-8151
  for:
  - evidence-2
  - justification
  - what
- id: replay-delegated
  replay: '0xff08da28e114140e72f70fdf8c6b260b1d879bde8f5eb1773a53fecf2232c7bb'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the owner the operation still succeeds
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ce000000, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Alchemy MultiOwnerPlugin (verified): user operations are checked with OpenZeppelin 4.9 SignatureChecker
    (ECDSA first, ERC-1271 only on mismatch); an owner can still call the account directly (line 216). Replays:
    succeeds under EIP-8151, fails with real code at the only owner, succeeds with a delegation. Moved from rotate-signer-before-migrating
    (PQ-17) to signed-shortcut-lost (PQ-19), INFORMATIONAL, confirmed (executed). Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: userOpValidationFunction tries ECDSA then ERC-1271 on each owner (MultiOwnerPlugin.sol:192-200, 419); runtimeValidationFunction (216) keeps owners' direct calls; account 0xbe6a uses both"
  claims: "e93aefef2b866a6004c01287c74838d02069f108eb3e17b3fb6109426af76b0d"
related: []
---

## What happens

Alchemy's plugin lets a modular account's owners sign its operations with ECDSA, falling back to ERC-1271 for owners with code. An owner whose account takes real code keeps only direct calls unless that code answers ERC-1271; an EIP-7702 delegation still works.

## Evidence

- [The plugin](https://etherscan.io/address/0xce0000007b008f50d762d155002600004cd6c647#code) tries ECDSA, then ERC-1271 on each owner, and lets an owner call the account directly.
- [This operation](https://etherscan.io/tx/0xff08da28e114140e72f70fdf8c6b260b1d879bde8f5eb1773a53fecf2232c7bb) fails on replay when its account's only owner has real code, and passes with a delegation.

## Reviewer notes

### Mechanism

userOpValidationFunction (MultiOwnerPlugin.sol lines 191-203) recovers the user operation hash with ECDSA (OpenZeppelin 4.9 ECDSA.tryRecover) and passes when the recovered address is an owner of the calling account; otherwise _isValidERC1271OwnerTypeSignature (lines 411-424) asks every owner through ERC-1271 (SignatureChecker.isValidERC1271SignatureNow). isValidSignature (lines 142-156) follows the same order for the account's own ERC-1271 answers. Under EIP-8151 an owner with real code no longer recovers, so its operations pass only if its new code returns the ERC-1271 magic value for the operation hash and the signature. runtimeValidationFunction (lines 214-219) admits a direct call from an owner, and the manifest (lines 281-304) assigns it to execute, executeBatch, updateOwners, installPlugin, uninstallPlugin and upgradeToAndCall; account 0xbe6a7cbefe858ba876e81e7e53068eae262b35ec has that assignment for execute at the block. updateOwners (lines 91-103) lets an owner replace keys too. The plugin itself holds nothing; the value is in the accounts that install it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: breaks-by-itself: the eip8151 replay of 0xff08da28... succeeds (132,793 gas against a 492,649 limit), so nothing fails with nobody migrating and no gas finding is missing.
- Ruled out: erc1271 (not affected): the ERC-1271 fallback runs only after ECDSA fails and needs the new code to answer ERC-1271 for this hash and signature; the replay with code at the owner reverts.
- Ruled out: replay scope: the operation's paymaster checks its own signer, not the owner 0x596960b6..., which is the account's only owner (ownersOf) and the only address given code in the replay.
- Ruled out: path-closed: the plugin is in use (175 transactions in 90 days, recoveries up to block 26,429,629).
- Ruled out: rotate-signer (PQ-17): owners can also be replaced through updateOwners, but the direct call path keeps every act open, so the signed-shortcut pattern applies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
