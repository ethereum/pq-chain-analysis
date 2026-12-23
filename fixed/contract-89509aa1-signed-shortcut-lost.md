---
id: contract-89509aa1-signed-shortcut-lost
format: 2
title: ZURRENCY holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d'
  code: bytecode
  code_url: https://etherscan.io/address/0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Use approve from the account itself, not permit, for any holder account that will take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d'
  fn: name()(string)
  is: ZURRENCY
  says: the token names itself ZURRENCY on chain
  for:
  - what
- id: supply
  call: '0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d'
  fn: totalSupply()(uint256)
  is: '20193000000000000000000'
  says: 20,193 tokens (18 decimals) are held by holders
  for:
  - whose
- id: permit-sel
  selector: '0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - action
- id: ecrecover
  bytecode: '0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d'
  has: '6000600182868686'
  says: the permit path pushes precompile 0x01 (ecrecover) as the call target
  for:
  - evidence-1
  - what
- id: ec-gas
  bytecode: '0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d'
  has: 602081039080840390855afa
  says: the ecrecover call passes all remaining gas (GAS STATICCALL), not a constant
  for:
  - notes
- id: compare
  bytecode: '0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d'
  has: 8873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared for equality with the owner argument of permit
  for:
  - evidence-1
  - what
- id: bad-sig
  bytecode: '0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d'
  has: 494e56414c49445f5045524d49545f5349474e4154555245
  says: a failed comparison reverts with INVALID_PERMIT_SIGNATURE
  for:
  - evidence-1
- id: deadline
  bytecode: '0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d'
  has: 5045524d49545f444541444c494e455f45585049524544
  says: the only time guard is the signed deadline (PERMIT_DEADLINE_EXPIRED)
  for:
  - what
- id: permit-store
  bytecode: '0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d'
  has: '600460008373'
  says: permit writes the allowance mapping (slot 4) for the recovered owner
  for:
  - justification
  - what
  - whose
- id: approve-caller
  bytecode: '0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d'
  has: '6004600033'
  says: approve writes the same allowance mapping (slot 4) keyed by the caller
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner with code through ERC-1271
  for:
  - evidence-1
  - what
- id: no-owner
  selector: '0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: no-upgrade
  selector: '0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - what
- id: no-pause
  selector: '0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d'
  fn: paused()
  absent: true
  says: the code has no pause flag
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-89509aa1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Card check said unproven: the second evidence bullet called a transaction a permit call without
    a check of its selector. Reader dropped that bullet and its check. Permit uses plain ecrecover against the owner,
    approve is the twin, no pause or owner: live. PQ-19 candidate on bytecode.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the signer, requires it to equal owner with no ERC-1271 (ecrecover, compare, no-1271); approve writes the same allowance for CALLER; live: no pause/owner/upgrade"
  claims: "aa024bd8d46a32f9f2a79ed030d779847dff98a208b5805cfa4488aa9f216f49"
related: []
---

## What happens

The ZURRENCY token lets a holder set an allowance by a signed permit, checked with ECDSA against the named owner. Permit is live: the code has no pause, owner or upgrade. Once a holder's account takes real code, its permits fail; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- The [contract's code](https://etherscan.io/address/0x89509aa1d14a8e1e5364ec4c3b041213bcdbe08d#code) recovers the permit signer and reverts unless it equals the owner; there is no ERC-1271 branch.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode at the block (7,124 bytes, keccak matches the scaffold's code hash). permit (selector 0xd505accf) checks deadline >= block.timestamp (PERMIT_DEADLINE_EXPIRED), increments the per-owner nonce, builds the EIP-712 digest, and STATICCALLs precompile 0x01 with all remaining gas (offset 0xd11 pushes 0x01, 0xd45-0xd46 GAS STATICCALL). At 0xd64-0xdca it requires the recovered address to be non-zero and equal to the owner argument, else reverts INVALID_PERMIT_SIGNATURE, then writes allowance[recovered][spender] (0xe0c-0xe8a) and emits Approval. approve (0x095ea7b3) writes allowance[CALLER][spender] to the same mapping (0x3f1-0x46f) and emits the same event. Guards on the signed path: deadline and nonce, both signed data; no pause flag, owner or upgrade function exists, so the path is live and nothing can close it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: a proxy or implementation-only address: the code has no DELEGATECALL, it holds its own supply.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
