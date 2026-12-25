---
id: contract-94a4f089-withdraw-needs-no-code
format: 2
title: Players who move their account to code cannot withdraw from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then the game's payout functions refuse it.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0x94a4f08916c16459c3b03120bea79ce34fa23ff5'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x94a4f08916c16459c3b03120bea79ce34fa23ff5#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 141
  whose: mixed
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Tell players not to move their accounts to code while the game owes them; a new deposit can reopen payouts, and the code is
  fixed.
evidence_level: onchain
checks:
- id: gate
  bytecode: '0x94a4f08916c16459c3b03120bea79ce34fa23ff5'
  has: 33803b
  says: the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE) in four places
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: '0x94a4f08916c16459c3b03120bea79ce34fa23ff5'
  has: 736f7272792068756d616e73206f6e6c79
  says: the runtime code carries the revert reason sorry humans only
  for:
  - evidence-1
- id: payout-selectors
  bytecode: '0x94a4f08916c16459c3b03120bea79ce34fa23ff5'
  has: 84b64ccb
  says: the dispatcher pushes the selector 0x84b64ccb, one of the two payout functions
  for:
  - what
  - evidence-1
- id: paid
  tx: '0x47373d3e895e73945f660d82aed8026418c206f5c62d9769cf568f63fcfb655f'
  to: '0x94a4f08916c16459c3b03120bea79ce34fa23ff5'
  ok: true
  says: the last payout that succeeded, in 2019
  for:
  - what
  - evidence-1
  - notes
- id: paid-real
  call: '0x94a4f08916c16459c3b03120bea79ce34fa23ff5'
  data: '0x84b64ccb'
  at: 8964957
  is: 0x
  from: '0x8322b8f838de4963d2a5d61dd4537c9c5ff6f370'
  says: the same call passes one block earlier
  for:
  - what
  - evidence-1
  - notes
- id: paid-safe
  call: '0x94a4f08916c16459c3b03120bea79ce34fa23ff5'
  data: '0x84b64ccb'
  at: 8964957
  reverts_with: sorry humans only
  from: '0x8322b8f838de4963d2a5d61dd4537c9c5ff6f370'
  override:
    '0x8322b8f838de4963d2a5d61dd4537c9c5ff6f370':
      code: '0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032'
  says: the same call is refused when the player's account carries a Safe's code
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: paid-7702
  call: '0x94a4f08916c16459c3b03120bea79ce34fa23ff5'
  data: '0x84b64ccb'
  at: 8964957
  reverts_with: sorry humans only
  from: '0x8322b8f838de4963d2a5d61dd4537c9c5ff6f370'
  override:
    '0x8322b8f838de4963d2a5d61dd4537c9c5ff6f370':
      code: '0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the same call is refused when the account carries an EIP-7702 designator
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: dry
  call: '0x94a4f08916c16459c3b03120bea79ce34fa23ff5'
  data: '0x84b64ccb'
  reverts: true
  from: '0x8322b8f838de4963d2a5d61dd4537c9c5ff6f370'
  says: 'at the block the same player gets nothing: the call reverts without a reason'
  for:
  - what
  - notes
- id: minimum
  call: '0x94a4f08916c16459c3b03120bea79ce34fa23ff5'
  data: '0x1064b656'
  is: '0x000000000000000000000000000000000000000000000000016345785d8a0000'
  says: a payout is at least 0.1 ETH, more than the 0.09 ETH the contract holds
  for:
  - what
  - notes
- id: running
  call: '0x94a4f08916c16459c3b03120bea79ce34fa23ff5'
  fn: activated_()(uint256)
  is: '1'
  says: the game is still switched on
  for:
  - what
  - action
  - notes
- id: players
  call: '0x94a4f08916c16459c3b03120bea79ce34fa23ff5'
  data: '0x55f884b7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000153'
  says: the next player number is 339, so the game has 338 players
  for:
  - notes
- id: operator
  call: '0x94a4f08916c16459c3b03120bea79ce34fa23ff5'
  data: '0xd79be9d80000000000000000000000000000000000000000000000000000000000015f830000000000000000000000003dc61512ba2a6a6cfe1c365c46221d55bea0bf7a'
  is: 0x
  from: '0x73035afdd4b27640b00f50e83e7f908e476e794e'
  says: the operator can still take what is left, to one fixed address
  for:
  - whose
  - notes
