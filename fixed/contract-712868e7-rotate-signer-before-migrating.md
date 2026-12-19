---
id: contract-712868e7-rotate-signer-before-migrating
format: 2
title: Token claims stop if the claim signer's key moves to real code unrotated
status: candidate
severity: INFORMATIONAL
justification: Apart from tight gas limits, claims stop if the signer key takes real code; the admin can rotate
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x712868e72caa0c37596113c999fb4d83bcb6fec2'
  code: bytecode
  code_url: https://etherscan.io/address/0x712868e72caa0c37596113c999fb4d83bcb6fec2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xce1bafe8ae5db122ce4078284258fbb4e42ccc36'
value:
  usd: 2085
  basis: held
activity:
  txs_90d: 46
impact: liveness
action: Replace the claim signer with setAuthorizedSigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x712868e72caa0c37596113c999fb4d83bcb6fec2'
  fn: authorizedSigner()(address)
  is: '0x11597d82521d904dce549dc9c52fc14d5b806784'
  says: the stored claim signer at the block
  for:
  - evidence-1
  - evidence-2
  - what
- id: signer-code
  code: '0x11597d82521d904dce549dc9c52fc14d5b806784'
  is: empty
  says: the signer's account has no code at the block, so it signs today
  for:
  - justification
- id: recover
  bytecode: '0x712868e72caa0c37596113c999fb4d83bcb6fec2'
  has: 805260015afa
  says: the claim recovers its signature with a STATICCALL to the ecrecover precompile, address 1, passing all gas
  for:
  - evidence-1
  - what
- id: forged
  call: '0x712868e72caa0c37596113c999fb4d83bcb6fec2'
  data: '0x5703250b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c8a66aee8fdb16cff9a68766e79bdd4de354bb7000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000c26fbd00000000000000000000000000000000000000000000000000139a8dbf2c8a75000000000000000000000000000000000000000000000000000000000000004142d2807d1a36cca781cf4984bf66d9c9c362363af0b33dfef6a5263750a89bc511027bea030daff97bf5a9aa957e9adf01731b22f1dbd08ee7ccd7e00e29046a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc8a66aee8fdb16cff9a68766e79bdd4de354bb70'
  reverts_with: INVALID_SIGNATURE
  says: a claim with a fresh id and a far deadline, whose signature recovers to another address, is refused as not
    signed by the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: tx1
  tx: '0x5a5b1cc4c05dd1f1a6dd971a3ebc9203947441d0b9cbdf8bf85077f798b1d851'
  to: '0x712868e72caa0c37596113c999fb4d83bcb6fec2'
  ok: true
  says: a real claim on 2026-11-08 paid USDT and WETH to its caller
  for:
  - evidence-2
  - what
- id: rp-code
  replay: '0x5a5b1cc4c05dd1f1a6dd971a3ebc9203947441d0b9cbdf8bf85077f798b1d851'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer, the same claim reverts
  for:
  - justification
  - what
- id: rp-8151
  replay: '0x5a5b1cc4c05dd1f1a6dd971a3ebc9203947441d0b9cbdf8bf85077f798b1d851'
  run: eip8151
  ok: false
  says: 'under EIP-8151 alone, signer unchanged, this claim runs out of gas at its sender''s limit: the separate
    gas-limit issue'
  for:
  - justification
- id: paused
  call: '0x712868e72caa0c37596113c999fb4d83bcb6fec2'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: admin-slot
  storage: '0x712868e72caa0c37596113c999fb4d83bcb6fec2'
  slot: 0
  is: '0x000000000000000000000000ce1bafe8ae5db122ce4078284258fbb4e42ccc36'
  says: the admin stored in slot 0, which setAuthorizedSigner checks
  for:
  - evidence-3
- id: admin-code
  code: '0xce1bafe8ae5db122ce4078284258fbb4e42ccc36'
  is: empty
  says: the admin is a plain account
  for:
  - action
  - evidence-3
  - justification
- id: admin-nonce
  nonce: '0xce1bafe8ae5db122ce4078284258fbb4e42ccc36'
  min: 70
  says: the admin has sent transactions, so its key is in use
  for:
  - evidence-3
