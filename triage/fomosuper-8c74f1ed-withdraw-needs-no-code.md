---
id: fomosuper-8c74f1ed-withdraw-needs-no-code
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
  address: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  name: "FomoSuper"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8c74f1ed536e79de5cb225f035bc989ae84493f7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2871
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
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  line: 222
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  line: 223
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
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
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  line: 541
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  line: 570
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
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
  call: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  data: "0x3ccfd60b"
  from: "0x62059221607407c9674bcb2f3dd71730d3eb5311"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x62059221607407c9674bcb2f3dd71730d3eb5311"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x62059221607407c9674bcb2f3dd71730d3eb5311"
  is: 6
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x62059221607407c9674bcb2f3dd71730d3eb5311"
  is: 60
  says: "the address is player 60 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 60
  is:
  - 0
  - 574390757939065331
  - 0
  says: "player 60 has 0.5744 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  data: "0x3ccfd60b"
  from: "0xbeba63e30db39ba37e412af1fb932fc9287997e3"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 29, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xbeba63e30db39ba37e412af1fb932fc9287997e3"
  is: "delegation"
  says: "player 29's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xbeba63e30db39ba37e412af1fb932fc9287997e3"
  is: 29
  says: "the delegated address is player 29"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 29
  is:
  - 0
  - 62728484187394
  - 0
  says: "player 29 has 0.0000627285 ETH in its vaults"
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

FomoSuper is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x8c74f1ed536e79de5cb225f035bc989ae84493f7#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 60](https://etherscan.io/address/0x62059221607407c9674bcb2f3dd71730d3eb5311), holding 0.5744 ETH, succeeds.
- [Player 29](https://etherscan.io/address/0xbeba63e30db39ba37e412af1fb932fc9287997e3), whose account already holds an EIP-7702 delegation, is refused today with 0.0000627285 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 509-511) carries isHuman, which reads extcodesize of the caller (lines 222-223) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 541 and 570). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 60 (0x62059221607407c9674bcb2f3dd71730d3eb5311), which has no code and has sent 6 transactions, it succeeds. Its vaults: 0.5744 ETH. Player 29 (0xbeba63e30db39ba37e412af1fb932fc9287997e3) already holds an EIP-7702 delegation to 0x0727ca41efc85f75cef26ee48f825893b4836786 and is refused today with 0.0000627285 ETH in its vaults; 2 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 113 players, 50 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
