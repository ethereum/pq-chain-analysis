---
id: ovista-09c5c4f8-signed-shortcut-lost
format: 2
title: OVISTA pool token holders lose permit once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39'
  name: OVISTA
  code: bytecode
  code_url: https://etherscan.io/address/0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39#code
  copies: 5
  family: fcd9d69e63e0b3c6096092fa0f2734b3
  upgradeable: 'no'
value:
  usd: 7
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: executed
checks:
- id: permit-sel
  selector: '0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: approve-sel
  selector: '0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - notes
- id: permit-ok
  call: '0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39'
  data: '0xd505accf00000000000000000000000046c1b14b58839a2bb72caa22b984aded7299f3a1000000000000000000000000d600b85dda4d7828a08beae8d2c4a3e8264ca5c60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c08f0563d46e677742a4b3368cef2b45dada1074a9c971ce46221e7e63e729db748e5de53ec9c2dc17d30e938290fdcb9ffd9e066d4bac6ea64f039a6b2a8673b'
  is: ''
  says: 'a permit whose signature recovers the holder named in the call succeeds: the signed path is live and the
    signer is compared with the holder'
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permit-bad
  call: '0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0xD600b85Dda4d7828a08BeAe8D2c4a3e8264cA5c6'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'OpenVista: INVALID_SIGNATURE'
  says: a signature that does not recover the holder is refused
  for:
  - evidence-1
  - what
  - whose
- id: permit-router-only
  call: '0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'OpenVistaPair: FORBIDDEN'
  says: permit refuses any spender other than the router, for everyone
  for:
  - evidence-1
- id: approve-ok
  call: '0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39'
  data: '0x095ea7b3000000000000000000000000d600b85dda4d7828a08beae8d2c4a3e8264ca5c60000000000000000000000000000000000000000000000000000000000000001'
  from: '0x46c1B14b58839A2bB72Caa22b984AdEd7299F3A1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a holder approves the router by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: no-3000
  bytecode: '0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39'
  has: 610bb8
  absent: true
  says: 'no 3,000-gas constant appears in the code: the recovery call forwards the caller''s remaining gas'
  for:
  - notes
- id: supply
  call: '0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39'
  fn: totalSupply()(uint256)
  is: 316227766016837933
  says: 'the token has minted supply at this address: it is in use here'
  for:
  - notes
- id: reserves
  call: '0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 1958801552373017
  - 51051623825217837299
  - 1733827103
  says: the pool's reserves still carry the timestamp 1733827103
  for:
  - evidence-3
  - what
- id: creation
  call: '0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39'
  fn: creation_time()(uint256)
  is: 1733827103
  says: the token was created at 1733827103 (2024-12-10), the same time the reserves show
  for:
  - notes
- id: name-fn
  call: '0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39'
  fn: name()(string)
  is: OVISTA
  says: the token's name, from the chain
  for:
  - name
- id: router
  call: '0x93ea19b40e2724fa003fefef2ab8e7a75080951c'
  fn: router()(address)
  is: '0xD600b85Dda4d7828a08BeAe8D2c4a3e8264cA5c6'
  says: the stored address the permit flow asks names 0xd600b85dda4d7828a08beae8d2c4a3e8264ca5c6 as the router it
    serves
  for:
  - notes
- id: factory-pairs
  call: '0x93ea19b40e2724fa003fefef2ab8e7a75080951c'
  fn: allPairsLength()(uint256)
  is: 5
  says: the factory has created five pairs, the five addresses of this code family
  for:
  - notes
- id: holder
  call: '0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7fe1bE11e5b290dF7aEdDe5F2E5918b1e36c3138'
  is: 316227766016836933
  says: the token's creator address holds almost the whole supply
  for:
  - notes
- id: swap-creation
  logs: '0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39'
  topic: '0xd78ad95fa46c994b6551d0da85fc275fe613ce37657fb8d5e3d130840159d822'
  from: 21371557
  to: 21371557
  count: 7
  says: the pool's creation block holds its seven swaps
  for:
  - evidence-3
  - what
