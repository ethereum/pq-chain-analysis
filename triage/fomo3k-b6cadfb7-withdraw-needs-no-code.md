---
id: fomo3k-b6cadfb7-withdraw-needs-no-code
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
  address: "0xb6cadfb7d4d900f8152954a58bff03901a57c2e2"
  name: "FoMo3K"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb6cadfb7d4d900f8152954a58bff03901a57c2e2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xcdd46c662df6b2e17f8274714c8105aa96e95c4f"
value:
  usd: 7018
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
  source: "0xb6cadfb7d4d900f8152954a58bff03901a57c2e2"
  file: "FoMo3K.sol"
  line: 478
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xb6cadfb7d4d900f8152954a58bff03901a57c2e2"
  file: "FoMo3K.sol"
  line: 479
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xb6cadfb7d4d900f8152954a58bff03901a57c2e2"
  file: "FoMo3K.sol"
  lines:
  - 761
  - 763
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xb6cadfb7d4d900f8152954a58bff03901a57c2e2"
  file: "FoMo3K.sol"
  line: 793
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xb6cadfb7d4d900f8152954a58bff03901a57c2e2"
  file: "FoMo3K.sol"
  line: 822
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xb6cadfb7d4d900f8152954a58bff03901a57c2e2"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xb6cadfb7d4d900f8152954a58bff03901a57c2e2"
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
  call: "0xb6cadfb7d4d900f8152954a58bff03901a57c2e2"
  data: "0x3ccfd60b"
  from: "0x0bc1c699a97f3b149a893e09b071f91928f0279b"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x0bc1c699a97f3b149a893e09b071f91928f0279b"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x0bc1c699a97f3b149a893e09b071f91928f0279b"
  is: 66
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xb6cadfb7d4d900f8152954a58bff03901a57c2e2"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x0bc1c699a97f3b149a893e09b071f91928f0279b"
  is: 65
  says: "the address is player 65 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xb6cadfb7d4d900f8152954a58bff03901a57c2e2"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 65
  is:
  - 100801721809429838
  - 962968514435995992
  - 0
  says: "player 65 has 1.0638 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xb6cadfb7d4d900f8152954a58bff03901a57c2e2"
  data: "0x3ccfd60b"
  from: "0xb327d112a560f832765a12c72451de40af3c2be2"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 172, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xb327d112a560f832765a12c72451de40af3c2be2"
  is: "delegation"
  says: "player 172's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xb6cadfb7d4d900f8152954a58bff03901a57c2e2"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xb327d112a560f832765a12c72451de40af3c2be2"
  is: 172
  says: "the delegated address is player 172"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xb6cadfb7d4d900f8152954a58bff03901a57c2e2"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 172
  is:
  - 0
  - 31546490256174
  - 0
  says: "player 172 has 0.0000315465 ETH in its vaults"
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

FoMo3K is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xb6cadfb7d4d900f8152954a58bff03901a57c2e2#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 65](https://etherscan.io/address/0x0bc1c699a97f3b149a893e09b071f91928f0279b), holding 1.0638 ETH, succeeds.
- [Player 172](https://etherscan.io/address/0xb327d112a560f832765a12c72451de40af3c2be2), whose account already holds an EIP-7702 delegation, is refused today with 0.0000315465 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 761-763) carries isHuman, which reads extcodesize of the caller (lines 478-479) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 793 and 822). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 65 (0x0bc1c699a97f3b149a893e09b071f91928f0279b), which has no code and has sent 66 transactions, it succeeds. Its vaults: 1.0638 ETH. Player 172 (0xb327d112a560f832765a12c72451de40af3c2be2) already holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b and is refused today with 0.0000315465 ETH in its vaults; 1 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 182 players, 55 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
