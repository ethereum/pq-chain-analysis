---
id: credibleaccountmodule-566f9d69-rotate-signer-before-migrating
format: 2
title: Wallet session keys stop signing claims once the key account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if a key''s account takes real code; its holder can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  name: CredibleAccountModule
  code: verified
  code_url: https://etherscan.io/address/0x566f9d697ff95d13643a35b3f11bb4812b2aaf15#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Enable a replacement session key before the old key's account takes real code; remove the old key once its
  lock expires.
evidence_level: source
checks:
- id: init
  call: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  fn: moduleInitialized(address)(bool,bool)
  args:
  - '0x5ddd5ee847d11154855a0f621dc701b6cc4f3d1c'
  is:
  - true
  - true
  says: the wallet that ran the claim keeps this module installed as validator and hook
  for:
  - what
- id: init2
  call: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  fn: moduleInitialized(address)(bool,bool)
  args:
  - '0xf1bbfb462cedc13f6099b5f0642bc030922385b9'
  is:
  - true
  - true
  says: the other wallet seen calling the module keeps it installed as validator and hook
  for:
  - notes
- id: keys
  call: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  data: '0x94b2a3e30000000000000000000000005ddd5ee847d11154855a0f621dc701b6cc4f3d1c'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 'getSessionKeysByWallet returns an empty list for the claim wallet: it stores no session keys now'
  for:
  - what
- id: keys2
  call: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  data: '0x94b2a3e3000000000000000000000000f1bbfb462cedc13f6099b5f0642bc030922385b9'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 'getSessionKeysByWallet returns an empty list for the second wallet: it stores no session keys now'
  for:
  - what
- id: keys3
  call: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  data: '0x94b2a3e3000000000000000000000000e02d8d0adf04e960dc95d6c0c3ed7f21c1ba082d'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 'getSessionKeysByWallet returns an empty list for the third wallet: it stores no session keys now'
  for:
  - what
- id: init3
  call: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  fn: moduleInitialized(address)(bool,bool)
  args:
  - '0xe02d8d0adf04e960dc95d6c0c3ed7f21c1ba082d'
  is:
  - true
  - true
  says: the third wallet seen calling the module keeps it installed as validator and hook
  for:
  - notes
- id: rlv
  call: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  fn: resourceLockValidator()(address)
  is: '0xe8bc0032846defda434b08514034cdccd8db5318'
  says: the resource lock validator that authorizes new keys is set, so the enable path is open
  for:
  - notes
- id: invmgr
  call: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  fn: invoiceManager()(address)
  is: '0xaedcceea8d68949739239d877bf2efa478bc007a'
  says: claims pay into this invoice manager
  for:
  - evidence-2
- id: claimtx
  tx: '0xc83ecabe8329d2ba0e694c0ff3dfebe459fb4f3dd0e7028b038c7aa984280b1c'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the bundled claim transaction reached the entry point and succeeded
  for:
  - evidence-2
- id: claimlog
  logs: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  topic: '0x8fefb90cf8bd00628e45c0ec9ca8fc028352b6c14e06e2d6304c1b79b69a3ae5'
  from: 23936048
  to: 23936048
  count: 1
  has: 0000000000000000000000000e13011f675c759184f12143e0ef433e2318e89c
  says: the module recorded one TokensClaimed event naming session key 0x0e13011f675c759184f12143e0ef433e2318e89c
    and USDC
  for:
  - evidence-2
- id: recover
  source: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  file: src/modules/validators/CredibleAccountModule.sol
  line: 398
  has: ECDSA.recover(ECDSA.toEthSignedMessageHash(userOpHash), sig)
  says: each operation's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  file: src/modules/validators/CredibleAccountModule.sol
  lines:
  - 399
  - 403
  has: if (sd.sessionKey != sessionKeySigner) return VALIDATION_FAILED;
  says: the recovered address must be a session key stored for the calling wallet
  for:
  - evidence-1
  - what
- id: claim
  source: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  file: src/modules/validators/CredibleAccountModule.sol
  lines:
  - 783
  - 784
  has: safeTransferFrom(wallet, invoiceManager, _amount)
  says: a claim pays the locked tokens from the wallet to the invoice manager and credits the key's invoice
  for:
  - evidence-2
  - what
- id: enable
  source: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  file: src/modules/validators/CredibleAccountModule.sol
  lines:
  - 216
  - 217
  has: 'SessionData({sessionKey: rl.sessionKey, validAfter: rl.validAfter, validUntil: rl.validUntil, live: true})'
  says: enableSessionKey stores a session key with its validity window for the wallet
  for:
  - action
  - justification
  - what
- id: enableauth
  source: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  file: src/modules/validators/CredibleAccountModule.sol
  line: 210
  has: isSessionKeyAuthorized(msg.sender, rl.sessionKey)
  says: a wallet can add a key only when the resource lock validator authorizes it
  for:
  - notes
- id: disable
  source: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  file: src/modules/validators/CredibleAccountModule.sol
  lines:
  - 246
  - 249
  has: hasRole(SESSION_KEY_DISABLER, msg.sender) && msg.sender != sessionOwner
  says: a key is removed by its wallet or by the protocol's disabler role
  for:
  - action
