---
id: personalaccountregistry-7eb3a038-rotate-signer-before-migrating
format: 2
title: Smart account signatures stop counting for owners who move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner moves its own account to real code; owners can add another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa'
  name: PersonalAccountRegistry
  code: verified
  code_url: https://etherscan.io/address/0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 116
impact: liveness
action: Tell account owners to add a key without real code with addAccountOwner before moving their own account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa'
  file: src/personal/PersonalAccountRegistry.sol
  lines:
  - 387
  - 390
  has: messageHash.recoverAddress(signature)
  says: isValidAccountSignature recovers the signer and checks it as the account's owner
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa'
  file: src/common/libs/ECDSALib.sol
  line: 37
  has: result = ecrecover(messageHash, v, r, s);
  says: the recovery is a plain ecrecover call
  for:
  - what
- id: ownercmp
  source: '0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa'
  file: src/personal/PersonalAccountRegistry.sol
  lines:
  - 499
  - 503
  has: result = accounts[account].owners[owner].removedAtBlockNumber == 0;
  says: the recovered address counts only if it is a stored owner not removed, or the salt owner of an account with
    no salt yet
  for:
  - evidence-1
  - justification
  - what
- id: addowner
  source: '0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa'
  file: src/personal/PersonalAccountRegistry.sol
  lines:
  - 148
  - 166
  has: accounts[account].owners[owner].added = true;
  says: addAccountOwner adds an owner, after _verifySender checks the caller
  for:
  - action
  - justification
  - what
- id: sender
  source: '0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa'
  file: src/personal/PersonalAccountRegistry.sol
  lines:
  - 424
  - 429
  has: address sender = _getContextSender();
  says: _verifySender takes the caller (or the Gateway's sender) and requires it to be a current owner of the account
  for:
  - action
  - whose
- id: exec
  source: '0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa'
  file: src/personal/PersonalAccountRegistry.sol
  lines:
  - 214
  - 232
  has: _executeAccountTransaction(
  says: executeAccountTransaction lets a current owner move the account's assets by call, with no signature
  for:
  - evidence-2
  - what
  - whose
- id: erc1271
  source: '0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa'
  file: src/common/account/AccountImplementationV1.sol
  line: 73
  has: AccountRegistry(registry).isValidAccountSignature(address(this), messageHash, signature)
  says: the account implementation answers ERC-1271 by asking its registry
  for:
  - what
- id: accreg
  call: '0x71e018417dc0f292d321426de8774398dd669d87'
  fn: registry()(address)
  is: '0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa'
  says: a deployed account names this registry as the one that answers its signatures
  for:
  - what
- id: init
  call: '0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa'
  fn: isInitialized()(bool)
  is: true
  says: the registry is initialized
  for:
  - what
- id: livetx
  tx: '0x25f68ee41eb4b25249144a4a9df81e9851895e5904b08fe7116f148397d05de0'
  to: '0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa'
  ok: true
  says: an owner called executeAccountTransaction directly at block 26,388,044 and it succeeded
  for:
  - evidence-2
  - what
- id: owned
  call: '0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa'
  fn: verifyAccountOwner(address,address)(bool)
  args:
  - '0x71e018417dc0f292d321426de8774398dd669d87'
  - '0x032ee2d37bcc33ecdc8e763a6be39914f2f9f80d'
  is: true
  says: the sender of that transaction is an owner of the account it moved ETH from
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7eb3a038, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. Pillar''s PersonalAccountRegistry 0x7eb3a038 answers its accounts''
    ERC-1271 checks by recovering an ECDSA signer and comparing it with the account''s stored owners, with no other
    signature path; an owner whose account takes real code stops counting there but can still act by direct call
    (executeAccountTransaction) and add another owner (addAccountOwner): PQ-17, INFORMATIONAL. The registry is live.
    The author corrected the old note: guardians act through tx.origin, not a signature. The refuter agreed with
    no objections.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidAccountSignature (PersonalAccountRegistry.sol:387-390) compares only an ecrecover'd owner; addAccountOwner (148-166) lets owners rotate first; live tx and owner read back"
  claims: "6b6c0814cbcd04da017576e20e18d1b00b6b5d1d91a681b812a7c0357f78e41f"
- who: "skylenet:T-01a2634b-b3f1-7685-a800-e7ef96381b10, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidAccountSignature recovers with plain ecrecover and only stored owners count (lines 387-390, 499-503); the account's ERC-1271 entry calls it; addAccountOwner needs no signature and the path is live"
  claims: "6b6c0814cbcd04da017576e20e18d1b00b6b5d1d91a681b812a7c0357f78e41f"
related: []
---

## What happens

Smart accounts ask this registry to check their ERC-1271 signatures: it recovers the ECDSA signer and accepts a stored owner. An owner whose account takes real code no longer signs for it; an EIP-7702 delegation keeps working. The registry is live; owners still act by direct call and can add owners.

## Evidence

- [isValidAccountSignature](https://etherscan.io/address/0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa#code) recovers the signer with ECDSA and checks it against the account's stored owners.
- An owner [moved an account's ETH by direct call](https://etherscan.io/tx/0x25f68ee41eb4b25249144a4a9df81e9851895e5904b08fe7116f148397d05de0) through executeAccountTransaction, with no signature.

## Reviewer notes

### Mechanism

Each account this registry deploys (here 0x71e0...9d87, implementation 0x0672...883a) answers isValidSignature(bytes32,bytes) and isValidSignature(bytes,bytes) by calling this registry's isValidAccountSignature(address(this), ...). The registry recovers the signer with ECDSALib.recoverAddress (plain ecrecover, 65-byte signatures only) and passes it to _verifyAccountOwner, which accepts a stored owner not removed, or, for an account with no salt yet, the address whose salt computes the account address. No ERC-1271 branch exists for an owner with real code. Owners are stored per account; addAccountOwner and removeAccountOwner change them, gated by _verifySender, which takes msg.sender or the sender the Gateway appends. executeAccountTransaction, refundAccountCall, deployAccount and upgradeAccount need no signature from this registry: the owner calls directly, or through the Gateway (0x432d...2163), which checks its own signature. So an owner that moves to real code loses only ERC-1271 signatures given for the account, and can still call addAccountOwner directly to add a key that recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: _verifyAccountOwner (lines 489-506) compares a recovered address only.
- Ruled out: an unused implementation: the registry is initialized and called directly in November 2026 (tx 0x25f6...de0); the account reads back this registry.
- Ruled out: guardians: their powers (upgrade, addGuardian, removeGuardian) check tx.origin, not a signature; verifyGuardianSignature is a view no function here calls, so a guardian's migration breaks nothing in this registry.
- Ruled out: a rated issue: recoverAddress gives ecrecover all gas (no fixed amount), the dossier lists no replays, and no signature here is checked later after another party acted on it.
- Ruled out: the Gateway's own signed batches: the Gateway recovers the sender itself; that is the Gateway's row, not this one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
