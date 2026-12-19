---
id: contract-1932c038-fixed-signer
format: 2
title: Signed orders stop if the fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code; the key is written into the code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1932c038eadbc883a885ffadc8adb8d2dfccd49f'
  code: bytecode
  code_url: https://etherscan.io/address/0x1932c038eadbc883a885ffadc8adb8d2dfccd49f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xafe3917e40b7eb4dca79b4bc6d0645e82203a56c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the signer key's account free of real code, or deploy a new contract with another signer before that
  key migrates.
evidence_level: bytecode
checks:
- id: const
  bytecode: '0x1932c038eadbc883a885ffadc8adb8d2dfccd49f'
  has: 7f000000000000000000000000302c486f2375a2695529e396a39372af579dafae8116911603
  says: the code compares a masked address with the constant signer and branches on the result
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x1932c038eadbc883a885ffadc8adb8d2dfccd49f'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: getter
  call: '0x1932c038eadbc883a885ffadc8adb8d2dfccd49f'
  data: '0x188d4d79'
  is: '0x000000000000000000000000302c486f2375a2695529e396a39372af579dafae'
  says: the contract reports the fixed signer address
  for:
  - justification
  - what
- id: signer-code
  code: '0x302c486f2375a2695529e396a39372af579dafae'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-1932c038, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty; should say: keep the signer key''s account free of code, or redeploy with another
    signer before migrating it (the card was edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract: accepts signatures only from 0x302c486f, an address fixed in its code (no
    setter), recovered with all gas, no ERC-1271 path. Re-rated from MEDIUM to INFORMATIONAL PQ-17. The refuter''s
    one objection is corrected: the action now says to keep the signer free of real code or redeploy with another
    signer first. The same signer is fixed in reader-20''s 0x39b271dc. Stays a candidate (bytecode only, with its
    questions).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode holds PUSH32 signer compare and ecrecover staticcall; getter 0x188d4d79 returns 0x302c\u2026dafae; signer has no code, nonce 0; balance 0, isBricked false"
  claims: "d21905bfe6ca3e61b98b303e1e253e4b6716e3005bd40660cd8290efe680d563"
related: []
---

## What happens

This contract checks ECDSA signatures and requires each to recover one signer address written into its code. If that signer's account takes real code, its signatures stop counting and the signed functions fail; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x1932c038eadbc883a885ffadc8adb8d2dfccd49f#code) compares the recovered address with the constant signer at four places and reverts otherwise.

## Reviewer notes

### Mechanism

Unverified code. The recovery helper (offset 12286) calls the ecrecover precompile with all remaining gas (PUSH1 01, GAS, STATICCALL at 12367) and returns the recovered address. At offsets 3580, 7659, 8343 and 11185 the code masks the result, compares it with PUSH32 0x302c486f2375a2695529e396a39372af579dafae and branches to a revert when they differ. The getter 0x188d4d79 returns the same address. No storage holds the signer, so no function replaces it; the contract is not a proxy. At the block the signer account has no code and has sent no transaction; the contract holds nothing and isBricked() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas for the recovery: the precompile call forwards GAS, not a constant.
- Ruled out: an ERC-1271 path for a signer with code: the four comparisons revert on mismatch with no call to the signer in between.
- Ruled out: a setter for the signer: it is a PUSH32 constant in the runtime code, and the address is not a proxy.

### Questions

- Who holds the signer key 0x302c486f2375a2695529e396a39372af579dafae and who runs this contract (unverified, no label)? Until that is known the action is left empty.
- Which functions use the signed path, and whether the owner can do the same without a signature, is not read from the bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