- id: player-code
  code: '0x8322b8f838de4963d2a5d61dd4537c9c5ff6f370'
  is: empty
  says: the player has no code today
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
  note: 'tools/verify_card.py, another model, from --prepare: The gates and the override replays hold on the node: with code both payout
    selectors revert with the file''s reason. The decompiled payout to the caller''s recorded address and the absence of any observed
    successful payout stay as the open question.'
  claims: 3863415e890e65b8ef6e46fdd435766b436fa1025b5c1c2b9efc33c1559a7ddb
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 2019 payout passes a block earlier and is refused once the caller has code; the 0.1 ETH minimum exceeds the balance, and the game is still on."
  claims: "882c3cd563ce27ab11b22cbbce4107505cfc3d8cd4affb2193dc66bb749ad3b0"
related: []
---

## What happens

This game pays players what it owes them only when the caller has no code. It holds 0.09 ETH, under its 0.1 ETH minimum payout, so nobody is paid now. It still takes deposits, and one reopens payouts. A player whose account has code by then is refused, and the code cannot change.

## Evidence

- The game made its [last payout](https://etherscan.io/tx/0x47373d3e895e73945f660d82aed8026418c206f5c62d9769cf568f63fcfb655f) in 2019 and has held less than its 0.1 ETH minimum since.
- For [that player](https://etherscan.io/address/0x8322b8f838de4963d2a5d61dd4537c9c5ff6f370), the same call one block earlier passes; with a Safe's code or an EIP-7702 designator on the account, it is refused with "sorry humans only".

## Reviewer notes

### Mechanism

The code is an unverified FoMo3D-derived game (pIDxAddr_, plyr_, getLevel, setGameStatus); it was read from its decompilation. Its two payout functions (selectors 0x84b64ccb and 0xb8c8bcb0) require the caller's code size to be zero and revert with "sorry humans only" otherwise, then transfer the recorded balance to the address the game stores for the caller (the decompiled transfers read the recipient and the amount from the player's record). The buy path splits the incoming ETH to two fixed fee addresses. The gate reads the caller's own code size (CALLER, EXTCODESIZE), never ORIGIN. The other ETH exits pay the fixed address 0xfcc4accc352135262c307058caa41e8bea7e5eed, or, through selector 0xd79be9d8, a recipient only the fixed account 0x73035afdd4b27640b00f50e83e7f908e476e794e can name (any other caller reverts with "you cannot do it!"); none pays a player. Buying (0x3b02e911) is open to anyone from 1 ETH; two fixed addresses get 1% each and the rest stays to pay players. An account that adopts code under EIP-8298 keeps it for good, so what the game owes the player stays here; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- All 338 registered players (numbers 1 to 338, from the game's own list) were tested with both payout functions at block 26,664,000, as calls. Nobody is paid at the contract's balance of 0.089987 ETH.
- The same calls with the contract's balance raised to 1,000,000 ETH pass for 262 of the 338, so the game owes them at least the minimum; the other 76 stop at "cannot to do it". The balance is the only thing that stops the 262.
- With 1.07 ETH in the contract, what one smallest purchase leaves, at least 11 of them are paid.
- On a local fork an unrelated account's purchase of 100 ETH succeeded and left 98 ETH in the game.
- XATU shows 4,128 successful calls of 0x84b64ccb and 1,015 of 0xb8c8bcb0, so the earlier note that no payout was ever seen was wrong.
- The game handles ETH only.

### History

- 2026-12-20: read from its decompilation and filed from #3691's left-over holders.
- 2026-12-20: #3976: the payout paths read again from the runtime bytecode at block 26,664,000: the gate reads the caller's code size, and no other path pays a player; whether any payout can succeed stays open.
- 2026-12-23: settled for #4809: counted the owed accounts from the game's player list. 262 of 338 are owed a payout, and none can be paid until ETH comes in: dormant, not closed.
- 2026-12-24: #5097: at 26,690,000, 262 accounts; at 26,699,774, the number refused is not established.
