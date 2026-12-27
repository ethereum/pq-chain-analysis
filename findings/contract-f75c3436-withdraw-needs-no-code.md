---
id: contract-f75c3436-withdraw-needs-no-code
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
  whose: mixed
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
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xf75c34362034bef5a1a49b5d4441516796919d85"
  is: 3149995350644174
  says: "the game holds 0.0031 ETH"
  for:
  - whose
- id: fee-account
  storage: "0xf75c34362034bef5a1a49b5d4441516796919d85"
  slot: "0x0"
  is: "0x000000000000000000000000bb3d35a6b4e0f0b259c54c3a4021a8fd68f01bbf"
  says: "slot 0, an account the game pays its fee shares to, holds 0xbb3d35a6b4e0f0b259c54c3a4021a8fd68f01bbf"
  for:
  - whose
- id: fee-account-id
  call: "0xf75c34362034bef5a1a49b5d4441516796919d85"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xbb3d35a6b4e0f0b259c54c3a4021a8fd68f01bbf"
  is: 1
  says: "that fee account is player 1 of this game"
  for:
  - whose
- id: fee-account-vaults
  call: "0xf75c34362034bef5a1a49b5d4441516796919d85"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 0
  - 1704075275000000
  says: "its vaults hold 0.0017 ETH"
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: withdraw is the only payout of a player's vaults and the sweep the only other exit; whose is mixed by the operator's share."
  claims: "ad3ad207b85b647e51271a5c3c26f275251f6ec6b89ba62d10aded4757b00216"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change. One account can also take it all.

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
- Every CALL and SELFDESTRUCT in the runtime code, traced to the functions that reach it: withdraw alone pays a player's vaults, to the player's own address; endGame(), by SELFDESTRUCT is the one other way the balance leaves, to the account the note names. The other ETH sends forward a name fee to the PlayerBook or pay the game's fee accounts their share.
- Whose: the game's own fee accounts hold vaults here: 0xbb3d35a6b4e0f0b259c54c3a4021a8fd68f01bbf (player 1, 0.0017 ETH); together 54.1% of the 0.0031 ETH held, so mixed.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
- 2026-12-27: the open question, whether another function pays a player or moves the balance, is answered from the bytecode (#5738).
- 2026-12-27: #5876: confirmed by a second reader (skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude), who traced every ETH send in the bytecode again: withdraw is the only payout of a player's vaults, and the one-account sweep is the only other exit. `whose` users to mixed, by the fee accounts' share.
