---
id: fomogame-a004b902-withdraw-needs-no-code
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
  address: "0xa004b902bdcf710462f905ed487642031d17521c"
  name: "FoMoGame"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa004b902bdcf710462f905ed487642031d17521c#code
  proxy_of:
  copies: 3
  family: "0x1eb5ddd26de2faaa43d41b177e701e95032fbc34569ed00df3ab0a21d2506cc4"
  upgradeable: "no"
  admin:
value:
  usd: 1153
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
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 221
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 222
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  lines:
  - 509
  - 511
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 541
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xa004b902bdcf710462f905ed487642031d17521c"
  file: "FoMoGame.sol"
  line: 570
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xa004b902bdcf710462f905ed487642031d17521c"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xa004b902bdcf710462f905ed487642031d17521c"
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
  call: "0xa004b902bdcf710462f905ed487642031d17521c"
  data: "0x3ccfd60b"
  from: "0x210bd5f7b138ffaf090140f1e605319f504330bf"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x210bd5f7b138ffaf090140f1e605319f504330bf"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x210bd5f7b138ffaf090140f1e605319f504330bf"
  is: 5
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xa004b902bdcf710462f905ed487642031d17521c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x210bd5f7b138ffaf090140f1e605319f504330bf"
  is: 37
  says: "the address is player 37 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xa004b902bdcf710462f905ed487642031d17521c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 37
  is:
  - 0
  - 188311928173765466
  - 0
  says: "player 37 has 0.1883 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xa004b902bdcf710462f905ed487642031d17521c"
  data: "0x3ccfd60b"
  from: "0xb327d112a560f832765a12c72451de40af3c2be2"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 63, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xb327d112a560f832765a12c72451de40af3c2be2"
  is: "delegation"
  says: "player 63's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xa004b902bdcf710462f905ed487642031d17521c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xb327d112a560f832765a12c72451de40af3c2be2"
  is: 63
  says: "the delegated address is player 63"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xa004b902bdcf710462f905ed487642031d17521c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 63
  is:
  - 0
  - 21896739655285
  - 0
  says: "player 63 has 0.0000218967 ETH in its vaults"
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

FoMoGame is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xa004b902bdcf710462f905ed487642031d17521c#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 37](https://etherscan.io/address/0x210bd5f7b138ffaf090140f1e605319f504330bf), holding 0.1883 ETH, succeeds.
- [Player 63](https://etherscan.io/address/0xb327d112a560f832765a12c72451de40af3c2be2), whose account already holds an EIP-7702 delegation, is refused today with 0.0000218967 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 509-511) carries isHuman, which reads extcodesize of the caller (lines 221-222) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 541 and 570). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 37 (0x210bd5f7b138ffaf090140f1e605319f504330bf), which has no code and has sent 5 transactions, it succeeds. Its vaults: 0.1883 ETH. Player 63 (0xb327d112a560f832765a12c72451de40af3c2be2) already holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b and is refused today with 0.0000218967 ETH in its vaults; 2 delegated players with a balance in all. The same code runs at 3 addresses at the block: 0xa004b902bdcf710462f905ed487642031d17521c, 0xe29b387b1342beb44a14f3f25f1429734d596467, 0x2021144e6d0ead0f33d311aa86cb6bd93bee4a44.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 71 players, 26 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
