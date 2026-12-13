---
id: contract-e08fa036-rotate-signer-before-migrating
format: 2
title: Order executor's sync signers must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a sync signer moves its account to real code; the role admin can grant the role to
  a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe08fa036d38ff4d76d32ae76fa797f21e7add812'
  code: bytecode
  code_url: https://etherscan.io/address/0xe08fa036d38ff4d76d32ae76fa797f21e7add812#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the sync role to a new key and revoke the old one before a sync signer's account moves to real code.
evidence_level: bytecode
checks:
- id: sync-check
  bytecode: '0xe08fa036d38ff4d76d32ae76fa797f21e7add812'
  has: 7f9e3e2fcde984ee4e99e4b5a47d0c0dbfc9bb7755c1ead80025fb8d9e629d32c7602052604090205460ff16
  says: the recovered address is looked up in the members of the sync role (role slot keccak(ROLE_SYNC . 0))
  for:
  - evidence-1
  - justification
  - what
- id: paused-check
  bytecode: '0xe08fa036d38ff4d76d32ae76fa797f21e7add812'
  has: 600b60205260406000205460ff1615
  says: a signer with the role must also not be paused (mapping at slot 11)
  for:
  - evidence-1
  - what
- id: err-auth
  bytecode: '0xe08fa036d38ff4d76d32ae76fa797f21e7add812'
  has: 6708aa4a4be82aaa8960c31b
  says: the failing check reverts with the reason ERR_AUTH
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xe08fa036d38ff4d76d32ae76fa797f21e7add812'
  has: 600093849182805260015afa
  says: the signature is recovered by a static call to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: sync-role
  call: '0xe08fa036d38ff4d76d32ae76fa797f21e7add812'
  fn: ROLE_SYNC()(bytes32)
  is: '0x7213dcbe3330e61d166a3c868e430fa64c989ee2025c0177f257746fb2588a80'
  says: the sync role whose members the signature check reads
  for:
  - notes
- id: role-admin
  call: '0xe08fa036d38ff4d76d32ae76fa797f21e7add812'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x7213dcbe3330e61d166a3c868e430fa64c989ee2025c0177f257746fb2588a80'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the sync role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: rotate-grant
  selector: '0xe08fa036d38ff4d76d32ae76fa797f21e7add812'
  fn: grantRole(bytes32,address)
  says: the code has grantRole, to give the sync role to a new key
  for:
  - action
  - justification
- id: rotate-revoke
  selector: '0xe08fa036d38ff4d76d32ae76fa797f21e7add812'
  fn: revokeRole(bytes32,address)
  says: the code has revokeRole, to take the sync role from an old key
  for:
  - action
  - justification
- id: sync-a
  call: '0xe08fa036d38ff4d76d32ae76fa797f21e7add812'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7213dcbe3330e61d166a3c868e430fa64c989ee2025c0177f257746fb2588a80'
  - '0x21fad70c89237cfe20a458017690e9bba23a900c'
  is: true
  says: 0x21fad70c holds the sync role
  for:
  - evidence-2
- id: sync-b
  call: '0xe08fa036d38ff4d76d32ae76fa797f21e7add812'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7213dcbe3330e61d166a3c868e430fa64c989ee2025c0177f257746fb2588a80'
  - '0xffc6959cb311a90c94abc808b4766a656c044479'
  is: true
  says: 0xffc6959c holds the sync role
  for:
  - evidence-2
- id: code-a
  code: '0x21fad70c89237cfe20a458017690e9bba23a900c'
  is: empty
  says: 0x21fad70c has no code at the block
  for:
  - evidence-2
- id: code-b
  code: '0xffc6959cb311a90c94abc808b4766a656c044479'
  is: empty
  says: 0xffc6959c has no code at the block
  for:
  - evidence-2
- id: exec-nonce-then
  nonce: '0xffc6959cb311a90c94abc808b4766a656c044479'
  is: 31
  at: 19130329
  says: the executor had sent 31 transactions by block 19,130,329
  for:
  - what
