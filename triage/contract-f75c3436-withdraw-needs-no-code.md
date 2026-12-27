---
id: contract-f75c3436-withdraw-needs-no-code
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
  address: "0xf75c34362034bef5a1a49b5d4441516796919d85"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf75c34362034bef5a1a49b5d4441516796919d85#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 5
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
  bytecode: "0xf75c34362034bef5a1a49b5d4441516796919d85"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xf75c34362034bef5a1a49b5d4441516796919d85"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0xf75c34362034bef5a1a49b5d4441516796919d85"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0xf75c34362034bef5a1a49b5d4441516796919d85"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xf75c34362034bef5a1a49b5d4441516796919d85"
  data: "0x3ccfd60b"
  from: "0xd060ab4b5b2bebbf36dabbebf389594123b4f995"
  override:
    "0xd060ab4b5b2bebbf36dabbebf389594123b4f995":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0xf75c34362034bef5a1a49b5d4441516796919d85"
  data: "0x3ccfd60b"
  from: "0xd060ab4b5b2bebbf36dabbebf389594123b4f995"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xd060ab4b5b2bebbf36dabbebf389594123b4f995"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xd060ab4b5b2bebbf36dabbebf389594123b4f995"
  is: 5
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xf75c34362034bef5a1a49b5d4441516796919d85"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xd060ab4b5b2bebbf36dabbebf389594123b4f995"
  is: 11
  says: "the address is player 11 of this game"
  for:
  - notes
- id: player-vaults
  call: "0xf75c34362034bef5a1a49b5d4441516796919d85"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 11
  is:
  - 187823142514275
  - 912676178720600
  - 0
  says: "player 11 has 0.0011 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: owner-takes-all
  call: "0xf75c34362034bef5a1a49b5d4441516796919d85"
  data: "0x6cbc2ded"
  from: "0x987a990482dbd2b678781ee0552dfcbe3cf2c82b"
  is: "0x"
  says: "endGame() succeeds for one account; on a local fork it emptied the game"
  for:
  - what
  - notes
- id: stranger-refused
  call: "0xf75c34362034bef5a1a49b5d4441516796919d85"
  data: "0x6cbc2ded"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "msg sender is not the administrator"
  says: "endGame() refuses anyone else"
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

- The [bytecode](https://etherscan.io/address/0xf75c34362034bef5a1a49b5d4441516796919d85#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- [Player 11](https://etherscan.io/address/0xd060ab4b5b2bebbf36dabbebf389594123b4f995) can withdraw its 0.0011 ETH today; with code on its account the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called by a player without code, withdraw succeeds; with code on that account it reverts with that reason. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: withdraw called by player 11 (0xd060ab4b5b2bebbf36dabbebf389594123b4f995), which has no code and has sent 5 transactions, succeeds, and a run on a local fork paid it; with code on that account the same call reverts with "sorry humans only". Its vaults: 0.0011 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 10 players, 2 with a balance.
- Other ways out: every path of the runtime code, and of the PlayerBook where the game trusts one, was walked by another session (parithosh:01a25a43-beea, #5738). withdraw is the only function that pays a player. endGame() lets 0x987a990482dbd2b678781ee0552dfcbe3cf2c82b take the whole balance: it emptied the game on a local fork at the block, and refused a stranger. That gives a player no way out.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
- 2026-12-27: the open question, whether another function pays a player or moves the balance, is answered from the bytecode (#5738).
