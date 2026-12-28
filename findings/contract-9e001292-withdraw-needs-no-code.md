---
id: contract-9e001292-withdraw-needs-no-code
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
  address: "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9e00129297cfdcaec020fcd4a7c33f001ea715bd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x21becd6bd93a0ae71de4aeb7f697c1bff0d8a313"
value:
  usd: 0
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
  bytecode: "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  data: "0x3ccfd60b"
  from: "0x2509cf8921b95bef38deb80fbc420ef2bbc53ce3"
  override:
    "0x2509cf8921b95bef38deb80fbc420ef2bbc53ce3":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  data: "0x3ccfd60b"
  from: "0x2509cf8921b95bef38deb80fbc420ef2bbc53ce3"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x2509cf8921b95bef38deb80fbc420ef2bbc53ce3"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x2509cf8921b95bef38deb80fbc420ef2bbc53ce3"
  is: 4
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x2509cf8921b95bef38deb80fbc420ef2bbc53ce3"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - notes
- id: player-vaults
  call: "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 0
  - 5800000000
  says: "player 1 has 0.0000000058 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: owner-takes-all
  call: "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  data: "0x35f46994"
  from: "0x21becd6bd93a0ae71de4aeb7f697c1bff0d8a313"
  is: "0x"
  says: "die() succeeds for one account; on a local fork it emptied the game"
  for:
  - what
  - notes
- id: stranger-refused
  call: "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  data: "0x35f46994"
  from: "0x000000000000000000000000000000000000beef"
  reverts: true
  says: "die() refuses anyone else"
  for:
  - what
  - notes
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  is: 57820000059
  says: "the game holds 0.0000000578 ETH"
  for:
  - whose
- id: fee-account-1
  bytecode: "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  has: "7318d9fc8e3b65124744553d642989e3ba9e41a95a"
  says: "the code pushes 0x18d9fc8e3b65124744553d642989e3ba9e41a95a, an account it pays its fee shares to"
  for:
  - whose
- id: fee-account-1-id
  call: "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x18d9fc8e3b65124744553d642989e3ba9e41a95a"
  is: 2
  says: "that fee account is player 2 of this game"
  for:
  - whose
- id: fee-account-1-vaults
  call: "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 2
  is:
  - 0
  - 0
  - 5800000000
  says: "its vaults hold 0.0000000058 ETH"
  for:
  - whose
- id: fee-account-2
  bytecode: "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  has: "732509cf8921b95bef38deb80fbc420ef2bbc53ce3"
  says: "the code pushes 0x2509cf8921b95bef38deb80fbc420ef2bbc53ce3, an account it pays its fee shares to"
  for:
  - whose
- id: fee-account-2-id
  call: "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x2509cf8921b95bef38deb80fbc420ef2bbc53ce3"
  is: 1
  says: "that fee account is player 1 of this game"
  for:
  - whose
- id: fee-account-2-vaults
  call: "0x9e00129297cfdcaec020fcd4a7c33f001ea715bd"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 0
  - 5800000000
  says: "its vaults hold 0.0000000058 ETH"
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
  claims: "3ec120cda27724021f8ff6b82f7f5910e3972bf43cb378bc9089d46dcae19228"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change. One account can also take it all.

## Evidence

- The [bytecode](https://etherscan.io/address/0x9e00129297cfdcaec020fcd4a7c33f001ea715bd#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- [Player 1](https://etherscan.io/address/0x2509cf8921b95bef38deb80fbc420ef2bbc53ce3) can withdraw its 0.0000000058 ETH today; with code on its account the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called by a player without code, withdraw succeeds; with code on that account it reverts with that reason. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: withdraw called by player 1 (0x2509cf8921b95bef38deb80fbc420ef2bbc53ce3), which has no code and has sent 4 transactions, succeeds, and a run on a local fork paid it; with code on that account the same call reverts with "sorry humans only". Its vaults: 0.0000000058 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 8 players, 8 with a balance.
- Other ways out: every path of the runtime code, and of the PlayerBook where the game trusts one, was walked by another session (parithosh:01a25a43-beea, #5738). withdraw is the only function that pays a player. die() lets 0x21becd6bd93a0ae71de4aeb7f697c1bff0d8a313 take the whole balance: it emptied the game on a local fork at the block, and refused a stranger. That gives a player no way out.
- Every CALL and SELFDESTRUCT in the runtime code, traced to the functions that reach it: withdraw alone pays a player's vaults, to the player's own address; die(), by SELFDESTRUCT is the one other way the balance leaves, to the account the note names. The other ETH sends forward a name fee to the PlayerBook or pay the game's fee accounts their share.
- Whose: the game's own fee accounts hold vaults here: 0x18d9fc8e3b65124744553d642989e3ba9e41a95a (player 2, 0.0000000058 ETH), 0x2509cf8921b95bef38deb80fbc420ef2bbc53ce3 (player 1, 0.0000000058 ETH); together 20.1% of the 0.0000000578 ETH held, so mixed.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
- 2026-12-27: the open question, whether another function pays a player or moves the balance, is answered from the bytecode (#5738).
- 2026-12-27: #5876: confirmed by a second reader (skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude), who traced every ETH send in the bytecode again: withdraw is the only payout of a player's vaults, and the one-account sweep is the only other exit. `whose` users to mixed, by the fee accounts' share.
