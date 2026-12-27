---
id: contract-9dab09df-withdraw-needs-no-code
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
  address: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9dab09df3eb6867a439f09ea046994a640343dd0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 17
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
  bytecode: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  has: "5b50803b8015"
  says: "the runtime code reads a code size and jumps on whether it is zero"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: no-upgradeto
  selector: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - upgradeable
- id: no-upgrade
  selector: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  fn: "upgrade(address,address)"
  absent: true
  says: "the code has no upgrade function"
  for:
  - upgradeable
- id: no-impl-slot
  storage: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: "the EIP-1967 implementation slot is empty"
  for:
  - upgradeable
- id: delegatecall
  bytecode: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  has: "a165627a7a72305820517975b015a3d2b340b7dbbe8ba1de5f46fa69e252ac7e7a19f08ccd1fedf45f0029"
  says: "the code ends in the compiler's metadata, which holds the 0xf4 byte the scaffold read as a DELEGATECALL"
  for:
  - upgradeable
  - notes
- id: activated
  call: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  data: "0x3ccfd60b"
  from: "0x3c0511edb6d7e0ec323ab5b032f598fd6be24e72"
  override:
    "0x3c0511edb6d7e0ec323ab5b032f598fd6be24e72":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  data: "0x3ccfd60b"
  from: "0x3c0511edb6d7e0ec323ab5b032f598fd6be24e72"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x3c0511edb6d7e0ec323ab5b032f598fd6be24e72"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x3c0511edb6d7e0ec323ab5b032f598fd6be24e72"
  is: 29
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x3c0511edb6d7e0ec323ab5b032f598fd6be24e72"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - notes
- id: player-vaults
  call: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 3025521360351997
  - 0
  - 0
  says: "player 3 has 0.0030 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: owner-takes-all
  call: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  data: "0xa48b2e1b000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xe003d8a487ef29668d034f73f3155e78247b89cb"
  is: "0x"
  says: "0xa48b2e1b succeeds for one account; on a local fork it emptied the game"
  for:
  - what
  - notes
- id: stranger-refused
  call: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  data: "0xa48b2e1b000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "only team just can activate"
  says: "0xa48b2e1b refuses anyone else"
  for:
  - what
  - notes
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  is: 10875965908397974
  says: "the game holds 0.0109 ETH"
  for:
  - whose
- id: fee-account
  bytecode: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  has: "73e074769b1f54e7382d4c8d28fcf09c90e40a55c8"
  says: "the code pushes 0xe074769b1f54e7382d4c8d28fcf09c90e40a55c8, an account it pays its fee shares to"
  for:
  - whose
- id: fee-account-id
  call: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xe074769b1f54e7382d4c8d28fcf09c90e40a55c8"
  is: 1
  says: "that fee account is player 1 of this game"
  for:
  - whose
- id: fee-account-vaults
  call: "0x9dab09df3eb6867a439f09ea046994a640343dd0"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 0
  - 3019565625000000
  says: "its vaults hold 0.003 ETH"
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
  claims: "96db1db48f3dfb854bc99a7adce52582a2584376aa564119d09d3d4551083aa5"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change. One account can also take it all.

## Evidence

- The [bytecode](https://etherscan.io/address/0x9dab09df3eb6867a439f09ea046994a640343dd0#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- [Player 3](https://etherscan.io/address/0x3c0511edb6d7e0ec323ab5b032f598fd6be24e72) can withdraw its 0.0030 ETH today; with code on its account the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads a code size into a test for zero (5b50803b8015) and carries the revert reason "sorry humans only" and the withdraw() selector. Called by a player without code, withdraw succeeds; with code on that account it reverts with that reason. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: withdraw called by player 3 (0x3c0511edb6d7e0ec323ab5b032f598fd6be24e72), which has no code and has sent 29 transactions, succeeds, and a run on a local fork paid it; with code on that account the same call reverts with "sorry humans only". Its vaults: 0.0030 ETH.
- Upgradeability: the scaffold left it open because of a 0xf4 byte. It sits in the compiler's metadata at the end of the code. The code has no upgrade selector, and the EIP-1967 implementation slot is empty.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 6 players, 4 with a balance.
- Other ways out: every path of the runtime code, and of the PlayerBook where the game trusts one, was walked by another session (parithosh:01a25a43-beea, #5738). withdraw is the only function that pays a player. 0xa48b2e1b lets 0xe003d8a487ef29668d034f73f3155e78247b89cb take the whole balance: it emptied the game on a local fork at the block, and refused a stranger. That gives a player no way out.
- Every CALL and SELFDESTRUCT in the runtime code, traced to the functions that reach it: withdraw alone pays a player's vaults, to the player's own address; 0xa48b2e1b(address) is the one other way the balance leaves, to the account the note names. The other ETH sends forward a name fee to the PlayerBook or pay the game's fee accounts their share.
- Whose: the game's own fee accounts hold vaults here: 0xe074769b1f54e7382d4c8d28fcf09c90e40a55c8 (player 1, 0.003 ETH); together 27.8% of the 0.0109 ETH held, so mixed.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
- 2026-12-27: the open question, whether another function pays a player or moves the balance, is answered from the bytecode (#5738).
- 2026-12-27: #5876: confirmed by a second reader (skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude), who traced every ETH send in the bytecode again: withdraw is the only payout of a player's vaults, and the one-account sweep is the only other exit. `whose` users to mixed, by the fee accounts' share.
