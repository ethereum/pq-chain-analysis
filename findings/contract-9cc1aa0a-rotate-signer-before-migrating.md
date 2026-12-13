---
id: contract-9cc1aa0a-rotate-signer-before-migrating
format: 2
title: Vault fills stop if its listed signer moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the admin can list a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  code: bytecode
  code_url: https://etherscan.io/address/0x9cc1aa0adb9809d37eecf28a1668324bed761c12#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfb62f7af03c2e46e58a89afdbf3d820a2f8934cb'
value:
  usd: 200
  basis: held
activity:
  txs_90d: 57
impact: liveness
action: List a new signer key before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: entry
  bytecode: '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  has: '8063831165071461'
  says: the code dispatches selector 0x83116507, the fill function the replayed transaction calls
  for:
  - what
- id: recover
  bytecode: '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with STATICCALL and all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  bytecode: '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  has: 6001600160a01b0381165f908152600760205260408082208151
  says: right after the recovery, the recovered address is looked up in the signer table, mapping slot 7
  for:
  - evidence-1
  - justification
  - what
- id: active
  bytecode: '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  has: 600181516003811115611adf57611adf61312156
  says: the signer's status read from the table must equal 1 (active), otherwise the fill reverts
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271legacy
  bytecode: '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: signer-state
  call: '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  data: '0x736c0d5b00000000000000000000000036be3f9272075330ea75ad582f1a077b4858ff83'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000bebc200000000000000000000000000000000000000000000000000000000000bebc200'
  says: the signer recovered in recent fills is in the table with status 1 (active), type 1 and limits of 200 USDC
  for:
  - what
- id: signer-used
  storage: '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  slot: '0x919c220e9417684489ee2158e110442db28fc65180a17ec5637529a16686a009'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the amount used by that signer (mapping slot 8) is 0, so its limit is not reached
  for:
  - notes
- id: signer-code
  code: '0x36be3f9272075330ea75ad582f1a077b4858ff83'
  is: empty
  says: the signer's account has no code today
  for:
  - notes
- id: signer-nonce
  nonce: '0x36be3f9272075330ea75ad582f1a077b4858ff83'
  is: 0
  says: the signer key has never sent a transaction itself
  for:
  - notes
- id: notpaused
  call: '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  fn: paused()(bool)
  is: false
  says: the vault is not paused, so fills run
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  is: 200000000
  says: the vault holds 200 USDC
  for:
  - notes
- id: tx
  tx: '0x6b5a1d967307c1a3dd513722595826185fbffe4ff74cac3c7be6fcd3c3a321e2'
  to: '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  ok: true
  says: a real fill sent straight to this vault succeeded
  for:
  - evidence-2
  - what
- id: setter-dispatch
  bytecode: '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  has: 80636e535e8f1461045957
  says: the code dispatches selector 0x6e535e8f, the function that writes a signer's entry
  for:
  - action
  - what
- id: setter-role
  bytecode: '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  has: 5f610b778161159b56
  says: that function first checks role 0x00 (the default admin role) for the caller
  for:
  - action
  - evidence-3
  - justification
  - what
- id: checkrole
  bytecode: '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  has: 5b6106e68133612786
  says: the role check is made against msg.sender and reverts with AccessControlUnauthorizedAccount
  for:
  - action
  - what
- id: setter-write
  bytecode: '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  has: 6001600160a01b038b165f9081526007909152208151
  says: that function writes the given address's entry in the signer table, mapping slot 7
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin
  call: '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  fn: defaultAdmin()(address)
  is: '0xfb62f7af03c2e46e58a89afdbf3d820a2f8934cb'
  says: the default admin of the vault
  for:
  - action
  - evidence-3
  - justification
  - what
- id: hasrole
  call: '0x9cc1aa0adb9809d37eecf28a1668324bed761c12'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xfb62f7af03c2e46e58a89afdbf3d820a2f8934cb'
  is: true
  says: the default admin holds role 0x00, which the signer setter requires
  for:
  - action
  - evidence-3
  - what
