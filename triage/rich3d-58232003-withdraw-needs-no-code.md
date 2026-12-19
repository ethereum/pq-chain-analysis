---
id: rich3d-58232003-withdraw-needs-no-code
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
  address: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  name: "Rich3D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x58232003b3d18021acfc9213d27d6f8b72f4f029#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 11564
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
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 444
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 445
  has: "Humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  lines:
  - 554
  - 554
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 567
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 588
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "Humans only"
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
  call: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  data: "0x3ccfd60b"
  from: "0xae844101bf3b0f6af0e86093d0bd80e03105035b"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xae844101bf3b0f6af0e86093d0bd80e03105035b"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xae844101bf3b0f6af0e86093d0bd80e03105035b"
  is: 9
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xae844101bf3b0f6af0e86093d0bd80e03105035b"
  is: 676
  says: "the address is player 676 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 676
  is:
  - 0
  - 868970149578399680
  - 0
  says: "player 676 has 0.86897 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  data: "0x3ccfd60b"
  from: "0xbf6554783aed99b39a27e60fc456a983dbeaac8b"
  reverts_with: "Humans only"
  says: "withdraw called by player 667, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xbf6554783aed99b39a27e60fc456a983dbeaac8b"
  is: "delegation"
  says: "player 667's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xbf6554783aed99b39a27e60fc456a983dbeaac8b"
  is: 667
  says: "the delegated address is player 667"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 667
  is:
  - 0
  - 7876273413822263
  - 0
  says: "player 667 has 0.007876 ETH in its vaults"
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

Rich3D is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again.

## Evidence

- The [verified source](https://etherscan.io/address/0x58232003b3d18021acfc9213d27d6f8b72f4f029#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "Humans only"; [player 676](https://etherscan.io/address/0xae844101bf3b0f6af0e86093d0bd80e03105035b), holding 0.86897 ETH, succeeds.
- [Player 667](https://etherscan.io/address/0xbf6554783aed99b39a27e60fc456a983dbeaac8b), whose account already holds an EIP-7702 delegation, is refused today with 0.007876 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (line 554) carries isHuman, which reads extcodesize of the caller (lines 444-445) and reverts with "Humans only" unless it is zero. withdraw pays the player's own address (lines 567 and 588). An EIP-7702 delegation reads as 23 bytes of code and is refused too; an account that takes code for good keeps its vaults here.

### Checks

- At block 26,663,900: withdraw called from WETH reverts with "Humans only"; from player 676 (0xae844101bf3b0f6af0e86093d0bd80e03105035b), which has no code and has sent 9 transactions, it succeeds. Its vaults: 0.86897 ETH. Player 667 (0xbf6554783aed99b39a27e60fc456a983dbeaac8b) already holds an EIP-7702 delegation and is refused today with 0.007876 ETH in its vaults; 2 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 760 players, 144 with a balance, 7.249339 ETH owed in all.

### History

- 2026-12-19: found as a selector cousin of carded PQ-26 games and read on #3658; scaffolded by tools/new_finding.py at block 26663900.
