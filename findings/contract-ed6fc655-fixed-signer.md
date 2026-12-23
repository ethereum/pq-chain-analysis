---
id: contract-ed6fc655-fixed-signer
format: 2
title: Inheritance registry's fixed signing key must not move to real code
status: candidate
severity: INFORMATIONAL
justification: Signed creates stop if the key's account takes real code; the live admin can still record plans directly.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed6fc6556f1cea5b919f74d1094929a69579e92c'
  code: bytecode
  code_url: https://etherscan.io/address/0xed6fc6556f1cea5b919f74d1094929a69579e92c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x550773f298fded56a51814871b7c142a17769166'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signing key's account free of real code, or record plans through the admin import or a new registry.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xed6fc6556f1cea5b919f74d1094929a69579e92c'
  has: 60015afa
  says: the code calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL) with all remaining gas
  for:
  - evidence-1
  - what
- id: const
  bytecode: '0xed6fc6556f1cea5b919f74d1094929a69579e92c'
  has: 7355c8972df5453bf474a09bba0e6f5789c8ed61a7
  says: the signing key is pushed as a 20-byte constant of the runtime code, not read from storage
  for:
  - action
  - evidence-1
  - justification
  - what
- id: getter
  call: '0xed6fc6556f1cea5b919f74d1094929a69579e92c'
  data: '0x907b30bf'
  is: '0x00000000000000000000000055c8972df5453bf474a09bba0e6f5789c8ed61a7'
  says: the contract reports 0x55c8…61a7 as its signing key
  for:
  - action
  - justification
  - what
- id: revert
  bytecode: '0xed6fc6556f1cea5b919f74d1094929a69579e92c'
  has: 496e76616c6964206170706c69636174696f6e207369676e6174757265
  says: the code has the revert text 'Invalid application signature'
  for:
  - evidence-1
  - justification
  - what
- id: testator
  bytecode: '0xed6fc6556f1cea5b919f74d1094929a69579e92c'
  has: 4e6f7420617574686f72697a65643a205465737461746f722072657175697265
  says: 'the code has the revert text ''Not authorized: Testator required'''
  for:
  - what
- id: no1271
  bytecode: '0xed6fc6556f1cea5b919f74d1094929a69579e92c'
  has: 631626ba7e
  absent: true
  says: the code never pushes the ERC-1271 selector, so it asks no signer contract
  for:
  - what
- id: keycode
  code: '0x55c8972df5453bf474a09bba0e6f5789c8ed61a7'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - evidence-2
- id: keynonce
  nonce: '0x55c8972df5453bf474a09bba0e6f5789c8ed61a7'
  is: 0
  says: the signing key's account has sent no transaction
  for:
  - evidence-2
- id: paused
  call: '0xed6fc6556f1cea5b919f74d1094929a69579e92c'
  fn: contractPaused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-2
- id: admin
  storage: '0xed6fc6556f1cea5b919f74d1094929a69579e92c'
  slot: '0xf'
  is: '0x000000000000000000000000550773f298fded56a51814871b7c142a17769166'
  says: slot 15 holds the admin 0x5507…9166 with the pause flag clear
  for:
  - notes
- id: admin-gate
  bytecode: '0xed6fc6556f1cea5b919f74d1094929a69579e92c'
  has: 600f5416331461345556
  says: selector 0x85b0d78c (at 0x15c4) requires CALLER to equal the admin in slot 15, with no other guard before
    its loop
  for:
  - justification
  - what
- id: admin-writes
  bytecode: '0xed6fc6556f1cea5b919f74d1094929a69579e92c'
  has: 60008281526003602052604090206001600160a01b03
  says: in that admin loop (0x167c) each supplied plan is written into the plan mapping at slot 3, the same one
    the signed create function writes
  for:
  - justification
  - what
- id: admin-import-ok
  call: '0xed6fc6556f1cea5b919f74d1094929a69579e92c'
  from: '0x550773f298fded56a51814871b7c142a17769166'
  data: '0x85b0d78c000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the admin can call the import function without any signature (an empty batch succeeds)
  for:
  - action
  - justification
  - what
- id: admin-import-gated
  call: '0xed6fc6556f1cea5b919f74d1094929a69579e92c'
  from: '0x55c8972df5453bf474a09bba0e6f5789c8ed61a7'
  data: '0x85b0d78c000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'Not authorized: Admin required'
  says: any other caller is refused by the import function
  for:
  - what