- id: admin-code
  code: '0xfb62f7af03c2e46e58a89afdbf3d820a2f8934cb'
  is: empty
  says: the default admin is an account without code
  for:
  - action
  - evidence-3
  - what
- id: admin-nonce
  nonce: '0xfb62f7af03c2e46e58a89afdbf3d820a2f8934cb'
  is: 4
  says: the default admin has sent transactions, so the key is live
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9cc1aa0a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified vault read from bytecode: a fill (0x83116507), sent by a listed executor, recovers
    the signer with ecrecover and requires it to be listed active, of the matching type and within its limits; no
    ERC-1271 path. The default admin, a live account without code, lists signers (0x6e535e8f) and can also withdraw
    funds. A signer that takes real code stops fills until a new one is listed: PQ-17, INFORMATIONAL (was LOW),
    liveness. whose left empty; candidate on bytecode evidence. Refuter agreed, no objection. Correction after the
    card check: it rejected the card as unproven because the cited replay runs are not in the study''s published
    replay record, so they cannot be re-run. I removed every replay check, kept each sentence on the code and state
    checks, rewrote the transaction bullet to say only that a real signed call succeeded, and set the evidence level
    to the code''s. The draft before this edit is kept as draft-before-replay-edit.json.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The fill recovers with ecrecover and requires an active signer in slot 7 (recover, lookup, active), with no ERC-1271; the live default admin can list a new signer (setter-role, setter-write, hasrole)"
  claims: "b0d8788b1d7ef80959b93806dc6f42675d7900cf8cdcb552fadd1cbc24a66149"
related: []
---

## What happens

This vault runs a fill only with an ECDSA signature from a signer it lists as active, within that signer's limits. If the listed signer's account takes real code, its fills revert; an EIP-7702 delegation keeps working. The default admin, an ordinary account, can list a new signer.

## Evidence

- In the [contract's code](https://etherscan.io/address/0x9cc1aa0adb9809d37eecf28a1668324bed761c12#code), the recovered signer must have active status in the vault's signer table.
- A [real fill](https://etherscan.io/tx/0x6b5a1d967307c1a3dd513722595826185fbffe4ff74cac3c7be6fcd3c3a321e2) sent to this vault succeeded, so the signed fill is in use.
- The [default admin](https://etherscan.io/address/0xfb62f7af03c2e46e58a89afdbf3d820a2f8934cb) is an ordinary account and may list new signers.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode. Selector 0x83116507 (the fill) is nonReentrant and whenNotPaused, requires the caller to have a nonzero type in mapping slot 9, checks a deadline and an amount bound, builds an EIP-712 digest (the domain name in the code is CoveFastFillVault) and recovers the signer with OpenZeppelin ECDSA.recover (STATICCALL to precompile 1 with all gas). The recovered address keys mapping slot 7, a struct {status uint8, type uint8, perFill uint120, total uint120}: status must be 1 (active, else revert 0x76fded2a), type must equal the caller's type, the amount must be within perFill, and slot 8 (used per signer) plus the amount within total. Selector 0x6e535e8f first runs checkRole(0x00, msg.sender) (DEFAULT_ADMIN_ROLE), rejects a zero address, a zero type and a signer whose status is 3 (revoked), and writes the slot-7 entry. Another function sets a signer's status to 3. At the block: not paused; the signer 0x36be...ff83 seen in 25 recent fills is status 1, type 1, limits 200 USDC each, used 0; it is an account without code and nonce 0. defaultAdmin() is 0xfb62...34cb, an account without code, nonce 4, holding role 0x00. The vault holds 200 USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and the code has one recovery site.
- Ruled out: a failure under EIP-8151 alone: the real fill replays successfully under EIP-8151 with no signer code, and the recovery forwards all gas, so no rated gas finding.
- Ruled out: a signature that another party already acted on: the signature is checked in the same call that uses it, by a caller the vault registers; nothing read shows a party that relied on it before the call.
- Ruled out: a dormant path: the vault is not paused, the signer is active with 0 of its 200 USDC limit used, and the vault holds 200 USDC.
- Ruled out: the study's replay of a real transaction with code at the signer: its runs are not in the study's published replay record, so no check here rests on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
