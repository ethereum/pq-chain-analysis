---
id: fastexitpool-1a1bb550-rotate-signer-before-migrating
format: 2
title: JPYC fast-exit pool stops paying if its authorizer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the authorizer key's account takes real code; the admin can install a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a1bb5502057c5037d2d7f5a568e0ed10da1dcb2'
  name: FastExitPool
  code: verified
  code_url: https://etherscan.io/address/0x1a1bb5502057c5037d2d7f5a568e0ed10da1dcb2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Install a new payout authorizer with setPayoutAuthorizer before the current key's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1a1bb5502057c5037d2d7f5a568e0ed10da1dcb2'
  file: src/FastExitPool.sol
  line: 236
  has: require(ECDSA.recoverCalldata(digest, authorizerSignature) == payoutAuthorizer, "BAD_AUTHORIZER");
  says: the payout signature is recovered with ECDSA and must equal the stored payoutAuthorizer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x1a1bb5502057c5037d2d7f5a568e0ed10da1dcb2'
  file: src/FastExitPool.sol
  lines:
  - 377
  - 382
  has: function setPayoutAuthorizer(address newAuthorizer) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin role replaces the payout authorizer
  for:
  - action
  - evidence-2
  - justification
- id: deposit
  source: '0x1a1bb5502057c5037d2d7f5a568e0ed10da1dcb2'
  file: src/FastExitPool.sol
  line: 309
  has: function depositLiquidity(uint256 amount) external onlyRole(DEFAULT_ADMIN_ROLE) nonReentrant {
  says: only the admin deposits the pool's liquidity
  for:
  - whose
- id: authorizer
  call: '0x1a1bb5502057c5037d2d7f5a568e0ed10da1dcb2'
  fn: payoutAuthorizer()(address)
  is: '0x17fb872cd2399ab36aa217e9f4337ed12176a35d'
  says: the stored authorizer key at the block
  for:
  - evidence-1
  - what
- id: authorizer-code
  code: '0x17fb872cd2399ab36aa217e9f4337ed12176a35d'
  is: empty
  says: the authorizer account has no code today, so its signatures still recover
  for:
  - what
- id: admin
  call: '0x1a1bb5502057c5037d2d7f5a568e0ed10da1dcb2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xdd6c8c55300f891914e374c7e862e890ad02a590'
  is: true
  says: the Safe holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: safe-owners
  call: '0xdd6c8c55300f891914e374c7e862e890ad02a590'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin is a Safe multisig with threshold 2
  for:
  - evidence-2
- id: paused
  call: '0x1a1bb5502057c5037d2d7f5a568e0ed10da1dcb2'
  fn: paused()(bool)
  is: true
  says: the pool is paused at the block
  for:
  - what
- id: unpauser
  call: '0x1a1bb5502057c5037d2d7f5a568e0ed10da1dcb2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x427da25fe773164f88948d3e215c94b6554e2ed5e5f203a821c9f2f6131cf75a'
  - '0xdd6c8c55300f891914e374c7e862e890ad02a590'
  is: true
  says: the Safe holds UNPAUSER_ROLE and can unpause the pool
  for:
  - notes
- id: token
  call: '0x1a1bb5502057c5037d2d7f5a568e0ed10da1dcb2'
  fn: jpyc()(address)
  is: '0xe7c3d8c9a439fede00d2600032d5db0be71c3c29'
  says: the pool's payout token is the JPYC token at 0xe7c3…3c29
  for:
  - what
- id: balance
  call: '0xe7c3d8c9a439fede00d2600032d5db0be71c3c29'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a1bb5502057c5037d2d7f5a568e0ed10da1dcb2'
  is: 0
  says: the pool holds no JPYC
  for:
  - what
- id: safe-tx
  tx: '0xa10681c01ff157fe785660fe0755f5d74569142168a4823ffebfa4e121f2a6d9'
  to: '0xdd6c8c55300f891914e374c7e862e890ad02a590'
  ok: true
  says: the admin Safe called the pool in a successful transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a1bb550, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as INFORMATIONAL PQ-17. Refuter agreed; afterwards I added a jpyc() check tying the zero balance
    to the pool''s own payout token.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: payFastExit requires ECDSA recovery to equal the stored payoutAuthorizer (line 236), the authorizer has no code, setPayoutAuthorizer is admin-only (377-382) and a live 2-of-3 Safe holds the admin role, the pool is paused, and jpyc() is the token whose balance for the pool reads 0."
  claims: "a3f40f312948915020b2d8d04df2d54d38bae34006d9b4bc320a319bd075c0b9"
related: []
---

## What happens

The pool pays a fast exit in JPYC only when one stored authorizer key signs the payout with ECDSA. If that key's account moves to real code, payouts stop; an EIP-7702 delegation keeps working. At this block the pool is paused and holds no JPYC.

## Evidence

- [payFastExit](https://etherscan.io/address/0x1a1bb5502057c5037d2d7f5a568e0ed10da1dcb2#code) recovers the signature with ECDSA and requires the stored payoutAuthorizer.
- [setPayoutAuthorizer](https://etherscan.io/address/0x1a1bb5502057c5037d2d7f5a568e0ed10da1dcb2#code) lets the admin, a Safe multisig, replace that key.

## Reviewer notes

### Mechanism

payFastExit (FastExitPool.sol 192-255) is callable only by EXECUTOR_ROLE while not paused. After its limit and accounting checks it hashes the PayoutAuthorization with EIP-712 and requires ECDSA.recoverCalldata(digest, signature) == payoutAuthorizer (line 236), then transfers JPYC to the recipient. payoutAuthorizer is a storage variable (line 93) that setPayoutAuthorizer (377-382, DEFAULT_ADMIN_ROLE) replaces. At block 26,438,999 payoutAuthorizer is 0x17fb872c…a35d, an account with no code and nonce 0 (an off-chain signing key that has never sent a transaction, presumed live). DEFAULT_ADMIN_ROLE and UNPAUSER_ROLE are held by Safe 0xdd6c…a590 (version 1.4.1, threshold 2 of 3), which called this pool through execTransaction in transaction 0xa106…a6d9. The pool is paused and its JPYC balance is 0. Under EIP-8151 a recovery of an account with real code returns zero, OpenZeppelin's ECDSA reverts on it, and every payout reverts until the admin installs a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authorizer with code: payFastExit has none, only ECDSA.recoverCalldata (line 236).
- Ruled out: a closed path: the pool is paused, but the Safe holds UNPAUSER_ROLE and can unpause it, so the signed path can reopen.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ECDSA library, which forwards all gas; nothing fails under EIP-8151 with nobody migrating.
- Ruled out: a signature rechecked later: the authorization is checked once, when the executor submits it, and only the operator's service relies on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
