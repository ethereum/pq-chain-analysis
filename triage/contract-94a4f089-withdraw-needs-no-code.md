---
id: contract-94a4f089-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then the game's payout functions refuse it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0x94a4f08916c16459c3b03120bea79ce34fa23ff5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x94a4f08916c16459c3b03120bea79ce34fa23ff5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 141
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
  bytecode: "0x94a4f08916c16459c3b03120bea79ce34fa23ff5"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE) in four places"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x94a4f08916c16459c3b03120bea79ce34fa23ff5"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - evidence-1
- id: payout-selectors
  bytecode: "0x94a4f08916c16459c3b03120bea79ce34fa23ff5"
  has: "84b64ccb"
  says: "the dispatcher pushes the selector 0x84b64ccb, one of the two payout functions"
  for:
  - what
  - evidence-1
- id: caller-given-code
  call: "0x94a4f08916c16459c3b03120bea79ce34fa23ff5"
  data: "0x84b64ccb"
  from: "0xd4efa43c91cc12ad99f9d2246e1d881522a8fcba"
  override:
    "0xd4efa43c91cc12ad99f9d2246e1d881522a8fcba":
      code: "0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032"
  reverts_with: "sorry humans only"
  says: "the payout function reverts when the caller's account carries a Safe's code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-7702-code
  call: "0x94a4f08916c16459c3b03120bea79ce34fa23ff5"
  data: "0x84b64ccb"
  from: "0xd4efa43c91cc12ad99f9d2246e1d881522a8fcba"
  override:
    "0xd4efa43c91cc12ad99f9d2246e1d881522a8fcba":
      code: "0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b"
  reverts_with: "sorry humans only"
  says: "the payout function reverts when the caller's account carries an EIP-7702 designator"
  for:
  - what
  - evidence-2
  - justification
- id: caller-code
  code: "0xd4efa43c91cc12ad99f9d2246e1d881522a8fcba"
  is: "empty"
  says: "the calling account has no code today"
  for:
  - evidence-2
- id: caller-nonce
  nonce: "0xd4efa43c91cc12ad99f9d2246e1d881522a8fcba"
  is: 11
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
  note: "tools/verify_card.py, another model, from --prepare: The gates and the override replays hold on the node: with code both payout selectors revert with the file's reason. The decompiled payout to the caller's recorded address and the absence of any observed successful payout stay as the open question."
  claims: "3863415e890e65b8ef6e46fdd435766b436fa1025b5c1c2b9efc33c1559a7ddb"
related: []
---

## What happens

This unverified game records each player's payout against the player's own address and pays it through two functions that refuse a caller with code. A player whose account moves to code can no longer take out what the game owes it, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x94a4f08916c16459c3b03120bea79ce34fa23ff5#code) reads the caller's code size in four places and carries the revert reason "sorry humans only".
- [This player](https://etherscan.io/address/0xd4efa43c91cc12ad99f9d2246e1d881522a8fcba) called the game's payout functions while it ran; with a Safe's code or an EIP-7702 designator on the same account, the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is an unverified FoMo3D-derived game (pIDxAddr_, plyr_, getLevel, setGameStatus); it was read from its decompilation. Its two payout functions (selectors 0x84b64ccb and 0xb8c8bcb0) require the caller's code size to be zero and revert with "sorry humans only" otherwise, then transfer the recorded balance to the address the game stores for the caller (the decompiled transfers read the recipient and the amount from the player's record). The buy path splits the incoming ETH to two fixed fee addresses. The gate reads the caller's own code size (CALLER, EXTCODESIZE), never ORIGIN. The other ETH exits pay the fixed address 0xfcc4accc352135262c307058caa41e8bea7e5eed, or, through selector 0xd79be9d8, a recipient only the fixed account 0x73035afdd4b27640b00f50e83e7f908e476e794e can name (any other caller reverts with "you cannot do it!"); none pays a player. An account that adopts code under EIP-8298 keeps it for good, so what the game owes the player stays here; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: the payout function 0x84b64ccb from 0xd4efa43c91cc12ad99f9d2246e1d881522a8fcba (no code, 11 transactions) reverts without a reason; with a Safe proxy's code from 0x690f0581ececcf8389c223170778cd9d029606f2 or the 0xef0100 designator for 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b placed on the same account, it reverts with "sorry humans only". Five more accounts that called the game behave the same.

### Questions

- Which accounts hold a payable balance here, and whether the payout functions can still succeed for anyone, are not established: every payout call observed on chain (the game's own months) and every replay reverts before the transfer, so no successful payout is known.

### History

- 2026-12-20: read from its decompilation and filed from #3691's left-over holders.
- 2026-12-20: #3976: the payout paths read again from the runtime bytecode at block 26,664,000: the gate reads the caller's code size, and no other path pays a player; whether any payout can succeed stays open.
