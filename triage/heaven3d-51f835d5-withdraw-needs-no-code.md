---
id: heaven3d-51f835d5-withdraw-needs-no-code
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
  address: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  name: "Heaven3D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x51f835d5671dece76c3fd11d648d1da00f8aa206#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 281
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
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 243
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 244
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  lines:
  - 548
  - 550
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 577
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 614
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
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
  call: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  data: "0x3ccfd60b"
  from: "0x8e2e5ece3b1f6f33851d62130ea90cf5bf523c21"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x8e2e5ece3b1f6f33851d62130ea90cf5bf523c21"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x8e2e5ece3b1f6f33851d62130ea90cf5bf523c21"
  is: 165
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x8e2e5ece3b1f6f33851d62130ea90cf5bf523c21"
  is: 15
  says: "the address is player 15 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 15
  is:
  - 96681862074541340
  - 0
  - 0
  says: "player 15 has 0.0967 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  data: "0x3ccfd60b"
  from: "0xb74d5f0a81ce99ac1857133e489bc2b4954935ff"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 11, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xb74d5f0a81ce99ac1857133e489bc2b4954935ff"
  is: "delegation"
  says: "player 11's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xb74d5f0a81ce99ac1857133e489bc2b4954935ff"
  is: 11
  says: "the delegated address is player 11"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 11
  is:
  - 7680000000000
  - 1064305393616160
  - 0
  says: "player 11 has 0.0011 ETH in its vaults"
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

Heaven3D is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x51f835d5671dece76c3fd11d648d1da00f8aa206#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 15](https://etherscan.io/address/0x8e2e5ece3b1f6f33851d62130ea90cf5bf523c21), holding 0.0967 ETH, succeeds.
- [Player 11](https://etherscan.io/address/0xb74d5f0a81ce99ac1857133e489bc2b4954935ff), whose account already holds an EIP-7702 delegation, is refused today with 0.0011 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 548-550) carries isHuman, which reads extcodesize of the caller (lines 243-244) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 577 and 614). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 15 (0x8e2e5ece3b1f6f33851d62130ea90cf5bf523c21), which has no code and has sent 165 transactions, it succeeds. Its vaults: 0.0967 ETH. Player 11 (0xb74d5f0a81ce99ac1857133e489bc2b4954935ff) already holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b and is refused today with 0.0011 ETH in its vaults; 1 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 21 players, 3 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
