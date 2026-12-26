---
id: credibleaccountmodule-c34d2e2d-rotate-signer-before-migrating
format: 2
title: Etherspot session keys stop validating once their account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only if a key''s account takes real code; its holder can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  name: CredibleAccountModule
  project: etherspot
  code: verified
  code_url: https://etherscan.io/address/0xc34d2e2d9fa0adbcd801f13563a1423858751a12#code
  copies: 1
  upgradeable: 'no'
  admin: '0x09fd4f6088f2025427ab1e89257a44747081ed59'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Enable a replacement session key before a key's account takes real code; a stuck lock clears at expiry or
  by the admin's emergency disable.
evidence_level: source
checks:
- id: recover-match
  source: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  file: src/modules/validators/CredibleAccountModule.sol
  lines:
  - 314
  - 317
  has: address sessionKeySigner = ECDSA.recover(ECDSA.toEthSignedMessageHash(userOpHash), sig);
  says: each operation's signer is recovered with ECDSA and must match a stored session key of the calling wallet
  for:
  - evidence-1
  - what
- id: recover-revert
  source: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  file: dependencies/solady-0.1.8/src/utils/ECDSA.sol
  lines:
  - 54
  - 55
  has: revert(0x1c, 0x04)
  says: the recovery library reverts the call when the precompile returns nothing, as EIP-8151 makes it do for an
    account with real code
  for:
  - justification
  - what
- id: claim-signed
  source: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  file: src/modules/validators/CredibleAccountModule.sol
  lines:
  - 493
  - 504
  has: tokens[i].claimedAmount += _amount;
  says: a grant's locked amount is marked claimed only while validating the session key's own operation
  for:
  - what
- id: enable-add
  source: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  file: src/modules/validators/CredibleAccountModule.sol
  line: 170
  has: walletSessionKeys[msg.sender].push(rl.sessionKey);
  says: enableSessionKey stores the new key in the calling wallet's set
  for:
  - action
  - justification
  - what
- id: enable-authorized
  source: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  file: src/modules/validators/CredibleAccountModule.sol
  line: 157
  has: IResourceLockValidator(resourceLockValidator).isSessionKeyAuthorized(msg.sender, rl.sessionKey)
  says: enabling a key also needs the resource-lock validator to hold an authorization for that wallet and key
  for:
  - action
  - justification
- id: disable-claimed
  source: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  file: src/modules/validators/CredibleAccountModule.sol
  lines:
  - 185
  - 190
  has: revert CredibleAccountModule_LockedTokensNotClaimed(_sessionKey);
  says: the wallet cannot disable a key whose tokens are unclaimed until near its expiry
  for:
  - action
- id: emergency-disable
  source: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  file: src/modules/validators/CredibleAccountModule.sol
  line: 217
  has: function emergencyDisableSessionKey(address _sessionKey) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin can force-remove any stored key
  for:
  - action
- id: expiry-releases
  source: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  file: src/modules/validators/CredibleAccountModule.sol
  lines:
  - 547
  - 548
  has: sd.validUntil < block.timestamp && sd.live
  says: a session past its validUntil stops counting as live, which releases its hold on the wallet's tokens
  for:
  - action
- id: wallet-funds
  source: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  file: src/modules/validators/CredibleAccountModule.sol
  line: 501
  has: _walletTokenBalance(_wallet, _token) >= _amount && _amount == tokens[i].lockedAmount
  says: the locked amount is checked against the wallet's own token balance, so the locked tokens are the wallet's
  for:
  - what
  - whose
- id: team
  source: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  file: src/interfaces/ICredibleAccountModule.sol
  line: 10
  has: /// @author Etherspot
  says: the verified source names Etherspot as the module's author
  for:
  - project
- id: path-live
  call: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  fn: moduleInitialized(address)(bool,bool)
  args:
  - '0x00407e8b818d5eb695f7c5cc1fc7db0f3ca7ae3b'
  is:
  - true
  - true
  at: 23275046
  says: at the example operation's block the module was that wallet's validator and spending guard
  for:
  - evidence-2
- id: keys-stored
  call: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  fn: getSessionKeysByWallet(address)(address[])
  args:
  - '0x00407e8b818d5eb695f7c5cc1fc7db0f3ca7ae3b'
  is:
  - '0xb162025496e36066dd71f8e1cb9e6bd05386f8ff'
  - '0x38cd7534b49a49af2deb90576ede4885f06761b2'
  at: 23275046
  says: that wallet then held two stored, live session keys
  for:
  - evidence-2
- id: example-tx
  tx: '0x65a73a795eb7b2d2f9a3fc6454a5b88a242c45296a4df623ec8524a4cbc457c6'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the wallet's session-key operation through the account-abstraction entry point succeeded at block 23,275,046
  for:
  - evidence-2
- id: hook-now-1
  call: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  fn: moduleInitialized(address)(bool,bool)
  args:
  - '0x00407e8b818d5eb695f7c5cc1fc7db0f3ca7ae3b'
  is:
  - false
  - true
  says: at the reference block that wallet has the module installed as a spending guard only, not as its validator
  for:
  - what
- id: hook-now-2
  call: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  fn: moduleInitialized(address)(bool,bool)
  args:
  - '0xf1bbfb462cedc13f6099b5f0642bc030922385b9'
  is:
  - false
  - true
  says: the same holds for the other wallet the study traced
  for:
  - what