- id: rotate-admin
  call: '0x712868e72caa0c37596113c999fb4d83bcb6fec2'
  data: '0xd279b0ca000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xce1bafe8ae5db122ce4078284258fbb4e42ccc36'
  is: 0x
  says: the admin can call setAuthorizedSigner to install a new signer key at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rotate-other
  call: '0x712868e72caa0c37596113c999fb4d83bcb6fec2'
  data: '0xd279b0ca000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x11597d82521d904dce549dc9c52fc14d5b806784'
  reverts_with: NOT_ADMIN
  says: any caller but the admin, the signer included, is refused
  for:
  - action
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-712868e7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself: the real claim replayed under EIP-8151 alone fails out of gas at its sender''s
    limit, so the card is not only a notice; a rated finding (a sender''s gas limit, LOW) is missing; justification:
    ''claims work until the signer key''s account takes real code'' is false at the sender''s gas limit, per the
    eip8151 replay (the card was edited after this answer)'
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified claim contract: claims recover one stored signer key, which the admin can replace
    with setAuthorizedSigner. INFORMATIONAL PQ-17 notice. Refuter objected that claims already break under EIP-8151
    at the sender''s gas limit: that is the separate card contract-712868e7-sender-gas-limits; reader corrected
    the justification and text so this card covers only the signer key moving to real code, with the eip8151 replay
    cited.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: authorizedSigner, the forged-claim INVALID_SIGNATURE revert and setAuthorizedSigner (ok from the live admin, NOT_ADMIN from the signer) settle it; slot 1 held the same signer at the 2026-11-08 claim."
  claims: "639d513d39cd0b5c0e76e86eddcc9504424719044572640236c6d09ba8122d5f"
related: []
---

## What happens

This contract pays listed tokens to a caller who presents a claim signed by one stored signer key, recovered with ecrecover. If that key's account takes real code, claims are refused until the admin sets a new key; a key with an EIP-7702 delegation still recovers.

## Evidence

- The [runtime code](https://etherscan.io/address/0x712868e72caa0c37596113c999fb4d83bcb6fec2#code) recovers the claim signature with ecrecover and refuses any signer but the stored one.
- [A real claim on 2026-11-08](https://etherscan.io/tx/0x5a5b1cc4c05dd1f1a6dd971a3ebc9203947441d0b9cbdf8bf85077f798b1d851) was paid on the stored signer's signature.
- The [admin](https://etherscan.io/address/0xce1bafe8ae5db122ce4078284258fbb4e42ccc36), a plain account, can replace the signer with setAuthorizedSigner; other callers are refused.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompilation. The claim function (selector 0x5703250b) requires that the contract is not paused, the caller is the beneficiary, the deadline has not passed and the claim id is unused; it recovers the signature with a STATICCALL to address 1 that passes GAS, compares the result with authorizedSigner (storage slot 1) and reverts INVALID_SIGNATURE otherwise, then marks the claim used and transfers the listed tokens to the caller. setAuthorizedSigner (0xd279b0ca) requires the caller to be the admin in slot 0 (NOT_ADMIN otherwise) and a nonzero key, and writes slot 1. setAdmin (0x704b6c02) lets the admin hand over the role. At block 26,438,999 the signer 0x11597d82521d904dce549dc9c52fc14d5b806784 has no code and has sent no transaction; the admin 0xce1bafe8ae5db122ce4078284258fbb4e42ccc36 has no code and nonce 70, so it is live. A call of setAuthorizedSigner from the admin succeeds at the block; from the signer it reverts NOT_ADMIN.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the only comparison after the recovery is with the stored address, and a claim not signed by it reverts INVALID_SIGNATURE.
- Ruled out: a signed claim checked later on chain by another party: the claimant submits the signature itself and receives the tokens in the same call, so this is a notice, not a rated finding.
- Ruled out: a direct path for claimants: none without a signature; the admin can still move the tokens out with sweepToken and sweepNative, which are admin-only.
- Ruled out: breaks with nobody migrating: the replay of 0x5a5b1cc4 runs out of gas under EIP-8151 alone, signer key unchanged, at its sender's 149,882 gas limit (and also with the signer delegated); that is the separate rated card contract-712868e7-sender-gas-limits on this address, not this notice, which covers only the signer key moving to real code. The recovery forwards all gas, so no gas amount is fixed in code.
- Ruled out: path closed: the contract is not paused, the signer is set and claims were paid until 2026-11-15.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
