---
id: poohmo-1a050d77-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  name: "POOHMO"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1a050d77003caee532df18d04d86b99ca15bf9e8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 9044
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 201
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 202
  has: "require("
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  lines:
  - 468
  - 470
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 500
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 529
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts: true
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
  call: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  data: "0x3ccfd60b"
  from: "0xc9fb528e6e478d7c36dd66cebad79ee0b2c87ac9"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xc9fb528e6e478d7c36dd66cebad79ee0b2c87ac9"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xc9fb528e6e478d7c36dd66cebad79ee0b2c87ac9"
  is: 472
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xc9fb528e6e478d7c36dd66cebad79ee0b2c87ac9"
  is: 124
  says: "the address is player 124 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 124
  is:
  - 2981271286286407202
  - 8719728767122950
  - 0
  says: "player 124 has 2.989991 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  data: "0x3ccfd60b"
  from: "0x18a57da87a37eaad6e380afce94803a87e9b2446"
  reverts: true
  says: "withdraw called by player 48, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x18a57da87a37eaad6e380afce94803a87e9b2446"
  is: "delegation"
  says: "player 48's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x18a57da87a37eaad6e380afce94803a87e9b2446"
  is: 48
  says: "the delegated address is player 48"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 48
  is:
  - 0
  - 10048569491063940
  - 0
  says: "player 48 has 0.010049 ETH in its vaults"
  for:
  - evidence-3
  - notes
sources:
- who: "CPerezz:01a28342, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

POOHMO is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again.

## Evidence

- The [verified source](https://etherscan.io/address/0x1a050d77003caee532df18d04d86b99ca15bf9e8#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts; [player 124](https://etherscan.io/address/0xc9fb528e6e478d7c36dd66cebad79ee0b2c87ac9), holding 2.989991 ETH, succeeds.
- [Player 48](https://etherscan.io/address/0x18a57da87a37eaad6e380afce94803a87e9b2446), whose account already holds an EIP-7702 delegation, is refused today with 0.010049 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 468-470) carries isHuman, which reads extcodesize of the caller (lines 201-202) and reverts unless it is zero. withdraw pays the player's own address (lines 500 and 529). An EIP-7702 delegation reads as 23 bytes of code and is refused too; an account that takes code for good keeps its vaults here.

### Checks

- At block 26,663,900: withdraw called from WETH reverts; from player 124 (0xc9fb528e6e478d7c36dd66cebad79ee0b2c87ac9), which has no code and has sent 472 transactions, it succeeds. Its vaults: 2.989991 ETH. Player 48 (0x18a57da87a37eaad6e380afce94803a87e9b2446) already holds an EIP-7702 delegation and is refused today with 0.010049 ETH in its vaults; 6 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 236 players, 112 with a balance, 3.12991 ETH owed in all.

### History

- 2026-12-19: found as a selector cousin of carded PQ-26 games and read on #3658; scaffolded by tools/new_finding.py at block 26663900.
