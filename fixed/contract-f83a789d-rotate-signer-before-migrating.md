---
id: contract-f83a789d-rotate-signer-before-migrating
format: 2
title: Migration contract stops if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop only if the signer moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf83a789d591964f491895fab433f137aed742f50'
  code: bytecode
  code_url: https://etherscan.io/address/0xf83a789d591964f491895fab433f137aed742f50#code
  copies: 1
  admin: '0x4e433f32e739f5dbb5f2e6955460e08a627815e3'
value:
  usd: 38
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer's account takes real code, if it ever does.
evidence_level: bytecode
checks:
- id: migrate
  selector: '0xf83a789d591964f491895fab433f137aed742f50'
  fn: migrate(bytes,uint256,uint256)
  says: the contract has a migrate function
  for:
  - what
- id: migrate-tx
  tx: '0xf112b7f8dd481d3ba7131115310112645e0d9cf98e6960befa467f3fe579d972'
  to: '0xf83a789d591964f491895fab433f137aed742f50'
  ok: true
  says: a call to the contract succeeded in block 20,409,026
  for:
  - evidence-2
  - what
- id: tokento
  call: '0xf83a789d591964f491895fab433f137aed742f50'
  fn: tokenTo()(address)
  is: '0x7DAc25b1A665e1c70F25F1fC37d88C99274984ed'
  says: the token it pays is stored in the contract
  for:
  - what
- id: signer
  call: '0xf83a789d591964f491895fab433f137aed742f50'
  fn: signer()(address)
  is: '0x55a294A080786191A9230FADcc84Cca4ee2526fB'
  says: the stored signer is an address
  for:
  - evidence-1
  - justification
  - what
- id: slot1
  storage: '0xf83a789d591964f491895fab433f137aed742f50'
  slot: 1
  is: '0x00000000000000000000000055a294a080786191a9230fadcc84cca4ee2526fb'
  says: slot 1 holds the signer and a zero pause flag
  for:
  - evidence-1
- id: ecdsa
  bytecode: '0xf83a789d591964f491895fab433f137aed742f50'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes the Ethereum signed-message prefix, the form recovered with ECDSA
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xf83a789d591964f491895fab433f137aed742f50'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call selector
  for:
  - what
- id: owner
  call: '0xf83a789d591964f491895fab433f137aed742f50'
  fn: owner()(address)
  is: '0x4e433F32E739f5DBB5F2e6955460e08A627815E3'
  says: the owner is an address
  for:
  - what
- id: setter-owner
  call: '0xf83a789d591964f491895fab433f137aed742f50'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x4e433F32E739f5DBB5F2e6955460e08A627815E3'
  is: ''
  says: the owner can call setSigner
  for:
  - action
  - justification
  - what
- id: setter-others
  call: '0xf83a789d591964f491895fab433f137aed742f50'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other caller is refused
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f83a789d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token migration contract (read from the bytecode and a decompile): it trusts one stored
    signer (no ERC-1271); the owner replaces it with setSigner first. A migration notice (PQ-17), re-rated from
    the old LOW to INFORMATIONAL; a candidate. whose stays empty. The refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: migrate checks an ECDSA signature against the slot-1 signer (signer, slot1, ecdsa ok); no ERC-1271 path; owner-only setSigner replaces it"
  claims: "ba3891ee84daf50b1f811f32fe3f9a90ef965beed5f1cfc94215a59789cff45d"
related: []
---

## What happens

This contract sends a new token to callers of migrate who bring a signature from its stored signer. The signature is checked with ECDSA only, so a signer whose account takes real code stops counting; an EIP-7702 delegation still works. The owner can replace the signer with setSigner.

## Evidence

- [Contract code](https://etherscan.io/address/0xf83a789d591964f491895fab433f137aed742f50#code) (unverified) checks migrate's signature with ECDSA against the signer in slot 1.
- [A migrate call](https://etherscan.io/tx/0xf112b7f8dd481d3ba7131115310112645e0d9cf98e6960befa467f3fe579d972) succeeded in block 20,409,026, its latest known use.

## Reviewer notes

### Mechanism

Read from the bytecode and a decompiler's output, not verified source. migrate(bytes,uint256,uint256) requires the pause flag (slot 1, byte 20) to be off and the caller not to have migrated before (mapping at slot 4), then hashes the caller and the other arguments, prefixes it with the Ethereum signed-message header, recovers the signer with ECDSA (the precompile gets all gas) and requires a non-zero result equal to the address in slot 1. It then reads the caller's balance of tokenFrom (slot 2) and sends tokenTo (slot 3) with transfer. setSigner(address) writes slot 1 and is owner-only (slot 0). The owner also has withdrawETH and a token withdrawal. No ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the bytecode has no isValidSignature selector.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all gas, so no fixed-gas finding.
- Ruled out: a direct call that does the same act without a signature: migrate is the only path that pays callers; the owner's withdrawals do not migrate anyone.
- Ruled out: key state: the signer is an account that has never sent a transaction, so it is presumed live; the owner is a live account (157 transactions).

### Questions

- Who holds the signer key is not shown by the chain or the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
