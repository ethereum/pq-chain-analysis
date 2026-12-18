---
id: fomo3dshort-b77b6ef8-withdraw-needs-no-code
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
  address: "0xb77b6ef8cb8e43628e6116e1a7dd8db068615dbc"
  name: "FoMo3Dshort"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb77b6ef8cb8e43628e6116e1a7dd8db068615dbc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 4146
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
  source: "0xb77b6ef8cb8e43628e6116e1a7dd8db068615dbc"
  file: "FoMo3Dshort.sol"
  line: 215
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xb77b6ef8cb8e43628e6116e1a7dd8db068615dbc"
  file: "FoMo3Dshort.sol"
  line: 216
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xb77b6ef8cb8e43628e6116e1a7dd8db068615dbc"
  file: "FoMo3Dshort.sol"
  lines:
  - 502
  - 504
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xb77b6ef8cb8e43628e6116e1a7dd8db068615dbc"
  file: "FoMo3Dshort.sol"
  line: 534
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xb77b6ef8cb8e43628e6116e1a7dd8db068615dbc"
  file: "FoMo3Dshort.sol"
  line: 563
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xb77b6ef8cb8e43628e6116e1a7dd8db068615dbc"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xb77b6ef8cb8e43628e6116e1a7dd8db068615dbc"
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
  call: "0xb77b6ef8cb8e43628e6116e1a7dd8db068615dbc"
  data: "0x3ccfd60b"
  from: "0x018c52b04930bf0a42046b1ee9cbe56133184571"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x018c52b04930bf0a42046b1ee9cbe56133184571"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x018c52b04930bf0a42046b1ee9cbe56133184571"
  is: 265
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xb77b6ef8cb8e43628e6116e1a7dd8db068615dbc"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x018c52b04930bf0a42046b1ee9cbe56133184571"
  is: 96
  says: "the address is player 96 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xb77b6ef8cb8e43628e6116e1a7dd8db068615dbc"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 96
  is:
  - 63082373050781
  - 32139692166152937
  - 0
  says: "player 96 has 0.0322 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xb77b6ef8cb8e43628e6116e1a7dd8db068615dbc"
  data: "0x3ccfd60b"
  from: "0xcb71eb21f53a2f4de0f26dc90518df10be13d1ec"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 104, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xcb71eb21f53a2f4de0f26dc90518df10be13d1ec"
  is: "delegation"
  says: "player 104's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xb77b6ef8cb8e43628e6116e1a7dd8db068615dbc"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xcb71eb21f53a2f4de0f26dc90518df10be13d1ec"
  is: 104
  says: "the delegated address is player 104"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xb77b6ef8cb8e43628e6116e1a7dd8db068615dbc"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 104
  is:
  - 0
  - 12797653238474
  - 0
  says: "player 104 has 0.0000127977 ETH in its vaults"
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

FoMo3Dshort is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xb77b6ef8cb8e43628e6116e1a7dd8db068615dbc#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 96](https://etherscan.io/address/0x018c52b04930bf0a42046b1ee9cbe56133184571), holding 0.0322 ETH, succeeds.
- [Player 104](https://etherscan.io/address/0xcb71eb21f53a2f4de0f26dc90518df10be13d1ec), whose account already holds an EIP-7702 delegation, is refused today with 0.0000127977 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 502-504) carries isHuman, which reads extcodesize of the caller (lines 215-216) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 534 and 563). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 96 (0x018c52b04930bf0a42046b1ee9cbe56133184571), which has no code and has sent 265 transactions, it succeeds. Its vaults: 0.0322 ETH. Player 104 (0xcb71eb21f53a2f4de0f26dc90518df10be13d1ec) already holds an EIP-7702 delegation to 0x69007702764179f14f51cdce752f4f775d74e139 and is refused today with 0.0000127977 ETH in its vaults; 2 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 149 players, 74 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
