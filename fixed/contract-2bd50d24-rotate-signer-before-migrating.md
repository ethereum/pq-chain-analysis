---
id: contract-2bd50d24-rotate-signer-before-migrating
format: 2
title: Rotate the checkout signer before the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Every checkout fails once the signer's account has real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2bd50d242553ab565457ce3d476bf34fe0d40736'
  code: bytecode
  code_url: https://etherscan.io/address/0x2bd50d242553ab565457ce3d476bf34fe0d40736#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb0b3db1fd16f5abda325163365c58c6d4bb89d7f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the checkout signer with setCheckoutSigner before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x2bd50d242553ab565457ce3d476bf34fe0d40736'
  fn: checkoutSigner()(address)
  is: '0xec227e814284e4fbb8da3219806385cb9aecb51f'
  says: the contract returns one checkout signer
  for:
  - evidence-1
  - evidence-3
  - what
- id: signer-slot
  storage: '0x2bd50d242553ab565457ce3d476bf34fe0d40736'
  slot: 2
  is: '0x000000000000000000000000ec227e814284e4fbb8da3219806385cb9aecb51f'
  says: the signer is a value in storage, not a constant or an immutable
  for:
  - action
  - evidence-1
  - evidence-3
  - what
- id: signer-eoa
  code: '0xec227e814284e4fbb8da3219806385cb9aecb51f'
  is: empty
  says: the signer's account holds no code today, so it signs as an EOA
  for:
  - evidence-3
  - what
- id: admin
  call: '0x2bd50d242553ab565457ce3d476bf34fe0d40736'
  fn: admin()(address)
  is: '0xb0b3db1fd16f5abda325163365c58c6d4bb89d7f'
  says: one admin address can call the signer setter
  for:
  - what
- id: setter
  selector: '0x2bd50d242553ab565457ce3d476bf34fe0d40736'
  fn: setCheckoutSigner(address)
  says: the code has a function that writes a new checkout signer
  for:
  - action
  - evidence-2
  - what
- id: only-admin
  call: '0x2bd50d242553ab565457ce3d476bf34fe0d40736'
  fn: setCheckoutSigner(address)
  args:
  - '0x2222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Only admin
  says: a sender that is not the admin is refused
  for:
  - evidence-2
  - what
- id: admin-sets
  call: '0x2bd50d242553ab565457ce3d476bf34fe0d40736'
  fn: setCheckoutSigner(address)()
  args:
  - '0x3333333333333333333333333333333333333333'
  from: '0xb0b3db1fd16f5abda325163365c58c6d4bb89d7f'
  is: 0x
  says: the admin can install a new signer, so the key can be rotated
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0x2bd50d242553ab565457ce3d476bf34fe0d40736'
  has: 60015afa
  says: the signature recovery forwards all gas to the ecrecover precompile
  for:
  - what
- id: compare
  bytecode: '0x2bd50d242553ab565457ce3d476bf34fe0d40736'
  has: 5b6002546001600160a01b03908116911603610a0e57
  says: after the recovery the code loads slot 2, masks it to an address and jumps to the revert at 0xa0e unless
    it equals the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2bd50d242553ab565457ce3d476bf34fe0d40736'
  has: 1626ba7e
  absent: true
  says: 'no ERC-1271 call: a signer account with real code is not asked another way'
  for:
  - justification
  - what
- id: sig-rejected
  call: '0x2bd50d242553ab565457ce3d476bf34fe0d40736'
  data: '0xb9044a89000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005150000000000000000000000000000000000000000000000000000000007fffffff0000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid authorization
  says: the real state rejects a well-formed checkout whose signature is not the stored signer's
  for:
  - what
- id: sig-accepted
  call: '0x2bd50d242553ab565457ce3d476bf34fe0d40736'
  data: '0xb9044a89000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005150000000000000000000000000000000000000000000000000000000007fffffff0000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Token payment failed
  override:
    '0x2bd50d242553ab565457ce3d476bf34fe0d40736':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000c67a4e0d9a35a3db5a41518add66dd4b144ec5b8'
  says: with slot 2 set to the address this signature recovers to, the same call passes the signer check and fails
    later at the token payment
  for:
  - evidence-1
  - what
- id: no-pause
  bytecode: '0x2bd50d242553ab565457ce3d476bf34fe0d40736'
  has: 5c975abb
  absent: true
  says: no paused() selector in the dispatcher, so no pause function closes the checkout path
  for:
  - notes
