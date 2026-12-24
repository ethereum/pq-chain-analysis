---
id: supervaultexecutor-183e3171-signed-shortcut-lost
format: 2
title: Vault session keys whose accounts take real code lose the relayed path
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the session key's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x183e3171eef801ce2a29fd48b3b21188f241875d'
  name: SuperVaultExecutor
  project: superform
  code: verified
  code_url: https://etherscan.io/address/0x183e3171eef801ce2a29fd48b3b21188f241875d#code
  copies: 2
  family: 244c0ef7b6bd97fa9c1ebd459dde6db0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1559
impact: liveness
action: Grant a new session key with grantSessionKey, or call executeHooks directly, before moving a session key's
  account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x183e3171eef801ce2a29fd48b3b21188f241875d'
  file: src/SuperVault/SuperVaultExecutor.sol
  line: 247
  has: address sessionKey = ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(userOpHash), userOp.signature);
  says: validateUserOp recovers the session key from an ECDSA signature over the user operation hash
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x183e3171eef801ce2a29fd48b3b21188f241875d'
  file: src/SuperVault/SuperVaultExecutor.sol
  lines:
  - 250
  - 255
  has: _isSessionKeyValidForPermission(strategy, sessionKey, _toBit(Permission.ExecuteHooks));
  says: the recovered key must be a stored session key with the ExecuteHooks permission, else validation fails
  for:
  - evidence-1
  - what
- id: direct
  source: '0x183e3171eef801ce2a29fd48b3b21188f241875d'
  file: src/SuperVault/SuperVaultExecutor.sol
  lines:
  - 172
  - 181
  has: _validateSessionKey(strategy, _toBit(Permission.ExecuteHooks));
  says: executeHooks runs the strategy hooks for a caller holding the ExecuteHooks permission, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: directkey
  source: '0x183e3171eef801ce2a29fd48b3b21188f241875d'
  file: src/SuperVault/SuperVaultExecutor.sol
  line: 472
  has: SessionKeyData storage data = _sessionKeys[strategy][msg.sender];
  says: the direct path looks up the caller's own session key data
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant
  source: '0x183e3171eef801ce2a29fd48b3b21188f241875d'
  file: src/SuperVault/SuperVaultExecutor.sol
  lines:
  - 105
  - 114
  has: _validatePrimaryManager(strategy);
  says: grantSessionKey lets the strategy's primary manager install a session key
  for:
  - action
  - what
- id: team
  source: '0x183e3171eef801ce2a29fd48b3b21188f241875d'
  file: src/SuperVault/SuperVaultExecutor.sol
  line: 16
  has: /// @author Superform Labs
  says: the verified source names Superform Labs as author
  for:
  - project
- id: tx
  tx: '0x5ce304d715f57d1af226133fd6eff3d0c1643c57c0ee135fbad0c237cc02a8ed'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a handleOps call to the EntryPoint for this executor succeeded
  for:
  - evidence-3
- id: keydata
  call: '0x183e3171eef801ce2a29fd48b3b21188f241875d'
  fn: getSessionKeyData(address,address)(uint256,address,uint88,uint8)
  args:
  - '0x1199a6b2587ed96446e76dee3fb660bb8fcfd0b2'
  - '0x9c350b23b70fd0baee82cea0aba5ef94dee2e104'
  is:
  - 1800365420
  - '0xb3dcdaa89b0a43bcc59a9bdeeb5583ec2071066c'
  - 0
  - 1
  says: session key 0x9c35 holds the ExecuteHooks permission on strategy 0x1199, granted by 0xb3dc
  for:
  - evidence-3
- id: valid
  call: '0x183e3171eef801ce2a29fd48b3b21188f241875d'
  fn: isSessionKeyValid(address,address)(bool)
  args:
  - '0x1199a6b2587ed96446e76dee3fb660bb8fcfd0b2'
  - '0x9c350b23b70fd0baee82cea0aba5ef94dee2e104'
  is: true
  says: that session key is valid at the block
  for:
  - evidence-3
- id: keycode
  code: '0x9c350b23b70fd0baee82cea0aba5ef94dee2e104'
  is: empty
  says: the session key's account has no code at the block
  for:
  - evidence-3