- id: keys-gone
  call: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  fn: getSessionKeysByWallet(address)(address[])
  args:
  - '0x00407e8b818d5eb695f7c5cc1fc7db0f3ca7ae3b'
  is: []
  says: no session keys are stored for that wallet at the reference block
  for:
  - what
- id: keys-gone-2
  call: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  fn: getSessionKeysByWallet(address)(address[])
  args:
  - '0xf1bbfb462cedc13f6099b5f0642bc030922385b9'
  is: []
  says: no session keys are stored for the other traced wallet either
  for:
  - notes
- id: admin-live
  call: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the admin role has one holder at the reference block
  for:
  - action
- id: admin-who
  call: '0xc34d2e2d9fa0adbcd801f13563a1423858751a12'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x09fd4f6088f2025427ab1e89257a44747081ed59'
  says: the admin role's holder at the reference block
  for:
  - admin
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: "entrypoint"
  logs: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  topic: "0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f"
  topics: [null, "0x000000000000000000000000f1bbfb462cedc13f6099b5f0642bc030922385b9"]
  from: 25981809
  to: 25981809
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
- who: r-c34d2e2d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Etherspot CredibleAccountModule, second copy of the family carded in batch 12 (verified source):
    validateUserOp (lines 314-317) ECDSA-recovers a session key''s signed user operation against the wallet''s stored
    sessionData, and solady ECDSA.recover (lines 53-55) reverts when the precompile returns nothing — which the
    change makes it do for accounts with real code (a 7702 delegation still recovers) — so the grant cannot be claimed
    and the wallet''s funds behind the session stay locked until the session expires or the admin emergency-disables
    the key. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice, dormant — both traced wallets read (validator=false,
    hook=true) with zero stored session keys at the block; the last traced recoveries were blocks 23,275,046-23,782,839;
    which wallets currently have it installed as validator is only visible in module-installation logs (kept as
    the card''s one open question). Correcting the old row''s note: the replaceable keys are the per-wallet session
    keys (enableSessionKey/disableSessionKey/emergencyDisableSessionKey), not grantRole/revokeRole (the disabler
    role); the admin role''s one holder 0x09fded59 is itself a 7702-delegated account (23-byte delegation, nonce
    346) — emergency disable needs only its transaction, no signature. 0 ETH held. Author and refuter agree (27
    re-run checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim matches source and node reads: validation requires a stored key's ECDSA signature, the library reverts on an empty precompile, and rotation, expiry and admin-disable remedies exist; no duplicate filed."
  claims: "9f4bfa3fdbfab1a84a5ecfd0ddc4e00599d6fc4cdd0c1a4016250e6556be5e62"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "c661b75f45328b4eaa269e9eb943bc3cd8877332730a57b22cab81bb79922e48"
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
  claims: "865760a64a675200deecc9c114583589a53e51875fd8eceeb5dd9a80ecd6c221"
related: []
---

## What happens

A wallet grants session keys a one-time right to move a locked amount; an operation passes only from a stored, enabled key. A key whose account takes real code can send its operation itself through EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- [validateUserOp](https://etherscan.io/address/0xc34d2e2d9fa0adbcd801f13563a1423858751a12#code) recovers each operation's signer with ECDSA and requires a stored, enabled session key of the wallet.
- [A session-key operation](https://etherscan.io/tx/0x65a73a795eb7b2d2f9a3fc6454a5b88a242c45296a4df623ec8524a4cbc457c6) succeeded while the module was the wallet's validator with two stored, live keys.

## Reviewer notes

### Mechanism

enableSessionKey (only the wallet may call it) stores the key in the wallet's set and records the locked amounts, after the resource-lock validator confirms the wallet's authorization. validateUserOp, called by the account during 4337 validation, requires the module installed as validator and the caller to be the operation's sender, then recovers the signer of the userOpHash's EIP-191 hash with the bundled recovery library; that library reverts the whole call when the precompile returns nothing, which under EIP-8151 happens for an account with real code (a 7702 delegation still recovers). The recovered address must equal a stored key of that wallet, or validation fails, and the operation may move only exactly a locked amount of a locked token from the wallet's balance. Under EIP-8151 a session key whose account takes real code therefore fails validation: its grant cannot be claimed, and the wallet's tokens stay locked until the session's validUntil or an admin emergency-disable. The wallet can enable a fresh key through the same flow and disable the old one once claimed or near expiry; the admin role that can emergency-disable a key is held at the block by 0x09fd4f6088f2025427ab1e89257a44747081ed59. At block 26,438,999 the two traced wallets hold the module as a spending guard only, with no stored keys; at block 23,275,046 the first held it as validator and guard with two stored live keys, and the study's trace window holds 8 recoveries here, the last at block 23,782,839. The key's holder signs its own operation and can send handleOps itself on EntryPoint v0.7, so its own wallet runs first and vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 fallback for a signer whose account has code in the validator path: the comparison is a raw address match against the stored set.
- Ruled out: The recent traced transactions (blocks 25,938,210 and 25,981,809) made no recovery through this module; their operations carry another module's nonce namespace and the module ran as the spending guard. The last recoveries the study traced here were between blocks 23,275,046 and 23,782,839.
- Ruled out: An EIP-7702 delegation at a session key's account still recovers, so only real code there breaks the path.
- Ruled out: The spending-guard path itself checks no signature, so EIP-8151 does not change it; only the session-key validator path is affected.

### Questions

- Which wallets have the module installed as their validator at the reference block shows only in module-installation logs, which this review does not scan; the two wallets the study traced hold it as a spending guard only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
