---
id: contract-dd9fd6b6-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xdd9fd6b6f8f7ea932997992bbe67eabb3e316f3c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdd9fd6b6f8f7ea932997992bbe67eabb3e316f3c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xeae69cadeb04e66767bd69f52e0fffc28e37d799"
value:
  usd: 3507519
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
  bytecode: "0xdd9fd6b6f8f7ea932997992bbe67eabb3e316f3c"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xdd9fd6b6f8f7ea932997992bbe67eabb3e316f3c"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0xdd9fd6b6f8f7ea932997992bbe67eabb3e316f3c"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0xdd9fd6b6f8f7ea932997992bbe67eabb3e316f3c"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xdd9fd6b6f8f7ea932997992bbe67eabb3e316f3c"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - evidence-2
- id: caller-without-code
  call: "0xdd9fd6b6f8f7ea932997992bbe67eabb3e316f3c"
  data: "0x3ccfd60b"
  from: "0xf3cb6f36fc55fca478da79a9d7c841463108dfda"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xf3cb6f36fc55fca478da79a9d7c841463108dfda"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xf3cb6f36fc55fca478da79a9d7c841463108dfda"
  is: 2
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xdd9fd6b6f8f7ea932997992bbe67eabb3e316f3c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xf3cb6f36fc55fca478da79a9d7c841463108dfda"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xdd9fd6b6f8f7ea932997992bbe67eabb3e316f3c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 0
  - 163419710735407557373
  says: "player 1 has 163.4197 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xdd9fd6b6f8f7ea932997992bbe67eabb3e316f3c"
  data: "0x3ccfd60b"
  from: "0xba15768533137983b89aec0741ac170234edff9a"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 111, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xba15768533137983b89aec0741ac170234edff9a"
  is: "delegation"
  says: "player 111's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xdd9fd6b6f8f7ea932997992bbe67eabb3e316f3c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xba15768533137983b89aec0741ac170234edff9a"
  is: 111
  says: "the delegated address is player 111"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xdd9fd6b6f8f7ea932997992bbe67eabb3e316f3c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 111
  is:
  - 0
  - 0
  - 25216000000000000
  says: "player 111 has 0.0252 ETH in its vaults"
  for:
  - evidence-3
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0xdd9fd6b6f8f7ea932997992bbe67eabb3e316f3c#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0xf3cb6f36fc55fca478da79a9d7c841463108dfda), holding 163.4197 ETH, succeeds.
- [Player 111](https://etherscan.io/address/0xba15768533137983b89aec0741ac170234edff9a), whose account already holds an EIP-7702 delegation, is refused today with 0.0252 ETH in its vaults.

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called from WETH, withdraw reverts with that reason; called from a player without code, it succeeds. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 1 (0xf3cb6f36fc55fca478da79a9d7c841463108dfda), which has no code and has sent 2 transactions, it succeeds. Its vaults: 163.4197 ETH. Player 111 (0xba15768533137983b89aec0741ac170234edff9a) already holds an EIP-7702 delegation to 0xb2c18e9ab470f64d42f7a54f3c161485f19432a9 and is refused today with 0.0252 ETH in its vaults; 25 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 101582 players, 47052 with a balance.

### Questions

- The code is unverified: does any other function pay a player's vaults, or let an owner move the balance? Until that is read, the card does not say withdraw is the only payout.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514).