- id: manager
  call: '0x10ac0b33e1c4501cf3ec1cb1ae51ebfdbd2d4698'
  fn: getMainManager(address)(address)
  args:
  - '0x1199a6b2587ed96446e76dee3fb660bb8fcfd0b2'
  is: '0xb3dcdaa89b0a43bcc59a9bdeeb5583ec2071066c'
  says: the strategy's primary manager is 0xb3dc, who can grant a new session key
  for:
  - action
  - what
- id: managercode
  code: '0xb3dcdaa89b0a43bcc59a9bdeeb5583ec2071066c'
  is: empty
  says: the primary manager is an account without code
  for:
  - action
- id: aggregator
  call: '0xb5396ef2bf8ca360ceb4166b77afb2bed20e74d4'
  fn: getAddress(bytes32)(address)
  args:
  - '0x8e28a5743fae4fd410640cf08d6397e5a9f93fa166f00abff1df87d842b30928'
  is: '0x10ac0b33e1c4501cf3ec1cb1ae51ebfdbd2d4698'
  says: the governor resolves the aggregator this executor asks to 0x10ac
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  bytecode: '0x183e3171eef801ce2a29fd48b3b21188f241875d'
  has: '71727de22e5e9d8baf0edac6f37da032'
  says: "the code names EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-183e3171, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SuperVaultExecutor (verified): the ERC-4337 path checks a session key with ECDSA only (no ERC-1271),
    but executeHooks gives the same key the same hook call directly (same ExecuteHooks permission, lines 172-181
    and 472 against 247-255), so a key that moves to real code loses only the gasless signed path: moved to signed-shortcut-lost,
    PQ-19, INFORMATIONAL (patterns.md, choosing between patterns, step 3). The primary manager 0xb3dc (no code,
    256 transactions) can grant new keys. No fixed gas. whose empty. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 path recovers session key with ECDSA only; executeHooks gives the same key the same call directly; manager can grant keys; session key valid (live)"
  claims: "4f1bd3ddb09685292583034c51a49ddfee91d6c3d3ee961ab6e2146da2861666"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "d9c8b86ac61dd2959279dbe4082197514f2fd2f98cad7c7306708f0db532c4e2"
related: []
---

## What happens

Superform's vault executor runs strategy hooks for session keys granted by a strategy's manager, by a signed ERC-4337 operation or a direct call. If a session key's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x183e3171eef801ce2a29fd48b3b21188f241875d#code) recovers the session key with ECDSA and requires its ExecuteHooks permission.
- [executeHooks](https://etherscan.io/address/0x183e3171eef801ce2a29fd48b3b21188f241875d#code) lets the same session key, as the caller, run the same hooks without a signature.
- [A relayed call](https://etherscan.io/tx/0x5ce304d715f57d1af226133fd6eff3d0c1643c57c0ee135fbad0c237cc02a8ed) by a session key that is still valid at the block.

## Reviewer notes

### Mechanism

validateUserOp (lines 228-270), callable only by the EntryPoint v0.7, requires callData for executeFromEntryPoint, recovers the session key with OpenZeppelin ECDSA.recover over the EIP-191 hash of userOpHash (line 247), and returns SIG_VALIDATION_FAILED unless _isSessionKeyValidForPermission finds an unexpired key of the current generation with the ExecuteHooks bit, granted by the strategy's current primary manager (lines 250-255, 398-414). executeFromEntryPoint then runs the strategy's hooks. executeHooks (lines 172-182) runs the same strategy hooks for msg.sender when _validateSessionKey finds the same session key data for msg.sender (lines 464-480), so the act stays open by a direct call. The primary manager grants or replaces keys with grantSessionKey (lines 105-115, 487-501). At the block, session key 0x9c35...e104 holds ExecuteHooks on strategy 0x1199...d0b2, granted by 0xb3dc...066c, the strategy's primary manager, an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a session key with code: validateUserOp recovers with ECDSA only (line 247).
- Ruled out: a failure with nobody migrating: the recovery forwards all gas through OpenZeppelin ECDSA and the dossier lists no replay that fails; no gas constant is given to the precompile.
- Ruled out: a locked path: the same session key can call executeHooks directly (lines 172-182), and the primary manager can grant a new key.
- Ruled out: the other two keys seen in recent recoveries, 0x1a96...b0a5 and 0x5ef4...5d85c, are valid at the block for strategies 0x41a9...f1dd and 0xa960...cf83, granted by the same manager; this card cites one of them.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
