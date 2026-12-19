---
id: contract-3567e2a6-rotate-signer-before-migrating
format: 2
title: Signed round opening stops if a future validator's account takes real code
status: candidate
severity: INFORMATIONAL
justification: A shortcut that stops only if a future validator takes real code; makers are named and open rounds
  without it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  code: bytecode
  code_url: https://etherscan.io/address/0x3567e2a6e161f3623307aa4e59ceab6deff6291f#code
  copies: 3
  family: 6a08b911d0ec48183762b19b9258ac86
  upgradeable: 'no'
  admin: '0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set only a validator whose account has no real code, and replace it with setValidator before that account
  moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  has: 60019060a0016020604051602081039080840390855afa
  says: the runtime code holds a STATICCALL to address 1 that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  has: 600f549091506001600160a01b0316612a49612a0d836040517f19457468657265756d205369676e6564204d6573736167653a0a3332000000006020820152603c8101829052600090605c01604051602081830303815290604052805190602001209050919050565b86868080601f016020809104026020016040519081016040528093929190818152602001838380828437600092019190915250613c4392505050565b6001600160a01b031614612a9857
  says: the runtime code loads storage slot 15, builds an Ethereum signed-message hash, recovers it and branches
    on equality with slot 15
  for:
  - evidence-1
  - justification
  - what
- id: setmaker
  bytecode: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  has: 600d80546001600160a01b0319166001600160a01b038616179055600c859055612ac589898989610e2456
  says: after the match the runtime code writes an argument into slot 13 and another into slot 12, then jumps to
    the routine at 0x0e24
  for:
  - what
- id: unsetguard
  bytecode: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  has: 600f546000906001600160a01b031661291c5760405162461bcd60e51b815260206004820152601160248201527015985b1a59185d1bdc88139bdd0814d95d
  says: the runtime code reverts with Validator Not Set when storage slot 15 is zero
  for:
  - notes
- id: setval
  bytecode: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  has: 600e546001600160a01b03163314610c985760405162461bcd60e51b8152600401610a08906145f1565b600f80546001600160a01b0319166001600160a01b0392909216919091179055
  says: the runtime code requires the caller to equal storage slot 14 and then writes slot 15
  for:
  - action
- id: slot0f
  storage: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  slot: '0xf'
  is: '0x0'
  says: storage slot 15 is zero
  for:
  - what
- id: validator0
  call: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  fn: validator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: validator() returns the zero address
  for:
  - evidence-2
  - what
- id: slot0c
  storage: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  slot: '0xc'
  is: '0x0'
  says: storage slot 12 is zero
  for:
  - what
- id: notset
  call: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  data: '0xe46831b400000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Validator Not Set
  says: a call to the signed function 0xe46831b4 reverts with Validator Not Set
  for:
  - what
- id: owner
  call: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  fn: owner()(address)
  is: '0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7'
  says: owner() returns 0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7
  for:
  - evidence-2
- id: ownerset
  call: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  data: '0x1327d3d8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7'
  is: 0x
  says: setValidator called from the owner contract does not revert
  for:
  - action
  - evidence-2
- id: teamkey
  call: '0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7'
  fn: teamKey()(address)
  is: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  says: the owner contract's teamKey() returns 0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7
  for:
  - notes
- id: teamset
  call: '0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7'
  data: '0xbee83f390000000000000000000000003567e2a6e161f3623307aa4e59ceab6deff6291f000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  is: 0x
  says: setValidator(vault, key) on the owner contract, called from its team key, does not revert
  for:
  - action
  - evidence-2
- id: teamonly
  call: '0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7'
  data: '0xbee83f390000000000000000000000003567e2a6e161f3623307aa4e59ceab6deff6291f000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Not teamKey
  says: the same call from another address reverts with Not teamKey
  for:
  - evidence-2
- id: teameoa
  code: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  is: empty
  says: 0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7 has no code
  for:
  - notes
- id: no1271
  selector: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector 0x1626ba7e is not in the runtime code
  for:
  - evidence-1
  - what
- id: no1271legacy
  selector: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy selector 0x20c13b0b is not in the runtime code
  for:
  - evidence-1
  - what
- id: maker
  storage: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  slot: '0xd'
  is: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  says: storage slot 13 holds 0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7
  for:
  - notes
- id: makerdirect
  call: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  data: '0x40777f07000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  is: '0x00000000000000000000000000000000000000000000000000000000114c3906'
  says: 0x40777f07 called from 0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7 returns without reverting
  for:
  - justification
  - what