- id: admin-live
  nonce: '0x550773f298fded56a51814871b7c142a17769166'
  is: 505
  says: 'the admin has sent 505 transactions: a live key'
  for:
  - action
  - justification
  - what
- id: admin-nocode
  code: '0x550773f298fded56a51814871b7c142a17769166'
  is: empty
  says: the admin is an EOA
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ed6fc655, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''a new deployment is needed'' is false; admin-only 0x85b0d78c (admin 0x5507...9166,
    live EOA) writes plans into the same mapping without any signature, so the card should say the admin can still
    record plans after the key''s account takes code; direct-path: the act of recording a plan stays open to the
    team through the admin import function; action should mention it beside a new deployment (the card was edited
    after this answer)'
- who: reader-178, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified inheritance registry: its create function needs the testator as sender and a signature
    from a key written into the code (0x55c8...61a7, no code, nonce 0), so moved to fixed-signer; no ERC-1271 path.
    PQ-17 INFORMATIONAL, unfixed third-party: testators submit the key''s signature and cannot make it vouch, and
    only a new deployment replaces the key (the owner''s 2026-12-19 ruling). Corrections by the reader on the refuter''s
    objections: the live admin (505 transactions) can still record plans through the admin-only import 0x85b0d78c,
    which writes the same plan mapping without a signature (checks admin-gate, admin-writes, admin-import-ok, admin-import-gated);
    justification, What happens and action now name it, and its question is dropped. The reader also set unfixed
    third-party, which the author left out.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constant signer 0x55c8\u202661a7 in code (const, getter), testator-only sender and no ERC-1271 (testator, no1271) back unfixed third-party; admin import is an admin path, not the users' signed create"
  claims: "8eeff68609be6670eff3cf080c87139358ab966c351777709ae363bf094e475f"
related: []
---

## What happens

This registry records inheritance plans. Its create function needs the testator as sender and a signature from one key written into its code. If that key's account takes real code, signed creates fail and the key cannot change; the admin can still import plans. An EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0xed6fc6556f1cea5b919f74d1094929a69579e92c#code) compares the recovered signer with the constant 0x55c8…61a7, else reverts "Invalid application signature".
- The [signing key 0x55c8…61a7](https://etherscan.io/address/0x55c8972df5453bf474a09bba0e6f5789c8ed61a7) has no code and has sent no transaction; the contract is not paused.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. Selector 0x92d8dc61 takes a plan struct and a signature. It takes the reentrancy lock, requires the pause flag (bit 160 of slot 15) clear, requires the struct's deadline above block.timestamp, and requires the sender (resolved through the mapping at slot 8) to equal the struct's testator field, else 'Not authorized: Testator required'. It builds an EIP-712 digest of the struct with the testator's nonce (mapping at slot 17), recovers the signer with OpenZeppelin's tryRecover (STATICCALL to precompile 1 with all remaining gas), and compares the result with the PUSH20 constant 0x55c8972df5453bf474a09bba0e6f5789c8ed61a7; a mismatch reverts 'Invalid application signature'. Selector 0x907b30bf returns the same constant. The constant is in the runtime code, and the address is not a proxy, so no function can replace the key; a new deployment is the only change. Admin (slot 15, 0x5507…9166, an account with 505 transactions) can pause, unpause and hand over admin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the ERC-1271 selector 0x1626ba7e is absent from the code, and the disassembly has one STATICCALL (the precompile) and no CALL.
- Ruled out: a fixed gas amount: the precompile is called with GAS, all remaining gas, so nothing fails under the change with nobody migrating.
- Ruled out: a stored or settable signer (the row's old root issue): the key is a PUSH20 constant at both its uses, not a storage read; updateVerifier(address,uint256) sets a different role, the verifier of submitVerification.
- Ruled out: a key already with code: 0x55c8…61a7 has empty code and nonce 0 at the block.
- Ruled out: holdings: the disassembly has no CALL, so the contract sends no ETH or tokens; it holds 0 ETH.

### Questions

- Who holds the signing key 0x55c8…61a7? The code names it the application signature, but no check shows that the team (admin 0x5507…9166) holds it.
- Is the registry in use: when did a create call last succeed? Only event logs show it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
