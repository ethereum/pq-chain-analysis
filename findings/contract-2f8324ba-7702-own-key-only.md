---
id: contract-2f8324ba-7702-own-key-only
format: 2
title: Smart account's own signatures stop counting if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the holder gives this account real code; until then its EIP-7702 delegation keeps
  working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f8324ba3d7bd95327be2708bdd0aa8aa5d690a0'
  code: decompiled
  code_url: code/0x24ff0d29ffa54257829902ea9e66b9bf1519d72ed19cf46b352e4748006c741d.sol
  copies: 2
  family: '0x02a6b93932471145b10a11698f530d7833322f48f17c057f6135c2e55a6bdadc'
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the USDT out, before giving this account real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x2f8324ba3d7bd95327be2708bdd0aa8aa5d690a0'
  is: delegation
  target: '0xd1c44e466b70002ac54fb727ed7cbe8f92c782f1'
  says: the account holds an EIP-7702 delegation to this logic
  for:
  - action
  - justification
  - what
  - whose
- id: self-compare
  bytecode: '0xd1c44e466b70002ac54fb727ed7cbe8f92c782f1'
  has: 6001600160a01b03163014
  says: the recovered address is masked and compared with the account's own address (AND ADDRESS EQ)
  for:
  - evidence-1
  - justification
  - what
- id: self-call
  bytecode: '0xd1c44e466b70002ac54fb727ed7cbe8f92c782f1'
  has: '303314'
  says: plain execute checks that the caller is the account itself (ADDRESS CALLER EQ), else a supported EntryPoint
  for:
  - what
- id: invalid-sig
  bytecode: '0xd1c44e466b70002ac54fb727ed7cbe8f92c782f1'
  has: 638baa579f
  says: the signed execute reverts with InvalidSignature() when the comparison fails
  for:
  - evidence-1
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f8324ba3d7bd95327be2708bdd0aa8aa5d690a0'
  is: '3849276'
  says: the account holds about 3.85 USDT
  for:
  - action
  - what
  - whose
- id: tx
  tx: '0x4251cfff3068d2523f08dc0aa094da6e1c97932629f3620f7657e5f0e648ff4c'
  to: '0x2f8324ba3d7bd95327be2708bdd0aa8aa5d690a0'
  ok: true
  says: a relayer called the account's signed execute and it succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f8324ba, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-7702 account whose unverified delegate accepts only its own key (signed execute, validateUserOp
    and isValidSignature recover and compare with ADDRESS); nothing breaks while it stays delegated, and if it took
    this code as real code its 3.85 USDT would be locked: migration notice, INFORMATIONAL (PQ-20), down from the
    study''s LOW. Bytecode evidence, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegation, self-compare, InvalidSignature revert and USDT balance re-read; node shows the cited tx sent by relayer 0xc557 with a 65-byte signature and two USDT Transfers out of the account."
  claims: "d5c9180aa6126f1d9ef06eb8df07d378e1df0d9ea1e642c1b8c360a5fcb177ba"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegated code compares the recovered signer with its own address and reverts when they differ. All 6 checks re-ran ok on the node at block 26,438,999."
  claims: "e168417f095e8cd6f2dbe0418568d6a80c81f7e53bee56f63ef5e7e4564b8c04"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "4c61e0dffeed7deb7d4b41285349babf5829db2d4e86cbf741b1b22de3a5b875"
related: []
---

## What happens

This account's delegated logic acts only for its own key: a signature that recovers to its address, or a call it sends itself. If the account takes this logic as real code, those signatures stop counting and its USDT is locked; the delegation keeps working.

## Evidence

- The [delegated code](https://etherscan.io/address/0xd1c44e466b70002ac54fb727ed7cbe8f92c782f1#code) compares the recovered signer with its own address and reverts when they differ.
- [A relayed batch](https://etherscan.io/tx/0x4251cfff3068d2523f08dc0aa094da6e1c97932629f3620f7657e5f0e648ff4c) carried the account's signature and moved USDT out of it.

## Reviewer notes

### Mechanism

The address holds an EIP-7702 delegation to 0xd1c4...82f1 (unverified; it names itself Hermes.Delegate.v1.0.0). Its signature routine (bytecode 0x0fb5-0x0ff9) takes a 65- or 64-byte signature, calls the ecrecover precompile with all remaining gas (0x1762: PUSH1 01 GAS STATICCALL) and returns recovered == ADDRESS (0x0ff3: AND ADDRESS EQ). Three paths use it: validateUserOp (only from the EntryPoint 0x4337084d...f108, callData must call execute), execute in the ERC-7821 mode with opData (anyone may relay; it takes a nonce from the manager 0x3f7d...4536 via useNonce, hashes EIP-712 typed data and reverts with InvalidSignature() 0x8baa579f when the routine fails), and isValidSignature. Plain execute without opData needs msg.sender == address(this) or a supported EntryPoint (0x0a01-0x0a4f). The code has no SSTORE opcode, so no other key can be stored, and no EXTCODESIZE, so no ERC-1271 path for a signer. Once the account has real code, EIP-8151 makes the recovery return nothing for it and EIP-3607 stops it sending transactions, so what it holds can no longer move.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: a fixed gas amount: the only call to the precompile forwards all remaining gas (PUSH1 01 GAS STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a second key or ERC-1271 path: the disassembly has no SSTORE and no EXTCODESIZE; the manager is called only for useNonce().
- Ruled out: other accounts delegating to the same code (the family counts 3 addresses): each holder's card is its own; this card covers this account only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
