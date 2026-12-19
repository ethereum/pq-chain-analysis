---
id: upgradeableopenfortaccount-a53bbf09-signed-shortcut-lost
format: 2
title: Openfort account's owner signatures stop if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the owner's signed operations are lost if its account takes real code; it can still call execute
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa53bbf092ab7ea0a6ffb8aa5a9f59c9396b0455c'
  name: UpgradeableOpenfortAccount
  code: verified
  code_url: https://eth.blockscout.com/address/0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab?tab=contract
  proxy_of: '0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab'
  copies: 42
  family: c25e286c547eff130dedd882739f959b
  upgradeable: 'yes'
  admin: '0xc4b05580f98ba8d4e0e6f1498331ec59969149a5'
value:
  usd: 39
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell the owner that signed operations stop once its account takes real code; it can still call execute directly.
evidence_level: source
checks:
- id: userop-recover
  source: '0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab'
  file: contracts/core/base/BaseOpenfortAccount.sol
  line: 286
  has: address signer = hash.recover(userOp.signature);
  says: a user operation's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: userop-owner
  source: '0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab'
  file: contracts/core/base/BaseOpenfortAccount.sol
  lines:
  - 289
  - 293
  has: if (isValidSessionKey(signer, userOp.callData)) {
  says: the recovered signer passes if it is the owner or a valid session key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: session-set
  source: '0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab'
  file: contracts/core/base/BaseOpenfortAccount.sol
  lines:
  - 211
  - 218
  has: _requireFromEntryPointOrOwner();
  says: registerSessionKey is callable only by the EntryPoint or the owner
  for:
  - notes
- id: session-revoke
  source: '0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab'
  file: contracts/core/base/BaseOpenfortAccount.sol
  lines:
  - 252
  - 258
  has: sessionKeys[_key].validUntil = 0;
  says: revokeSessionKey clears a session key
  for:
  - notes
- id: direct
  source: '0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab'
  file: contracts/core/base/BaseOpenfortAccount.sol
  line: 303
  has: if (msg.sender != address(entryPoint()) && msg.sender != owner()) {
  says: execute, executeBatch and the session-key functions also accept a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: guardian-recover
  source: '0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab'
  file: contracts/core/base/BaseRecoverableAccount.sol
  lines:
  - 392
  - 397
  has: if (!isGuardian(signer)) return false;
  says: recovery accepts ECDSA signatures of stored guardians
  for:
  - notes
- id: owner
  call: '0xa53bbf092ab7ea0a6ffb8aa5a9f59c9396b0455c'
  fn: owner()(address)
  is: '0xc4b05580f98ba8d4e0e6f1498331ec59969149a5'
  says: the owner is 0xc4b0...49a5
  for:
  - action
  - evidence-2
  - what
  - whose
- id: owner-code
  code: '0xc4b05580f98ba8d4e0e6f1498331ec59969149a5'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-2
  - what
- id: guardians
  call: '0xa53bbf092ab7ea0a6ffb8aa5a9f59c9396b0455c'
  fn: guardianCount()(uint256)
  is: '0'
  says: the account has no guardians
  for:
  - notes
- id: erc1271-owner
  source: '0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab'
  file: contracts/core/base/BaseOpenfortAccount.sol
  lines:
  - 87
  - 88
  has: if (owner() == signer) return MAGICVALUE;
  says: isValidSignature answers for the owner only when ECDSA recovers the owner
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a53bbf09, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: UpgradeableOpenfortAccount proxy (verified implementation 0x6e4a235c...): user operations and isValidSignature
    accept only an ECDSA recovery of the owner or a valid session key; execute and executeBatch also take a direct
    call from the owner. The author returned a question: whether a live session key exists, which only the account''s
    logs show. I answered it myself: an explorer''s log index shows no SessionKeyRegistered or SessionKeyRevoked
    event for this account from its creation (block 22,872,745) to the block, and guardianCount is 0. So the only
    key is the owner, a plain account that keeps a direct path: nothing needs rotating, and an owner whose account
    takes real code loses only its signed operations. I rewrote the draft as that card, moved from rotate-signer-before-migrating
    to signed-shortcut-lost, PQ-19, INFORMATIONAL (was LOW), matching the filed card for another account of this
    code. The author''s draft is kept as draft-author.json. Refuter agreed with the rewritten card, no objection.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: User operations and isValidSignature need ECDSA recovery of the owner (BaseOpenfortAccount.sol:87-88, 286-289), and the owner can still call execute directly (line 303)"
  claims: "f1034b3aa380d5d723cd4840c6f435b59e7355fb41a7ca83c94c462550512994"
- who: "CPerezz:lead-01a252b1 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner-only ECDSA in _validateSignature and isValidSignature (BaseOpenfortAccount.sol:286-293, 87-88); execute keeps _requireFromEntryPointOrOwner (177-178, 302-305)"
  claims: "7172886acd60d2c861dae6eba9df265ed4f8575fdcba5dc9186f5ab92fa0b334"
related: []
---

## What happens

This Openfort smart account runs user operations and answers ERC-1271 checks on ECDSA signatures of its owner, a plain address. If the owner's account takes real code, those signatures stop counting; the owner can still call execute directly. An EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://eth.blockscout.com/address/0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab?tab=contract) accepts a user operation only if ECDSA recovers the owner or a session key; isValidSignature checks the owner the same way.
- [execute](https://eth.blockscout.com/address/0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab?tab=contract) accepts the EntryPoint or a direct call from the owner 0xc4b0...49a5, a plain account.

## Reviewer notes

### Mechanism

The proxy runs UpgradeableOpenfortAccount (implementation 0x6e4a235c...). _validateSignature recovers a user operation's signer with ECDSA and accepts it if it is the owner or a valid session key; isValidSignature recovers the same way and returns the magic value for the owner. execute, executeBatch and the session-key functions also accept a direct call from the owner. Under EIP-8151 an owner whose account has real code recovers nothing, so its signed user operations and ERC-1271 answers fail; it keeps the direct call. At the block the owner 0xc4b0...49a5 has no code, the account has no guardians, and no session key has ever been registered for it.

### Checks

- Header facts: this address alone, at block 26,438,999; 42 addresses run this code.
- Ruled out: a key to rotate before migrating (the row's old issue): the owner keeps a direct path, so nothing needs rotating; this row is moved to the signed-shortcut issue.
- Ruled out: session keys: none was ever registered or revoked for this account between its creation (block 22,872,745) and the block, read from its SessionKeyRegistered and SessionKeyRevoked logs through an explorer's log index; a key the owner registers later would be a stored key of its own.
- Ruled out: guardian recovery: it accepts ECDSA signatures of stored guardians, but the account has none at the block.
- Ruled out: a fixed gas amount: the recovery uses OpenZeppelin ECDSA with all gas forwarded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: `code_url` and the Evidence links point at the implementation's Blockscout page, where its source is verified; Etherscan shows none (#1335).