- id: exec-nonce-now
  nonce: '0xffc6959cb311a90c94abc808b4766a656c044479'
  is: 31
  says: the executor has sent none since
  for:
  - what
- id: exec-tx
  tx: '0x91bedc964f7b4b0848f51a49132de457e234826dc91eba4dff987f8fbab5c0cc'
  to: '0xe08fa036d38ff4d76d32ae76fa797f21e7add812'
  ok: true
  says: 0xffc6959c sent a successful executeOrder to this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e08fa036, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The unverified order contract 0xe08fa036 accepts executeOrder and cancelOrder
    only when the recovered ECDSA signer holds the sync role and is not paused, with no ERC-1271 fallback; the role
    admin can replace those keys with grantRole and revokeRole: PQ-17 migration notice, INFORMATIONAL. The refuter
    found the admin, 0xe9d8..4779 (no code, nonce 36), which the card leaves as an open question; it holds 1.565161
    USDT. Bytecode evidence only, so it stays a candidate. The refuter agreed with no objections. No corrections
    by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover with all gas, sync-role and pause lookups, ERR_AUTH; role admin is DEFAULT_ADMIN_ROLE, held at the block by EOA 0xe9d89d22 (hasRole true)."
  claims: "50ca4d2ff3045d9685c0d1f963861773ad39256be8a3113dd3eee9a844351532"
related: []
---

## What happens

This contract executes and cancels orders only with an ECDSA signature from an unpaused holder of its sync role. A sync signer that moves its account to real code stops counting; an EIP-7702 delegation keeps working. An account that executed its orders has sent nothing since early 2024.

## Evidence

- The [code](https://etherscan.io/address/0xe08fa036d38ff4d76d32ae76fa797f21e7add812#code) recovers the signer and reverts with ERR_AUTH unless it holds the sync role and is not paused.
- Keys holding the sync role at the block include [0x21fa…900c](https://etherscan.io/address/0x21fad70c89237cfe20a458017690e9bba23a900c) and [0xffc6…4479](https://etherscan.io/address/0xffc6959cb311a90c94abc808b4766a656c044479), both without code.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. The order functions (executeOrder 0x02f3501a, cancelOrder 0xfefe710a) hash the order and recover the signer through the ecrecover precompile with all remaining gas. The recovered address is looked up in the AccessControl members mapping of ROLE_SYNC (0x7213dcbe…, whose role slot hash 0x9e3e2fcd… = keccak(ROLE_SYNC . 0) appears twice, once per function), and, when it holds the role, in the node-pause mapping at slot 11 (paused(address)); the shared helper then reverts with ERR_AUTH when the result is false. The caller is checked separately (pause mapping and its own role). getRoleAdmin(ROLE_SYNC) is DEFAULT_ADMIN_ROLE, so a DEFAULT_ADMIN_ROLE holder can grantRole/revokeRole sync keys; a holder can also renounceRole, and ROLE_PAUSE_NODE holders can pause a node. Both known sync keys are plain EOAs at the block, unpaused. The executor 0xffc6959c's nonce is 31 at block 19,130,329 and at block 26,438,999; the dossier lists no calls to this address in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes GAS (bytes 600093849182805260015afa), so the new price breaks nothing with nobody migrating.
- Ruled out: an ERC-1271 path for a signer with code: neither PUSH4 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a rated finding (signature rechecked): the sync signature is checked when the operator's executor submits the order; if a sync key migrates, another sync key or a newly granted one can sign the order again.
- Ruled out: a proxy: the dossier's facts show no proxy and no upgrade path; the code is called directly.

### Questions

- Who holds DEFAULT_ADMIN_ROLE at block 26,438,999? Only RoleGranted/RoleRevoked logs show it; the known sync keys, the executor, slot 1's address 0x49b0d01b… and the main vault 0xc9316435… do not hold it. If nobody does, the sync keys cannot be replaced and the action changes.
- Which team runs this contract? The code is unverified and nothing on chain names it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
