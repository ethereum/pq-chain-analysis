---
id: fomo3dlong-338614bb-withdraw-needs-no-code
format: 2
title: Players whose account takes code can no longer withdraw from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player's account takes code; then withdraw, its only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x338614bb06e4857d140b5f241349cff0a6128679"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x338614bb06e4857d140b5f241349cff0a6128679#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell players to withdraw their vaults before their accounts take code.
evidence_level: onchain
checks:
- id: gate
  source: "0x338614bb06e4857d140b5f241349cff0a6128679"
  file: "FoMo3Dlong.sol"
  line: 205
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x338614bb06e4857d140b5f241349cff0a6128679"
  file: "FoMo3Dlong.sol"
  line: 206
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x338614bb06e4857d140b5f241349cff0a6128679"
  file: "FoMo3Dlong.sol"
  lines:
  - 421
  - 423
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x338614bb06e4857d140b5f241349cff0a6128679"
  file: "FoMo3Dlong.sol"
  line: 453
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x338614bb06e4857d140b5f241349cff0a6128679"
  file: "FoMo3Dlong.sol"
  line: 482
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x338614bb06e4857d140b5f241349cff0a6128679"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x338614bb06e4857d140b5f241349cff0a6128679"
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
  call: "0x338614bb06e4857d140b5f241349cff0a6128679"
  data: "0x3ccfd60b"
  from: "0xd1cd0b21ae458d39992efb110ff74dd839f91162"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xd1cd0b21ae458d39992efb110ff74dd839f91162"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xd1cd0b21ae458d39992efb110ff74dd839f91162"
  is: 628
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x338614bb06e4857d140b5f241349cff0a6128679"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xd1cd0b21ae458d39992efb110ff74dd839f91162"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x338614bb06e4857d140b5f241349cff0a6128679"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 119520000000000
  - 30000000000000
  - 0
  says: "player 1 has 0.0001 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: vaults
  source: '0x338614bb06e4857d140b5f241349cff0a6128679'
  file: FoMo3Dlong.sol
  line: 1187
  has: uint256 _earnings = (plyr_[_pID].win).add(plyr_[_pID].gen).add(plyr_[_pID].aff);
  says: withdraw pays the sum of the player's own vaults
  for:
  - what
  - notes
- id: team-pay
  source: '0x338614bb06e4857d140b5f241349cff0a6128679'
  file: FoMo3Dlong.sol
  lines:
  - 500
  - 502
  has: director.transfer(comB_);
  says: withdrawComB pays the team's share, held apart in comB_, to one fixed address
  for:
  - evidence-1
  - what
  - notes
- id: team-share
  source: '0x338614bb06e4857d140b5f241349cff0a6128679'
  file: FoMo3Dlong.sol
  line: 1015
  has: comB_=comB_.add(_com);
  says: the team's share is credited to comB_, not to a player's vault
  for:
  - evidence-1
  - what
  - notes
- id: activate-addr
  source: '0x338614bb06e4857d140b5f241349cff0a6128679'
  file: FoMo3Dlong.sol
  lines:
  - 1244
  - 1256
  has: plyr_[1].addr = 0xD1CD0b21AE458D39992eFb110ff74DD839f91162;
  says: activate, which runs once, gives player 1 a fixed address
  for:
  - evidence-1
  - what
  - notes
- id: addr-new
  source: '0x338614bb06e4857d140b5f241349cff0a6128679'
  file: FoMo3Dlong.sol
  line: 933
  has: plyr_[_pID].addr = msg.sender;
  says: the game writes a player's address when a new caller first plays
  for:
  - notes
- id: no-playerbook
  selector: '0x338614bb06e4857d140b5f241349cff0a6128679'
  fn: receivePlayerInfo(uint256,address,bytes32,uint256)
  absent: true
  says: the game has no function through which a PlayerBook sends a player's address
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman gates withdraw, the only payout of the vaults; every other ETH send and admin path the card names pays no player; node checks all pass"
  claims: "9f6e302802cf3545c0bfb334035db613db3419463e7507e62a0eb5b1884dadb4"
related: []
---

## What happens

FoMo3Dlong keeps each player's winnings, dividends and referral rewards and pays them only through withdraw, which refuses any caller that has code. A player whose account takes code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0x338614bb06e4857d140b5f241349cff0a6128679#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0xd1cd0b21ae458d39992efb110ff74dd839f91162), holding 0.0001 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 421-423) carries isHuman, which reads the caller's code size (lines 205-206) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's stored address the vaults summed at line 1187 (lines 453 and 482). Its only other ETH send, withdrawComB, pays the team's share credited to comB_ (line 1015) to one fixed address (lines 500-502). Besides that, activate, which runs once, gives player 1 a fixed address (lines 1244-1256). The game writes a player's address when a new caller first plays (line 933), and no PlayerBook can send one.

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 1 (0xd1cd0b21ae458d39992efb110ff74dd839f91162), which has no code and has sent 628 transactions, it succeeds. Its vaults: 0.0001 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-18: #3558: confirmed by a second reader.
