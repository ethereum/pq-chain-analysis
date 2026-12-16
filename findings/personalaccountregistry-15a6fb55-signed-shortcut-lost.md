---
id: personalaccountregistry-15a6fb55-signed-shortcut-lost
format: 2
title: Account owners who move to real code lose signing for their accounts
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner moves to real code; direct calls stay open and another owner key can be added.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15a6fb5580d88ca7efce51f89c58f428f6719fcd'
  name: PersonalAccountRegistry
  code: verified
  code_url: https://etherscan.io/address/0x15a6fb5580d88ca7efce51f89c58f428f6719fcd#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell account owners to add another owner key with addAccountOwner before moving their own account to real
  code.
evidence_level: source
checks:
- id: rec
  source: '0x15a6fb5580d88ca7efce51f89c58f428f6719fcd'
  file: src/personal/PersonalAccountRegistry.sol
  lines:
  - 386
  - 389
  has: messageHash.recoverAddress(signature)
  says: isValidAccountSignature recovers the signer with ECDSA and checks it as an account owner
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x15a6fb5580d88ca7efce51f89c58f428f6719fcd'
  file: src/common/libs/SignatureLib.sol
  line: 39
  has: ecrecover(messageHash, v, r, s)
  says: recoverAddress is a plain ecrecover
  for:
  - evidence-1
- id: owner
  source: '0x15a6fb5580d88ca7efce51f89c58f428f6719fcd'
  file: src/personal/PersonalAccountRegistry.sol
  lines:
  - 498
  - 502
  has: result = accounts[account].owners[owner].removedAtBlockNumber == 0;
  says: the recovered address counts only as a current stored owner, or the salt owner before any owner is stored
  for:
  - evidence-1
  - what
- id: impl1271
  source: '0x15a6fb5580d88ca7efce51f89c58f428f6719fcd'
  file: src/common/account/AccountImplementationV1.sol
  line: 73
  has: return AccountRegistry(registry).isValidAccountSignature(address(this), messageHash, signature)
  says: the account's ERC-1271 answer is the registry's verdict
  for:
  - what
- id: direct
  source: '0x15a6fb5580d88ca7efce51f89c58f428f6719fcd'
  file: src/personal/PersonalAccountRegistry.sol
  lines:
  - 213
  - 231
  has: _verifySender(account);
  says: executeAccountTransaction runs a call from the account for its owner, authorised by the sender
  for:
  - evidence-2
  - justification
  - what
- id: sender
  source: '0x15a6fb5580d88ca7efce51f89c58f428f6719fcd'
  file: src/personal/PersonalAccountRegistry.sol
  lines:
  - 423
  - 428
  has: address sender = _getContextSender();
  says: _verifySender accepts the calling owner (msg.sender or the Gateway's sender), with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add
  source: '0x15a6fb5580d88ca7efce51f89c58f428f6719fcd'
  file: src/personal/PersonalAccountRegistry.sol
  lines:
  - 147
  - 166
  has: accounts[account].owners[owner].added = true;
  says: a current owner adds another owner key with addAccountOwner
  for:
  - action
  - justification
- id: deploy
  source: '0x15a6fb5580d88ca7efce51f89c58f428f6719fcd'
  file: src/common/account/AccountController.sol
  line: 153
  has: 'address account = address(new Account{salt: salt}('
  says: accounts are deployed by this contract with CREATE2, which raises its nonce
  for:
  - what
- id: nonce
  nonce: '0x15a6fb5580d88ca7efce51f89c58f428f6719fcd'
  is: 1
  says: 'the registry''s nonce is still 1: it has created no account'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-15a6fb55, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Pillar PersonalAccountRegistry answers ERC-1271 for its accounts by ECDSA-recovering an owner key,
    and its Gateway relays delegateBatch through it. An owner whose account moves to real code loses only these
    signed shortcuts; it keeps direct calls (executeAccountTransaction, addAccountOwner, removeAccountOwner via
    _verifySender) and can add another owner key first. A signed path beside a direct one moves the row to signed-shortcut-lost:
    INFORMATIONAL, PQ-19 (was LOW, rotate-signer-before-migrating). The guardian check the old claim cited is a
    view nothing calls. No account was ever deployed through the registry (nonce 1). Project left empty: an @author
    line does not show who runs this deployment. The refuter agreed, including on the move; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidAccountSignature (PersonalAccountRegistry.sol:386-389) gates on ecrecover of an owner; executeAccountTransaction/addAccountOwner use _verifySender (423-455) with no signature"
  claims: "c4a72bc344a191592ed7a4509a6923a72d9aa2ec94d03fb2ed5fd7ad60160b4a"
related: [gateway-54d7fdc2-signed-shortcut-lost]
---

## What happens

Each personal account answers signature checks by asking this registry whether an ECDSA signature recovers to one of its owners. An owner whose account takes real code stops passing; an EIP-7702 delegation keeps working, and direct calls stay open. No account has been deployed through it yet.

## Evidence

- [isValidAccountSignature](https://etherscan.io/address/0x15a6fb5580d88ca7efce51f89c58f428f6719fcd#code) recovers the signer with ECDSA and accepts it only if it is a current owner of the account.
- [executeAccountTransaction](https://etherscan.io/address/0x15a6fb5580d88ca7efce51f89c58f428f6719fcd#code) lets a current owner act for the account by calling it directly, with no signature.

## Reviewer notes

### Mechanism

isValidAccountSignature (PersonalAccountRegistry.sol, lines 376-413) recovers the signer with SignatureLib.recoverAddress (plain ecrecover, no code check) and passes it to _verifyAccountOwner (lines 488-505): true when the address is a stored owner not removed, or, before any owner was stored, when the account is the CREATE2 address derived from it. The account implementation's ERC-1271 isValidSignature (AccountImplementationV1.sol, lines 65-89) returns this answer. State-changing functions (executeAccountTransaction, addAccountOwner, removeAccountOwner, deployAccount) authorise by _verifySender (lines 417-455), which reads msg.sender or the sender the configured Gateway appends; no signature is checked here. So an owner whose account takes real code loses ERC-1271 signatures for the account but keeps acting by direct calls, and can add another owner key first. The registry's nonce is 1 at the block, so it has never run CREATE2: no account is deployed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: guardian signatures: verifyGuardianSignature (Guarded.sol) is a view that nothing in this contract calls; guardians act through tx.origin (onlyGuardian), with no signature.
- Ruled out: an ERC-1271 path for owners with code: _verifyAccountOwner compares the recovered address only (lines 488-505).
- Ruled out: a break with nobody migrating: the recovery forwards all gas (plain ecrecover in SignatureLib), no fixed gas amount.
- Ruled out: the Gateway at 0x54d7fdc2cce45878df9df81a9802e33d29f274e1 recovers delegated batch senders itself and asks verifyAccountOwner here; that recovery is the Gateway's own row. Its nonce is also 1 and it points back to this registry.
- Ruled out: old claim of a guardian set as the trusted signer (rotate-signer-before-migrating): the stored keys this code trusts for signatures are account owners, and each owner keeps a direct path, so the signed shortcut pattern applies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