- id: erc1271
  source: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  file: src/modules/validators/CredibleAccountModule.sol
  lines:
  - 497
  - 502
  has: if (sessionKeySigner != sender) return 0xffffffff;
  says: the module's other recovery also compares the raw ECDSA result and never asks the signer's contract
  for:
  - notes
- id: pregas
  source: '0x566f9d697ff95d13643a35b3f11bb4812b2aaf15'
  file: dependencies/solady-0.1.8/src/utils/ECDSA.sol
  line: 70
  has: staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20)
  says: the recovery forwards all remaining gas to the precompile, so no fixed gas amount can fail by itself
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: "entrypoint"
  logs: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  topic: "0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f"
  topics: [null, "0x0000000000000000000000005ddd5ee847d11154855a0f621dc701b6cc4f3d1c"]
  from: 24047617
  to: 24047617
  min: 1
  says: "EntryPoint v0.7 ran an operation of an account that uses it"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.7 takes handleOps from a caller with code"
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-566f9d69, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CredibleAccountModule (verified source, 863 lines): the ERC-4337 module validates operations
    by recovering an ECDSA signature with solady''s ECDSA.recover and comparing it with the calling wallet''s stored
    session keys, with no ERC-1271 ask and recovery at full gas, so nothing breaks by itself. Re-rated LOW to INFORMATIONAL:
    PQ-17 migration notice — a session key whose account takes real code loses every act through the module until
    the wallet enables a replacement key; an EIP-7702 delegation keeps working. State at the block: the three wallets
    seen using the module keep it initialized but store no session keys now, and the enable path is open, so the
    notice applies to keys wallets enable; a stored key''s past claim paid 0.11 USDC to the invoice manager. Claim''s
    only own gate is that its caller is the wallet, so nothing locks for good (liveness). Author and refuter agree
    (20 re-run checks; the refuter matched the recent activity to EntryPoint v0.6 handleOps bundles with no recoveries
    by this module); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim matches the verified source (recover 398, stored-key match 399-403, enable 216-217, disable 246-249, claim 783-784); node spot-checks agree with the brief; stored replaceable key fits PQ-17; no duplicate filed."
  claims: "0fc4d68da386c98eee965c0fa04bf9db9f4f27feddde0130566f6b89e21f1d1e"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the module's validateUserOp recovers the wallet's stored keys; the key is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "e2d52f66fcb6573929e0425c18f2d70bce6b4ab02b0a7817fed8a55a4c698b4b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the key's holder signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The key's holder signs its own operation and can send handleOps itself on EntryPoint v0.7, so its wallet vouches first: covered."
  claims: "e7c6d11eb8944a5c85202bd2eb4e98af0b1a1cdcbcb08a514e548f62910f93a6"
related: []
---

## What happens

Wallets install this module and store session keys. An operation passes only if its signature recovers to one of them. A key whose account takes real code can send its operation itself through EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x566f9d697ff95d13643a35b3f11bb4812b2aaf15#code) recovers each operation's signature with ECDSA and accepts only a match against a stored key.
- A stored session key's claim paid 0.11 USDC out of its wallet to the invoice manager ([tx](https://etherscan.io/tx/0xc83ecabe8329d2ba0e694c0ff3dfebe459fb4f3dd0e7028b038c7aa984280b1c)).

## Reviewer notes

### Mechanism

validateUserOp (lines 384-405) runs inside each wallet operation: it requires the module installed for the calling wallet, a 65-byte signature, and recovers the signature with solady's ECDSA.recover (line 398). Solady's recover reverts when the precompile returns nothing, which under EIP-8151 is what an account with real code gets; an EIP-7702 delegation still recovers. The operation is accepted only when the recovered address is a session key stored for that wallet (lines 399, 403), with the stored validAfter/validUntil window (line 404); it may only execute claim on this module for the recovered key, or approve to this module (lines 812-855). claim (lines 759-793) pays the locked tokens from the wallet to the invoiceManager and credits the key's invoice (lines 782-784); the module's hook side (lines 591-625) enforces the wallet's unlocked balance and uses no signature. Keys are written by enableSessionKey (lines 184-241): the wallet itself calls it (line 189), the resourceLockValidator must authorize the key (line 210), the key is stored (lines 216-217). Keys are removed by disableSessionKey (the wallet or the protocol's disabler role), batchDisableSessionKeys and emergencyDisableSessionKey (lines 244-292). So a migrated key loses every act through this module; the wallet can enable a replacement and remove the dead key, and claim only asks that its caller is the wallet (lines 760-761), so the wallet's own validator can still run a claim for it. The key's holder signs its own operation and can send handleOps itself on EntryPoint v0.7, so its own wallet runs first and vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a session key with code: this module never asks a signer's contract. Its other recovery, isValidSignatureWithSender (lines 492-502), also compares the raw ECDSA result against the expected address and only returns the ERC-1271 magic value (erc1271).
- Ruled out: the signed path is not closed: enableSessionKey has no pause and the resourceLockValidator it requires is set at the block (rlv), so any installed wallet can enable new keys.
- Ruled out: a wallet owner can still run a claim under the wallet's own validator: claim's only own gate is that its caller is the wallet (lines 760-761), so a dead key's payment is not locked for good; the key loses acting on its own.
- Ruled out: the resource lock validator that authorizes new keys is a separate contract with its own checks; this card covers only this module's stored keys and recoveries.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
