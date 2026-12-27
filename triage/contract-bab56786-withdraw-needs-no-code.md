---
id: contract-bab56786-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0xbab56786ee2480d7a4b006c416c45deb0c910570"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbab56786ee2480d7a4b006c416c45deb0c910570#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7daea2c171a4865039dd813cb4d7003343a378ad"
value:
  usd: 56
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
  bytecode: "0xbab56786ee2480d7a4b006c416c45deb0c910570"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xbab56786ee2480d7a4b006c416c45deb0c910570"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0xbab56786ee2480d7a4b006c416c45deb0c910570"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0xbab56786ee2480d7a4b006c416c45deb0c910570"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xbab56786ee2480d7a4b006c416c45deb0c910570"
  data: "0x3ccfd60b"
  from: "0xbbefe89ebb2a0e15921f07f041be5691d834a287"
  override:
    "0xbbefe89ebb2a0e15921f07f041be5691d834a287":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0xbab56786ee2480d7a4b006c416c45deb0c910570"
  data: "0x3ccfd60b"
  from: "0xbbefe89ebb2a0e15921f07f041be5691d834a287"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xbbefe89ebb2a0e15921f07f041be5691d834a287"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xbbefe89ebb2a0e15921f07f041be5691d834a287"
  is: 18
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xbab56786ee2480d7a4b006c416c45deb0c910570"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xbbefe89ebb2a0e15921f07f041be5691d834a287"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - notes
- id: player-vaults
  call: "0xbab56786ee2480d7a4b006c416c45deb0c910570"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 0
  - 24782213290671037
  - 0
  says: "player 3 has 0.0248 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: owner-takes-all
  call: "0xbab56786ee2480d7a4b006c416c45deb0c910570"
  data: "0xf851a440"
  from: "0x7daea2c171a4865039dd813cb4d7003343a378ad"
  is: "0x"
  says: "admin() succeeds for one account; on a local fork it emptied the game"
  for:
  - what
  - notes
- id: stranger-refused
  call: "0xbab56786ee2480d7a4b006c416c45deb0c910570"
  data: "0xf851a440"
  from: "0x000000000000000000000000000000000000beef"
  reverts: true
  says: "admin() refuses anyone else"
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change. One account can also take it all.

## Evidence

- The [bytecode](https://etherscan.io/address/0xbab56786ee2480d7a4b006c416c45deb0c910570#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- [Player 3](https://etherscan.io/address/0xbbefe89ebb2a0e15921f07f041be5691d834a287) can withdraw its 0.0248 ETH today; with code on its account the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called by a player without code, withdraw succeeds; with code on that account it reverts with that reason. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: withdraw called by player 3 (0xbbefe89ebb2a0e15921f07f041be5691d834a287), which has no code and has sent 18 transactions, succeeds, and a run on a local fork paid it; with code on that account the same call reverts with "sorry humans only". Its vaults: 0.0248 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 22 players, 2 with a balance.
- Other ways out: every path of the runtime code, and of the PlayerBook where the game trusts one, was walked by another session (parithosh:01a25a43-beea, #5738). withdraw is the only function that pays a player. admin() lets 0x7daea2c171a4865039dd813cb4d7003343a378ad take the whole balance: it emptied the game on a local fork at the block, and refused a stranger. That gives a player no way out.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
- 2026-12-27: the open question, whether another function pays a player or moves the balance, is answered from the bytecode (#5738).