- id: other-entry
  call: '0x2bd50d242553ab565457ce3d476bf34fe0d40736'
  data: '0x59d10fe50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Authorized checkout required
  says: the second checkout-shaped entry reverts for everyone, so it is no unsigned alternative
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2bd50d24, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The checkout recovers a signature and compares it with the checkout signer in storage slot 2, which
    the admin alone replaces with setCheckoutSigner (admin 0xb0b3db..., nonce 4); the signer 0xec227e... has no
    code and nonce 0. INFORMATIONAL, PQ-17: nothing fails unless that signer''s account takes real code, and the
    admin can replace it first. Candidate: the code is unverified and the card rests on bytecode and calls; the
    traced calls are configuration, so no checkout is on record. Refuter agreed, re-running the refused/accepted
    pair and the setter.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The code recovers the checkout signature and requires it to equal the stored signer; setCheckoutSigner replaces it and reverts Only admin for anyone else, and the admin and signer are accounts without code. PQ-17 and INFORMATIONAL fit; the card is a candidate from unverified code and says no checkout is on record."
  claims: "a8a9597d6591ac6c5073c760285c9fd425c0aaf434e3c46cd7df5f8dacb7d9f5"
related: []
---

## What happens

A checkout's signature must recover to the checkout signer the contract stores; only the admin can replace that signer, with setCheckoutSigner. If the signer's account takes real code, recovery returns nothing and all checkouts fail until a new signer is set; an EIP-7702 delegation still works.

## Evidence

- [Code](https://etherscan.io/address/0x2bd50d242553ab565457ce3d476bf34fe0d40736#code) recovers the checkout signature with ECDSA and requires it to equal the stored signer.
- [Code](https://etherscan.io/address/0x2bd50d242553ab565457ce3d476bf34fe0d40736#code) has setCheckoutSigner, which replaces that signer and reverts 'Only admin' for any other sender.
- [0xEc227e814284e4fbB8DA3219806385cB9AeCB51F](https://etherscan.io/address/0xec227e814284e4fbb8da3219806385cb9aecb51f) is the stored signer; it holds no code today.

## Reviewer notes

### Mechanism

The code is unverified, so every fact here is read from its runtime code and from calls at the block. The dispatcher sends 0xb9044a89 to the checkout path: it builds an EIP-712 digest over the buyer (msg.sender), the creator, the token, the amount, the hashes of its two byte arguments, the referrer, the fee, the nonce and the expiration, calls ECDSA.recover, then loads storage slot 2, masks it to an address, subtracts the recovered address from it and jumps to the 'Invalid authorization' revert when the result is not zero. checkoutSigner() returns slot 2 (0xEc227e814284e4fbB8DA3219806385cB9AeCB51F) and setCheckoutSigner(address) is its only writer: it requires msg.sender == admin() (slot 0) and a nonzero address. The recovery forwards all gas to precompile 0x01 and the code has no ERC-1271 call, so a signer account with real code has no other way to be asked; the change makes ecrecover return nothing for it, and every checkout then reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the runtime code, so a signer account with real code is not asked another way.
- Ruled out: a fixed gas amount: the recovery forwards all gas (PUSH1 1, GAS, STATICCALL), so the change costs it gas but does not cap it, and nothing is dead today.
- Ruled out: a closed path: the checkout signer is set, the dispatcher has no paused() selector, and the admin is a live account that has sent 4 transactions.
- Ruled out: something that breaks with nobody migrating: the signer is an EOA with no code and has never sent a transaction, so today's recovery still returns it; nothing here fails on activation day.
- Ruled out: a signature another party already holds and acted on: the buyer submits the signer's signature in the same call that uses it, so this is the notice, not the rechecked-voucher case.
- Ruled out: the other checkout-shaped entry 0x59d10fe5: it reverts for every caller with 'Authorized checkout required', so it is no unsigned alternative.
- Ruled out: a payee's own signature: the recovered address is compared with the stored checkout signer, not with the buyer or the creator.
- Ruled out: state at the block: the signer is set, and the calls the dossier traced (changeAdmin twice and the accepted-token setter) are configuration; no checkout is among them.
- Ruled out: copies: the code has one address, so no other deployment shares this state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
