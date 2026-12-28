---
id: contract-8d8fc363-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x8d8fc36358a6d9be1be89dee2ef5304328e802b0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8d8fc36358a6d9be1be89dee2ef5304328e802b0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe6ee5a4e05599a950a0cefb40314acd9533bff5d"
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0x8d8fc36358a6d9be1be89dee2ef5304328e802b0"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x8d8fc36358a6d9be1be89dee2ef5304328e802b0"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0x8d8fc36358a6d9be1be89dee2ef5304328e802b0"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0x8d8fc36358a6d9be1be89dee2ef5304328e802b0"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x8d8fc36358a6d9be1be89dee2ef5304328e802b0"
  data: "0x3ccfd60b"
  from: "0xf48f658606b6cdb50af3eb971c5f98aeecda093f"
  override:
    "0xf48f658606b6cdb50af3eb971c5f98aeecda093f":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0x8d8fc36358a6d9be1be89dee2ef5304328e802b0"
  data: "0x3ccfd60b"
  from: "0xf48f658606b6cdb50af3eb971c5f98aeecda093f"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xf48f658606b6cdb50af3eb971c5f98aeecda093f"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xf48f658606b6cdb50af3eb971c5f98aeecda093f"
  is: 35
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x8d8fc36358a6d9be1be89dee2ef5304328e802b0"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xf48f658606b6cdb50af3eb971c5f98aeecda093f"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - notes
- id: player-vaults
  call: "0x8d8fc36358a6d9be1be89dee2ef5304328e802b0"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 0
  - 1566670841269287
  - 0
  says: "player 3 has 0.0016 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: player-10-code
  code: "0x55dee07a97cf394bbd605aefb6f072724c18a90f"
  is: "contract"
  says: "player 10 is a contract"
  for: [evidence-3, notes]
- id: player-10-id
  call: "0x8d8fc36358a6d9be1be89dee2ef5304328e802b0"
  fn: "pIDxAddr_(address)(uint256)"
  args: ["0x55dee07a97cf394bbd605aefb6f072724c18a90f"]
  is: 10
  says: "the address is player 10 of this game"
  for: [evidence-3, notes]
- id: player-10-vaults
  call: "0x8d8fc36358a6d9be1be89dee2ef5304328e802b0"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args: [10]
  is: [0, 201999624448510526, 0]
  says: "player 10 has 0.2020 ETH in its vaults"
  for: [evidence-3, notes]
- id: player-10-refused
  call: "0x8d8fc36358a6d9be1be89dee2ef5304328e802b0"
  data: "0x3ccfd60b"
  from: "0x55dee07a97cf394bbd605aefb6f072724c18a90f"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 10 reverts today"
  for: [evidence-3, notes]
- id: player-12-code
  code: "0x78026eb093b741cf40b371e8956e5468a1475afa"
  is: "contract"
  says: "player 12 is a contract"
  for: [notes]
- id: player-12-id
  call: "0x8d8fc36358a6d9be1be89dee2ef5304328e802b0"
  fn: "pIDxAddr_(address)(uint256)"
  args: ["0x78026eb093b741cf40b371e8956e5468a1475afa"]
  is: 12
  says: "the address is player 12 of this game"
  for: [notes]
- id: player-12-vaults
  call: "0x8d8fc36358a6d9be1be89dee2ef5304328e802b0"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args: [12]
  is: [0, 14262812091857, 0]
  says: "player 12 has 0.000014 ETH in its vaults"
  for: [notes]
- id: player-12-refused
  call: "0x8d8fc36358a6d9be1be89dee2ef5304328e802b0"
  data: "0x3ccfd60b"
  from: "0x78026eb093b741cf40b371e8956e5468a1475afa"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 12 reverts today"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: withdraw refuses a caller with code and pays only the player's own earnings; the bytecode's other ETH sends are the exits named."
  claims: "54417b5d6e0e02d06cfb876257da2cc2139292f338f3337d0cd6304ef633fb36"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gate and caller-with-code show withdraw refuses a caller with code; player-10 and player-12 checks show both contracts are players refused today with the vaults named"
  claims: "289e37473d5f8a8f55f94e181d9d02899436fdd85981eb3205a4f4f796b84af3"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x8d8fc36358a6d9be1be89dee2ef5304328e802b0#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- [Player 3](https://etherscan.io/address/0xf48f658606b6cdb50af3eb971c5f98aeecda093f) can withdraw its 0.0016 ETH today; with code on its account the same call reverts with "sorry humans only".
- [Player 10](https://etherscan.io/address/0x55dee07a97cf394bbd605aefb6f072724c18a90f), whose address holds a contract, is refused today with 0.2020 ETH in its vaults.

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called by a player without code, withdraw succeeds; with code on that account it reverts with that reason. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: withdraw called by player 3 (0xf48f658606b6cdb50af3eb971c5f98aeecda093f), which has no code and has sent 35 transactions, succeeds, and a run on a local fork paid it; with code on that account the same call reverts with "sorry humans only". Its vaults: 0.0016 ETH.
- Refused today: player 10 (0x55dee07a97cf394bbd605aefb6f072724c18a90f) with 0.2020 ETH and player 12 (0x78026eb093b741cf40b371e8956e5468a1475afa) with 0.000014 ETH. Both addresses hold contracts.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 13 players, 12 with a balance.
- Other ways out: every path of the runtime code, and of the PlayerBook where the game trusts one, was walked by another session (parithosh:01a25a43-beea, #5738). withdraw is the only function that pays a player. No function lets an owner take the balance.
- Every CALL and SELFDESTRUCT in the runtime code, traced to the functions that reach it: withdraw pays a player's own earnings, to the player's own address. The other ETH sends forward a name fee to the PlayerBook or pay the game's fee accounts their share.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
- 2026-12-27: #5901: confirmed by a second reader (skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude), who traced every ETH send in the bytecode: withdraw pays only the player's own earnings, and the other exits are the ones named here.
- 2026-12-28: the two players refused today are named (#5974). Read again at block 26,726,400: the same two, the same amounts.
