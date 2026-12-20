---
id: contract-cc0e2a85-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then the game's withdraw refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 155
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their winnings before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4"
  has: "339150813b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - evidence-1
- id: withdraw-selector
  bytecode: "0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4"
  has: "3ccfd60b"
  says: "the dispatcher pushes the selector 0x3ccfd60b of withdraw"
  for:
  - what
  - evidence-1
- id: caller-given-code
  call: "0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4"
  data: "0x3ccfd60b"
  from: "0xfaafc1d09966860a1b543a6d05a27d194aa177c1"
  override:
    "0xfaafc1d09966860a1b543a6d05a27d194aa177c1":
      code: "0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032"
  reverts_with: "sorry humans only"
  says: "withdraw reverts when the caller's account carries a Safe's code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-7702-code
  call: "0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4"
  data: "0x3ccfd60b"
  from: "0xfaafc1d09966860a1b543a6d05a27d194aa177c1"
  override:
    "0xfaafc1d09966860a1b543a6d05a27d194aa177c1":
      code: "0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b"
  reverts_with: "sorry humans only"
  says: "withdraw reverts when the caller's account carries an EIP-7702 designator"
  for:
  - what
  - evidence-2
  - justification
- id: caller-without-code
  call: "0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4"
  data: "0x3ccfd60b"
  from: "0xfaafc1d09966860a1b543a6d05a27d194aa177c1"
  reverts_with: "withdraw value is zero!"
  says: "withdraw from the same codeless account runs past the gate and stops at the zero balance check"
  for:
  - what
  - evidence-2
- id: past-withdraw
  tx: "0xf4d7b1f2ce7f874cf3802214de900e13391e12bda85534a263b5e3a5e4875d28"
  to: "0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4"
  ok: true
  says: "a player's withdraw call succeeded while the game ran"
  for:
  - evidence-2
- id: caller-code
  code: "0xfaafc1d09966860a1b543a6d05a27d194aa177c1"
  is: "empty"
  says: "the calling account has no code today"
  for:
  - evidence-2
- id: caller-nonce
  nonce: "0xfaafc1d09966860a1b543a6d05a27d194aa177c1"
  is: 13
  says: "the calling account's key has sent transactions"
  for:
  - notes
sources:
- who: "skylenet:T-01a29273-0872-7687-bc3e-dd216a26b031, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29273-0872-7687-bc3e-dd216a26b031, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate, the selector and the replay pair hold on the node: with code the withdraw reverts with the file's reason, and the historical withdraw transaction shows a working payout path. The zero-balance question keeps the entry a candidate."
  claims: "d571e8aba6b4ab3be9a262d1c33b30e1cd6f96eb8c7fcc8e4030e6b05c2db438"
related: []
---

## What happens

This unverified FoMo3D-style game keeps its players' winnings and its round pot, and its withdraw function pays a player only when the caller has no code. A player whose account moves to code can no longer take out what the game holds for it, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4#code) reads the caller's code size and carries the revert reason "sorry humans only".
- [This player](https://etherscan.io/address/0xfaafc1d09966860a1b543a6d05a27d194aa177c1) called withdraw successfully while the game ran; from its codeless account today the call stops at the zero-balance check, and with code on the account it reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is an unverified FoMo3D-family game (getPlayerPredictMask, onWithdraw, buy and withdraw-for-contract entries); it was read from its decompilation. withdraw (selector 0x3ccfd60b) requires the caller's code size to be zero and reverts with "sorry humans only" otherwise, then transfers to the caller what its vault records (two transfers to msg.sender in the decompiled body). The contract's remaining balance is the game's pot. The gate reads the caller's own code size (CALLER, EXTCODESIZE, checked at 0x0fa6), never ORIGIN, and the transfer to the caller is at 0x12d6. The only other ETH exit pays the fixed address 0x09e797dd3e328716e20c81e49dde9f9bd42b4871, and only the account stored in slot 0x1a can trigger it; no other path pays a player. An account that adopts code under EIP-8298 keeps it for good, so what the game holds for the player stays here; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: withdraw from 0xfaafc1d09966860a1b543a6d05a27d194aa177c1 (no code, 13 transactions) reverts with "withdraw value is zero!"; with a Safe proxy's code from 0x690f0581ececcf8389c223170778cd9d029606f2 or the 0xef0100 designator for 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b placed on the same account, it reverts with "sorry humans only". A second player of the game behaves the same.

### Questions

- Which accounts, if any, hold a withdrawable balance here today is not established: every player probed stops at the zero-balance check, so the balance the contract holds may be pot that no vault claim reaches.

### History

- 2026-12-20: read from its decompilation and filed from #3691's left-over holders.
- 2026-12-20: #3976: the payout path read again from the runtime bytecode at block 26,664,000: the gate reads the caller's code size, and no other path pays a player; who holds a balance stays open.