- id: notmaker
  call: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  data: '0x40777f07000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: NotDesignatedMaker
  says: the same call from another address reverts with NotDesignatedMaker
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  is: 0
  says: the vault's USDC balance is zero
  for:
  - notes
- id: supply
  call: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  fn: totalSupply()(uint256)
  is: 125920775501380521
  says: totalSupply() returns 125920775501380521
  for:
  - notes
- id: setmakercode
  bytecode: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  has: 600e546001600160a01b0316331461272a5760405162461bcd60e51b8152600401610a08906145f1565b600d80546001600160a01b0319166001600160a01b03929092169190911790
  says: the runtime code requires the caller to equal storage slot 14 and then writes slot 13
  for:
  - what
- id: ownersetmaker
  call: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  data: '0xbc19a9e2000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7'
  is: 0x
  says: setMaker(address) called from the owner contract does not revert
  for:
  - what
- id: setmakerteam
  call: '0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7'
  data: '0x63fc4c9c0000000000000000000000003567e2a6e161f3623307aa4e59ceab6deff6291f000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  is: 0x
  says: setMaker(vault, maker) on the owner contract, called from its team key, does not revert
  for:
  - justification
  - what
- id: setmakerother
  call: '0x3567e2a6e161f3623307aa4e59ceab6deff6291f'
  data: '0xbc19a9e2000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  reverts_with: Not owner
  says: setMaker(address) called on the vault from the team key directly reverts with Not owner
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3567e2a6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: no validator is set, and the round needs no validator: the owner''s setMaker(address)
    (team key via 0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7) and the maker''s direct call 0x40777f07 do the same
    act; the card should say the signed path is a shortcut whose loss locks nothing; direct-path: the card omits
    that the same act stays open without any signature (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: signed round opening checks one stored validator
    key (unset today); the team key names a maker who opens rounds directly, so nothing locks. Refuter''s two objections
    (title; direct path) were fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "5d4db71835d028874979ba00f7f20d53b12201f6b1b030399916d22a6870b0d6"
related: []
---

## What happens

A stored validator key can sign, with ECDSA, a new maker and its round. None is set; no signed round has run. It is a shortcut: the team key names makers via the owner, and makers open rounds directly; its loss locks nothing. A validator with real code would not count; a 7702 delegation still does.

## Evidence

- [The vault's code](https://etherscan.io/address/0x3567e2a6e161f3623307aa4e59ceab6deff6291f#code) recovers the signer with ECDSA, compares it with the stored validator and asks no ERC-1271.
- validator() returns zero; the owner, [0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7](https://etherscan.io/address/0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7), sets it when its team key calls.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Function 0xe46831b4 (strikes, two values, a signed expiry, a maker address, a signature) first reverts with Validator Not Set while storage slot 15 (validator) is zero, then requires the signed expiry to exceed slot 12. It hashes the arguments with the vault's own address, wraps the hash as an Ethereum signed message, recovers it through the ecrecover precompile with all remaining gas, and requires the result to equal slot 15, else Validator Check Failed. On a match it writes the maker argument into slot 13 and the expiry into slot 12, then runs the same round-opening routine as 0x40777f07, which the designated maker (slot 13) calls directly. One key signs this path. It is a shortcut: setMaker(address) (0xbc19a9e2) writes slot 13 for the owner, the owner contract's setMaker(address,address) (0x63fc4c9c) forwards it when the team key calls, and the maker opens rounds with 0x40777f07 without any signature. setValidator (0x1327d3d8) requires the caller to be slot 14 (owner) and writes slot 15. The owner is the contract 0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7, whose setValidator(vault, key) runs at the block when called by its team key 0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7 (no code) and reverts Not teamKey for others, so one key can set or rotate the validator today. Slot 12 is written only on the signed path and is zero, so no signed round has completed. The vault holds no USDC; its share supply is about 0.126 tokens at epoch 24.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a validator with code: neither 0x1626ba7e nor the legacy 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a lock: the designated maker 0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7 opens a round by calling 0x40777f07 directly (succeeds from it at the block, NotDesignatedMaker from others), so a validator that migrates removes only the signed way to name a maker.
- Ruled out: the two other addresses running this code are not judged here; their state can differ.
- Ruled out: PQ-19 instead of PQ-17: the direct way to name a maker belongs to the team key through the owner contract, not to the validator key, whose holder is not known while it is unset; the code compares the recovery with a stored, replaceable key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
