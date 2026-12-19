---
id: contract-3ca2b22e-rotate-signer-before-migrating
format: 2
title: Signed trades stop if this contract's signer account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061'
  code: bytecode
  code_url: https://etherscan.io/address/0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with SetSigner before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061'
  has: 600180546000865292850180855282905260ff891693850193909352606084018790526080840186905293506001600160a01b03169160a0016020604051602081039080840390855afa
  says: the signature routine loads storage slot 1 and calls the ecrecover precompile (address 1) with all remaining
    gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061'
  has: 5b505050602060405103516001600160a01b0316146119a35760405162461bcd60e51b815260206004820152600c60248201526b3bb937b7339039b4b3b732b960a11b
  says: the recovered address must equal the key from slot 1, else the call reverts with 'wrong signer'
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061'
  slot: '0x1'
  is: '0x0000000000000000000000006ed1eeabad02bfc88d02fea41da537a4043855d1'
  says: the signer key at the block is 0x6ed1...55d1
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x6ed1eeabad02bfc88d02fea41da537a4043855d1'
  is: empty
  says: the signer's account has no code yet
  for:
  - what
- id: setsigner
  bytecode: '0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061'
  has: 5b6000546001600160a01b031633146112de5760405162461bcd60e51b815260040161043b9061232e565b600180546001600160a01b0319166001600160a01b0392909216919091179055
  says: SetSigner requires the caller to be the address in slot 0 and writes the new key into slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner-sel
  selector: '0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061'
  fn: SetSigner(address)
  says: the code dispatches SetSigner(address)
  for:
  - action
  - evidence-2
- id: owner
  storage: '0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061'
  slot: '0x0'
  is: '0x000000000000000000000000d302bc9b107819e95bca4272572481db274e769d'
  says: the owner at the block is 0xd302...769d
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-code
  code: '0xd302bc9b107819e95bca4272572481db274e769d'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xd302bc9b107819e95bca4272572481db274e769d'
  is: 130
  says: the owner has sent 130 transactions
  for:
  - evidence-2
  - justification
- id: active
  storage: '0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061'
  slot: '0xf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the running flag in slot 15 is set
  for:
  - what
- id: active-guard
  bytecode: '0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061'
  has: 5b600f54879060ff16610cdf57604051
  says: the signed order function first requires the flag in slot 15
  for:
  - what
- id: orders
  storage: '0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: one order is recorded
  for:
  - what
- id: order-maker
  storage: '0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061'
  slot: '0x175b7a638427703f0dbe7bb9bbf987a2551717b34e79f33b5b1008d1fa01db9'
  is: '0x0000000000000000000000009066865719eae11eb18eab94da787eaeda0a4911'
  says: order 0 belongs to 0x9066...4911, not the owner
  for:
  - whose
- id: order-amount
  storage: '0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061'
  slot: '0x175b7a638427703f0dbe7bb9bbf987a2551717b34e79f33b5b1008d1fa01dba'
  is: '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: order 0 holds 1e18 internal units
  for:
  - what
  - whose
- id: scale
  storage: '0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061'
  slot: '0x3'
  is: '0x000000000000000000000000000000000000000000000000000000e8d4a51000'
  says: internal units are 1e12 per token unit, so the order is 1e6 USDT units, 1 USDT
  for:
  - what
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061'
  is: 1000000
  says: the contract holds 1 USDT
  for:
  - what
  - whose
- id: no1271
  bytecode: '0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061'
  has: 1626ba7e
  absent: true
  says: the code does not hold the ERC-1271 selector
  for:
  - notes
- id: no1271-shifted
  bytecode: '0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061'
  has: 0b135d3f
  absent: true
  says: nor its shifted form
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3ca2b22e, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): two trading functions accept
    a call only with an ECDSA signature from the key in slot 1 (no code, no ERC-1271 path, 300-second quotes); the
    owner in slot 0, a live account, replaces it with SetSigner. Holds 1 USDT in one open order of a maker other
    than the owner; makers and the owner have paths that need no signature. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: both trading functions compare the ECDSA-recovered address with the key in slot 1 (no ERC-1271 path), and the live owner replaces it with SetSigner. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "ca04869eb423087dc823e39b257386fab6e7a1777dc6e84bbdd24cc8107e9fa1"
related: []
---

## What happens

Its two trading functions need an ECDSA signature from one key kept in storage, which the owner can replace. If that key's account moves to real code, those trades stop until the owner sets a new key; an EIP-7702 delegation keeps working. It is running and holds 1 USDT in one open order.

## Evidence

- The [code](https://etherscan.io/address/0x3ca2b22e25800e00ef47d1bf96ad5d433e8f7061#code) recovers the signer and reverts with 'wrong signer' unless it is the key held in storage.
- SetSigner, open only to the [owner](https://etherscan.io/address/0xd302bc9b107819e95bca4272572481db274e769d), an account without code that has sent 130 transactions, replaces that key.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selectors 0x448cc0ac and 0xa14e13d6 first require the flag in slot 15 (set at the block), then call a shared routine that hashes an Ethereum signed message (prefix, the address in slot 8 and call arguments), loads slot 1 and calls the ecrecover precompile with all remaining gas; the result must equal slot 1, else the call reverts with 'wrong signer'. SetSigner (0xbb10aee7) requires the caller to be slot 0 ('Only owner allowed') and writes slot 1. Slot 0 holds 0xd302...769d, an account without code (130 transactions); slot 1 holds 0x6ed1...55d1, an account without code that has sent no transaction. The order array (slot 11) has one order, maker 0x9066...4911 (not the owner), amount 1e18 in units of 1e12, i.e. 1 USDT, which is exactly the contract's USDT balance; the position array (slot 12) is empty.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x0b135d3f appears in the code; the only other staticcall is a balanceOf in the owner's withdrawal.
- Ruled out: a fixed gas amount: the precompile call passes GAS, all remaining gas, so nothing breaks under the change with nobody migrating.
- Ruled out: path closed: the flag in slot 15 is set and the owner is an account without code, so the signed path is open and the key can still be replaced.
- Ruled out: direct paths: order creation (0x8e4a208d), order changes by the maker (0xd69c347b), a timed refund of positions (0x4bf3c25f) and the owner's stop-and-withdraw (0xac0cdb70) take no signature; they are why the impact is liveness.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
