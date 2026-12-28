---
id: contract-2bbbf638-withdraw-needs-no-code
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
  address: "0x2bbbf638ee9cd850c0e5298257c0eaa349cbf96a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2bbbf638ee9cd850c0e5298257c0eaa349cbf96a#code
  proxy_of:
  copies: 2
  family: "0x872e67e6cfc4910622d2dcc15734e8db97f53973c67bc73f393f316aec04c659"
  upgradeable: "no"
  admin:
value:
  usd: 1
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
  bytecode: "0x2bbbf638ee9cd850c0e5298257c0eaa349cbf96a"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x2bbbf638ee9cd850c0e5298257c0eaa349cbf96a"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0x2bbbf638ee9cd850c0e5298257c0eaa349cbf96a"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0x2bbbf638ee9cd850c0e5298257c0eaa349cbf96a"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x2bbbf638ee9cd850c0e5298257c0eaa349cbf96a"
  data: "0x3ccfd60b"
  from: "0x0160b1c8a217b0ab8e30d0dbe88075edbb1b6cbf"
  override:
    "0x0160b1c8a217b0ab8e30d0dbe88075edbb1b6cbf":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0x2bbbf638ee9cd850c0e5298257c0eaa349cbf96a"
  data: "0x3ccfd60b"
  from: "0x0160b1c8a217b0ab8e30d0dbe88075edbb1b6cbf"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x0160b1c8a217b0ab8e30d0dbe88075edbb1b6cbf"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x0160b1c8a217b0ab8e30d0dbe88075edbb1b6cbf"
  is: 38
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x2bbbf638ee9cd850c0e5298257c0eaa349cbf96a"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x0160b1c8a217b0ab8e30d0dbe88075edbb1b6cbf"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - notes
- id: player-vaults
  call: "0x2bbbf638ee9cd850c0e5298257c0eaa349cbf96a"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 75638418815055
  - 143473992046048
  - 0
  says: "player 1 has 0.0002 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x2bbbf638ee9cd850c0e5298257c0eaa349cbf96a"
  is: 755115188276572
  says: "the game holds 0.0008 ETH"
  for:
  - whose
- id: fee-account
  storage: "0x2bbbf638ee9cd850c0e5298257c0eaa349cbf96a"
  slot: "0x0"
  is: "0x0000000000000000000000000160b1c8a217b0ab8e30d0dbe88075edbb1b6cbf"
  says: "slot 0, the account the game pays its fee shares to, holds 0x0160b1c8a217b0ab8e30d0dbe88075edbb1b6cbf"
  for:
  - whose
- id: fee-account-id
  call: "0x2bbbf638ee9cd850c0e5298257c0eaa349cbf96a"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x0160b1c8a217b0ab8e30d0dbe88075edbb1b6cbf"
  is: 1
  says: "the fee account is player 1 of this game"
  for:
  - whose
- id: fee-account-vaults
  call: "0x2bbbf638ee9cd850c0e5298257c0eaa349cbf96a"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 75638418815055
  - 143473992046048
  - 0
  says: "the fee account's vaults hold 0.0002 ETH"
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
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: withdraw refuses a caller with code and is the only payout of a player's vaults by the bytecode's ETH sends; whose is mixed from the operator's own vaults."
  claims: "9b9fd8813a843bf4ece4d44c9f227ec8a47bda4882fb9ccc249e057314561090"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x2bbbf638ee9cd850c0e5298257c0eaa349cbf96a#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- [Player 1](https://etherscan.io/address/0x0160b1c8a217b0ab8e30d0dbe88075edbb1b6cbf) can withdraw its 0.0002 ETH today; with code on its account the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called by a player without code, withdraw succeeds; with code on that account it reverts with that reason. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: withdraw called by player 1 (0x0160b1c8a217b0ab8e30d0dbe88075edbb1b6cbf), which has no code and has sent 38 transactions, succeeds, and a run on a local fork paid it; with code on that account the same call reverts with "sorry humans only". Its vaults: 0.0002 ETH. The same code runs at 2 addresses at the block: 0x2bbbf638ee9cd850c0e5298257c0eaa349cbf96a, 0x9cece31e20f8e295d2b26b43ce824f68c497b874.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 3 players, 2 with a balance.
- Other ways out: every path of the runtime code, and of the PlayerBook where the game trusts one, was walked by another session (parithosh:01a25a43-beea, #5738). withdraw is the only function that pays a player. No function lets an owner take the balance.
- Every CALL and SELFDESTRUCT in the runtime code, traced to the functions that reach it: withdraw alone pays a player's vaults, to the player's own address. The other ETH sends forward a name fee to the PlayerBook or pay the game's fee accounts their share of new ETH or of a round's pot. The code has no SELFDESTRUCT.
- Whose: the account the game pays its fee shares to, 0x0160b1c8a217b0ab8e30d0dbe88075edbb1b6cbf, is player 1; its vaults hold 0.0002 ETH, 29.0% of the 0.0008 ETH held, so mixed.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
- 2026-12-27: the open question, whether another function pays a player or moves the balance, is answered from the bytecode (#5738).
- 2026-12-27: #5876: confirmed by a second reader (skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude), who traced every ETH send in the bytecode again: withdraw is the only payout of a player's vaults. `whose` users to mixed, by the fee account's own vaults.