- id: sync-creation
  logs: '0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39'
  topic: '0x1c411e9a96e071241c2f21f7726b17ae89e3cab4c78be50e062b03a9fffbbad1'
  from: 21371557
  to: 21371557
  count: 8
  says: the pool's creation block holds its eight syncs
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-09c5c4f8, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: the pool traded in the block it was created - it emitted 7 Swap events and 8 Sync
    events in block 21371557 (sender the router, recipient the LP holder), and the last sync''s reserves equal today''s;
    the reserves timestamp shows only that nothing updated them after that block, so ''no swap, mint, burn or sync
    has updated them since it was created'' is false. The card should say the pool traded in its creation block
    and its reserves have not changed since that block. (the card was edited after this answer)'
- who: reader-48, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OpenVista pair (one of a factory''s five identical pairs): permit recovers the signer with ECDSA,
    requires it to equal the holder named in the call, and only ever approves the factory''s router, while a direct
    approve call keeps working; a holder whose account takes real code loses only the signed path. INFORMATIONAL
    PQ-19 notice, not LOW. Reader correction per the refuter: evidence-3''s ''no swap since creation'' was false
    — the pool traded in its creation block (seven swaps, eight syncs, block 21371557) and its reserves are unchanged
    since; the checks now show it. Executed evidence at the block (a real permit succeeds, a non-matching one reverts,
    a non-router spender reverts). The four sibling pairs are the factory''s other pairs; the site''s lookup shows
    them this family card. Refuter''s objection resolved; no other corrections.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: permit recovers and compares with the holder argument with no ERC-1271 path, approve works directly, and the traded-at-creation statement is backed by the creation-block swap and sync counts"
  claims: "44847b40c615520751f0015b984736e2bf96444a5f84f455e97809160826def8"
related: []
---

## What happens

The OVISTA pool token's pool has not traded since December 2024; a holder can approve by signed permit or a direct call. Permit recovers the signer, requires it to equal the holder, and fails for a holder whose account takes real code; an EIP-7702 delegation keeps working.

## Evidence

- [Permit](https://etherscan.io/address/0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39#code) recovers the signer and refuses a signature that does not recover the holder; only the pool's router can be the spender.
- [Approve](https://etherscan.io/address/0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39#code) called directly sets the caller's allowance for the pool's router without a signature.
- The [pool](https://etherscan.io/address/0x09c5c4f8ea42e826b0d2befb5a9ae4c81322ff39) still carries its creation timestamp in its reserves: the pool traded in its creation block and nothing has updated them since.

## Reviewer notes

### Mechanism

permit requires block.timestamp <= deadline (revert 'OpenVista: EXPIRED'). It asks the OpenVista factory stored at slot 1 for its router and requires the spender argument to equal the router it returns (revert 'OpenVistaPair: FORBIDDEN'). It builds the EIP-712 digest for the standard permit typehash over the holder, the router, the amount, the holder's stored nonce and the deadline, with the cached domain separator at slot 4 (name 'OVISTA', version '1', chain 1, this address), recovers the signer with a static recovery call that forwards all remaining gas, and requires the recovered address to equal the holder argument (revert 'OpenVista: INVALID_SIGNATURE'). The signature is checked in the same call that sets the allowance; it is never stored or re-checked later. approve sets the caller's allowance directly; the same router-only spender gate applies to it, and the router is the only mover of the token (transfer and transferFrom refuse anyone else). The code holds one recovery call, reached only from permit; neither isValidSignature selector appears in it, and no 3,000-gas constant appears in the code. State at the block: the reserves still carry the creation timestamp; the pool traded in its creation block and nothing has updated them since; the supply sits with the token's creator; no calls in the 90 days. Four more addresses run the same code (the factory's other pairs); this card is this address's own.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: An ERC-1271 path for holders with code: neither the final nor the legacy isValidSignature selector appears in the code, and permit only compares the recovered address with the holder named in the call.
- Ruled out: Another signed path: the code holds exactly one recovery call, reached only from permit; no other function takes (v, r, s).
- Ruled out: A re-checked signature: permit checks the signature in the same call that sets the allowance; no party holds a signature this contract checks later.
- Ruled out: An unused implementation or retired copy: this address is one of the five pairs the OpenVista factory created (allPairs(0..4)), with minted supply and a pool that holds ETH; the four others run the same code (same code hash at the block) and are their own rows, not judged here.
- Ruled out: A stored key that could be replaced: the signer is always the holder named in the call; nothing in the permit flow compares against a stored key, and no proxy or upgrade path points here.
- Ruled out: A fixed-gas recovery: the recovery call forwards the caller's remaining gas; the 3,000-gas constant (0x610bb8) appears nowhere in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
