---
id: contract-ba375634-withdraw-needs-no-code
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
  address: "0xba375634778ea2332faded1da5b5c4b005615622"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xba375634778ea2332faded1da5b5c4b005615622#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 12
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
  bytecode: "0xba375634778ea2332faded1da5b5c4b005615622"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xba375634778ea2332faded1da5b5c4b005615622"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0xba375634778ea2332faded1da5b5c4b005615622"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0xba375634778ea2332faded1da5b5c4b005615622"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xba375634778ea2332faded1da5b5c4b005615622"
  data: "0x3ccfd60b"
  from: "0xa78cd12e5f2daf88023f0bfe119eac8b3f3dbc93"
  override:
    "0xa78cd12e5f2daf88023f0bfe119eac8b3f3dbc93":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0xba375634778ea2332faded1da5b5c4b005615622"
  data: "0x3ccfd60b"
  from: "0xa78cd12e5f2daf88023f0bfe119eac8b3f3dbc93"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xa78cd12e5f2daf88023f0bfe119eac8b3f3dbc93"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xa78cd12e5f2daf88023f0bfe119eac8b3f3dbc93"
  is: 337
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xba375634778ea2332faded1da5b5c4b005615622"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xa78cd12e5f2daf88023f0bfe119eac8b3f3dbc93"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - notes
- id: player-vaults
  call: "0xba375634778ea2332faded1da5b5c4b005615622"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 1419741660093772
  - 0
  - 15000000000000
  says: "player 1 has 0.0014 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: withdraw refuses a caller with code, pays the caller's own vaults, and is the only payout of a player's vaults by the bytecode's ETH sends."
  claims: "9171fe27cc4b0f5e6d351b743af08b424588f6a0cf3d674b2e3358d3e6e397e7"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0xba375634778ea2332faded1da5b5c4b005615622#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- [Player 1](https://etherscan.io/address/0xa78cd12e5f2daf88023f0bfe119eac8b3f3dbc93) can withdraw its 0.0014 ETH today; with code on its account the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called by a player without code, withdraw succeeds; with code on that account it reverts with that reason. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: withdraw called by player 1 (0xa78cd12e5f2daf88023f0bfe119eac8b3f3dbc93), which has no code and has sent 337 transactions, succeeds, and a run on a local fork paid it; with code on that account the same call reverts with "sorry humans only". Its vaults: 0.0014 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 54 players, 1 with a balance.
- Other ways out: every path of the runtime code, and of the PlayerBook where the game trusts one, was walked by another session (parithosh:01a25a43-beea, #5738). withdraw is the only function that pays a player. No function lets an owner take the balance.
- Every CALL and SELFDESTRUCT in the runtime code, traced to the functions that reach it: withdraw alone pays a player's vaults, to the player's own address. The other ETH sends forward a name fee to the PlayerBook or pay the game's fee accounts their share of new ETH or of a round's pot. The code has no SELFDESTRUCT.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
- 2026-12-27: the open question, whether another function pays a player or moves the balance, is answered from the bytecode (#5738).
- 2026-12-27: #5876: confirmed by a second reader (skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude), who traced every ETH send in the bytecode again: withdraw is the only payout of a player's vaults.
