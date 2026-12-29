---
id: contract-7ac94003-rotate-signer-before-migrating
format: 2
title: Signed-quote pool stops swaps if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the vault's admin Safe can grant the right to
  set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ac940038125796a7819652136c3f16db9b5568c'
  code: decompiled
  code_url: code/0x009b9b9bce21b4126f9308065c1b377a5c8335056eabe6151c5a8621ef539615.sol
  copies: 5
  family: b73d68ac4c75ae47568200cb37f96ec0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2681
impact: liveness
action: Grant the setSigner permission and set a new signer key before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x7ac940038125796a7819652136c3f16db9b5568c'
  has: 600060018783868660405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with a hash, v, r and s, forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: swaptype
  bytecode: '0x7ac940038125796a7819652136c3f16db9b5568c'
  has: 840b198343006c26b83f6ef54c0654ca3b6a7dfb0bdb0a3a7a076c1694b742f6
  says: the code carries the EIP-712 type hash of its signed swap struct
  for:
  - what
- id: signer
  call: '0x7ac940038125796a7819652136c3f16db9b5568c'
  fn: signer()(address)
  is: '0xb48090fb1565bf264982f36a59ed8618f5d5ba36'
  says: the pool stores one signer key
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0xb48090fb1565bf264982f36a59ed8618f5d5ba36'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: no1271
  selector: '0x7ac940038125796a7819652136c3f16db9b5568c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271-legacy
  selector: '0x7ac940038125796a7819652136c3f16db9b5568c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - what
- id: setter
  selector: '0x7ac940038125796a7819652136c3f16db9b5568c'
  fn: setSigner(address)
  says: the code has a setSigner function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-guard
  call: '0x7ac940038125796a7819652136c3f16db9b5568c'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: BAL#401
  says: 'setSigner is restricted: an unpermitted caller is refused with Balancer''s authentication error'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7ac940038125796a7819652136c3f16db9b5568c'
  fn: getOwner()(address)
  is: '0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b'
  says: the pool's owner is the Balancer-style delegate-owner, so the vault's authorizer decides who may call its
    restricted functions
  for:
  - evidence-2
- id: authorizer
  call: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  fn: getAuthorizer()(address)
  is: '0xca19ed3182e6e591207e959de633a14825cc123c'
  says: the vault's authorizer at the block
  for:
  - evidence-2
- id: vault
  call: '0x7ac940038125796a7819652136c3f16db9b5568c'
  fn: getVault()(address)
  is: '0xd315a9c38ec871068fec378e4ce78af528c76293'
  says: the pool belongs to the Balancer-style vault 0xd315…8293
  for:
  - what
- id: paused
  call: '0x7ac940038125796a7819652136c3f16db9b5568c'
  fn: getPausedState()(bool,uint256,uint256)
  is:
  - false
  - 1798880843
  - 1806656843
  says: the pool is not paused at the block
  for:
  - what
- id: role-empty
  call: '0xca19ed3182e6e591207e959de633a14825cc123c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x85d82d433d0e9d47d771c9c6fa4b039af74d0a1fa86721b2a849e10b4d3d9e78'
  is: 0
  says: no account holds the pool's setSigner action role (getActionId(0x6c19e783))
  for:
  - action
  - justification
- id: role-admin
  call: '0xca19ed3182e6e591207e959de633a14825cc123c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x85d82d433d0e9d47d771c9c6fa4b039af74d0a1fa86721b2a849e10b4d3d9e78'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the setSigner role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: admin-member
  call: '0xca19ed3182e6e591207e959de633a14825cc123c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xd6ff6abb93ef058a474769f0d05c7fef440920f8'
  says: DEFAULT_ADMIN_ROLE is held by a Safe
  for:
  - action
  - justification
- id: admin-safe-threshold
  call: '0xd6ff6abb93ef058a474769f0d05c7fef440920f8'
  fn: getThreshold()(uint256)
  is: 4
  says: the admin Safe is a live 4-signature multisig
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7ac94003, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: no account holds the setSigner role today; it should say the authorizer''s admin
    Safe must first grant it, then set a new signer; action: should be filled, e.g. ''Grant the setSigner role and
    set a new signer key before the current signer''s account takes code'' (the card was edited after this answer)'
- who: reader-55, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Balancer-style pool in vault 0xd315 (bytecode): swaps fill only at prices signed by
    one stored key (an account without code), checked by ECDSA alone with no ERC-1271 selector; setSigner replaces
    it, gated by the vault''s authorizer. Re-rated from LOW to INFORMATIONAL PQ-17. The refuter objected that no
    account holds the setSigner role at the block and that the action was empty; the reader added the authorizer
    reads (no member; its admin role is a 4-of-n Safe), rewrote the justification, filled the action (grant the
    permission, then set a new signer) and dropped the question they answer. Candidate on bytecode evidence, with
    open questions on the signer key''s holder and the pool''s holders.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: ecrecover with all gas and no ERC-1271, signer() an EOA, setSigner gated (BAL#401); its action id 0x85d8\u2026 has no role member, admin role held by a 4-of Safe"
  claims: "28ae6da0c67a82c4c0c0d5f11599a5863da34f76a0326d44fd3896e674c69a1a"
related: []
---

## What happens

This pool fills swaps at prices signed by one stored key, checked with ECDSA only. The signer has no code and the pool is not paused. If that account takes real code, signed swaps stop until a new signer is set; an EIP-7702 delegation keeps working.

## Evidence

- The [pool's code](https://etherscan.io/address/0x7ac940038125796a7819652136c3f16db9b5568c#code) recovers signatures with the ECDSA precompile and reads one stored signer.
- Its [setSigner](https://etherscan.io/address/0x7ac940038125796a7819652136c3f16db9b5568c#code) function replaces the signer; the vault's authorizer decides who may call it.

## Reviewer notes

### Mechanism

Unverified code, judged from bytecode and a decompiler's reading. The pool is registered in the Balancer-style vault 0xd315…8293 (getVault, getPoolId), not Balancer's main vault. It carries an EIP-712 swap struct type hash and an allowlist type hash, and calls the ecrecover precompile (address 1) forwarding all remaining gas. signer() returns 0xb480…ba36, an account with no code and nonce 0. setSigner (0x6c19e783) is guarded like Balancer's authenticated functions: getOwner() is the delegate-owner 0xBA1B…, so that vault's authorizer 0xCA19… decides through canPerform; an unpermitted caller gets BAL#401.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: a contract-signature path for a signer with code: neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS opcode before STATICCALL), so EIP-8151's price change does not break it by itself.
- Ruled out: a signature another party relies on later: a signed quote is only used at once in the swap that carries it, so the signer migrating voids nothing already acted on.
- Ruled out: a party that can call setSigner today: the authorizer's role for the pool's setSigner action id has no member at the block, and its admin role (DEFAULT_ADMIN_ROLE) is held by a Safe, which must grant it first (raised by the refuter; checks role-empty, role-admin, admin-member).

### Questions

- Who holds the signer key 0xb48090fb1565bf264982f36a59ed8618f5d5ba36 (the pool's team or a quoting service), and does the allowlist for joins (enabled) use the same signer?
- Whose money is in the pool: the vault holds 21,037 WBTC base units and 6,184,999 USDT base units for it, and who holds its 100 pool tokens is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: setSigner is Balancer-authorizer-gated (check setter-guard, BAL#401 on an unpermitted caller); no account holds the role today, but the admin Safe can grant it, as this card already documents. Holds.
