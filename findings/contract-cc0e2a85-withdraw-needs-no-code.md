---
id: contract-cc0e2a85-withdraw-needs-no-code
format: 2
title: Players who move their account to code cannot withdraw from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then the game's withdraw refuses it.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 155
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Tell the five owed players to withdraw before they move their accounts to code; the code cannot change.
evidence_level: onchain
checks:
- id: gate
  bytecode: '0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4'
  has: 339150813b
  says: the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: '0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4'
  has: 736f7272792068756d616e73206f6e6c79
  says: the runtime code carries the revert reason sorry humans only
  for:
  - evidence-1
- id: withdraw-selector
  bytecode: '0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4'
  has: 3ccfd60b
  says: the dispatcher pushes the selector 0x3ccfd60b of withdraw
  for:
  - what
  - evidence-1
- id: player-safe
  call: '0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4'
  data: '0x3ccfd60b'
  reverts_with: sorry humans only
  from: '0x694ccab8fbe06350147fcd3f12d885e34f79ea85'
  override:
    '0x694ccab8fbe06350147fcd3f12d885e34f79ea85':
      code: '0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032'
  says: withdraw is refused when an owed player's account carries a Safe's code
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: player-7702
  call: '0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4'
  data: '0x3ccfd60b'
  reverts_with: sorry humans only
  from: '0x694ccab8fbe06350147fcd3f12d885e34f79ea85'
  override:
    '0x694ccab8fbe06350147fcd3f12d885e34f79ea85':
      code: '0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: withdraw is refused when the account carries an EIP-7702 designator
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owed-1
  call: '0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4'
  data: '0x3ccfd60b'
  is: 0x
  from: '0x694ccab8fbe06350147fcd3f12d885e34f79ea85'
  says: an owed player can withdraw at the block (0.0157 ETH on a fork)
  for:
  - what
  - evidence-2
  - whose
  - notes
- id: owed-2
  call: '0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4'
  data: '0x3ccfd60b'
  is: 0x
  from: '0xf8076f4d38b7a96ae42817402d49934c90dc66e1'
  says: an owed player can withdraw at the block (0.0101 ETH on a fork)
  for:
  - what
  - whose
  - notes
- id: owed-3
  call: '0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4'
  data: '0x3ccfd60b'
  is: 0x
  from: '0x008df3a0eba15a0a4549338926b5e53794299cdd'
  says: an owed player can withdraw at the block (0.0100 ETH on a fork)
  for:
  - what
  - whose
  - notes
- id: owed-4
  call: '0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4'
  data: '0x3ccfd60b'
  is: 0x
  from: '0xa11d2e987cdac5b2cf510f8c11f8c249d2f88c2d'
  says: an owed player can withdraw at the block (0.0082 ETH on a fork)
  for:
  - what
  - whose
  - notes
- id: owed-5
  call: '0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4'
  data: '0x3ccfd60b'
  is: 0x
  from: '0x93c327d0625fd8881ec5b7c9d7926cb4a96e3330'
  says: an owed player can withdraw at the block (0.0016 ETH on a fork)
  for:
  - what
  - whose
  - notes
- id: caller-without-code
  call: '0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4'
  data: '0x3ccfd60b'
  from: '0xfaafc1d09966860a1b543a6d05a27d194aa177c1'
  reverts_with: withdraw value is zero!
  says: withdraw from the same codeless account runs past the gate and stops at the zero balance check
  for:
  - what
  - evidence-2
- id: players
  storage: '0xed4aa5ab6aec77f617a150575ed2db816cd90307'
  slot: '0x4'
  is: '0xc'
  says: the player book counts from 1 and stands at 12, so it has 11 players
  for:
  - notes
- id: past-withdraw
  tx: '0xf4d7b1f2ce7f874cf3802214de900e13391e12bda85534a263b5e3a5e4875d28'
  to: '0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4'
  ok: true
  says: a player's withdraw call succeeded while the game ran
  for:
  - evidence-2
- id: player-code
  code: '0x694ccab8fbe06350147fcd3f12d885e34f79ea85'
  is: empty
  says: the owed player has no code today
  for:
  - evidence-2
  - notes
sources:
- who: skylenet:T-01a29273-0872-7687-bc3e-dd216a26b031, Claude
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: skylenet:T-01a29273-0872-7687-bc3e-dd216a26b031, Claude
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: The gate, the selector and the replay pair hold on the node: with code
    the withdraw reverts with the file''s reason, and the historical withdraw transaction shows a working payout path. The zero-balance
    question keeps the entry a candidate.'
  claims: d571e8aba6b4ab3be9a262d1c33b30e1cd6f96eb8c7fcc8e4030e6b05c2db438
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Five players' withdrawals pass at the block; with code on the account the same call reverts at the caller check, and no other function pays a player."
  claims: "b0fd362104d9e13b87f2100815dda9ab100168695b7f512e9ce6c1bb79bd5100"
related: []
---

## What happens

This game keeps its players' winnings, and its withdraw function pays a player only when the caller has no code. Five players can still withdraw 0.0456 ETH together. One whose account moves to code first can no longer take its winnings out, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0xcc0e2a85703f3e6e091dcb483a0e56746f6d70a4#code) reads the caller's code size and carries the revert reason "sorry humans only".
- [This player](https://etherscan.io/address/0x694ccab8fbe06350147fcd3f12d885e34f79ea85) can withdraw at the block; with a Safe's code or an EIP-7702 designator on the same account, the call is refused.

## Reviewer notes

### Mechanism

The code is an unverified FoMo3D-family game (getPlayerPredictMask, onWithdraw, buy and withdraw-for-contract entries); it was read from its decompilation. withdraw (selector 0x3ccfd60b) requires the caller's code size to be zero and reverts with "sorry humans only" otherwise, then transfers to the caller what its vault records (two transfers to msg.sender in the decompiled body). The player book is a second contract, 0xed4aa5ab6aec77f617a150575ed2db816cd90307; its buy and buy-from-winnings functions call the game, and the second refuses a caller with code too. What the five players cannot claim, 0.0533 ETH, is the open round's pot. The gate reads the caller's own code size (CALLER, EXTCODESIZE, checked at 0x0fa6), never ORIGIN, and the transfer to the caller is at 0x12d6. The only other ETH exit pays the fixed address 0x09e797dd3e328716e20c81e49dde9f9bd42b4871, and only the account stored in slot 0x1a can trigger it; no other path pays a player. An account that adopts code under EIP-8298 keeps it for good, so what the game holds for the player stays here; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- The player book registers players by number from 1; its counter (slot 4) stands at 12, so it has 11 players. All 11 were tested by calls at block 26,664,000: five withdrawals pass, six stop at "withdraw value is zero!".
- On a local fork the five were paid 0.01571215, 0.0101215, 0.01, 0.008215 and 0.00155405 ETH; 0.05331785 ETH stayed.
- One of the six, 0x53c218ee4b05f817fab41afd2c66fd92550a8888, carries an EIP-7702 designator today and is refused for it; with the designator removed it has nothing to withdraw.
- The game handles ETH only; withdraw makes no token call.

### History

- 2026-12-20: read from its decompilation and filed from #3691's left-over holders.
- 2026-12-20: #3976: the payout path read again from the runtime bytecode at block 26,664,000: the gate reads the caller's code size, and no other path pays a player; who holds a balance stays open.
- 2026-12-23: settled for #4809: counted the owed accounts from the player book. Five of its 11 players can still withdraw; the earlier note that every player stops at the zero-balance check rested on two of them.
- 2026-12-24: #5097: at 26,690,000, 5 accounts; at 26,699,774, the number refused is not established.
