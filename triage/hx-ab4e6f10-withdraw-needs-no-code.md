---
id: hx-ab4e6f10-withdraw-needs-no-code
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
  address: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  name: "HX"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xab4e6f106fff4e80f8d0689c61d235fc430f629e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 6936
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
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 216
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 217
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  lines:
  - 503
  - 505
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 535
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 564
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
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
  call: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  data: "0x3ccfd60b"
  from: "0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8"
  is: 314
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8"
  is: 16
  says: "the address is player 16 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 16
  is:
  - 3896114088433744122
  - 701525788867084
  - 0
  says: "player 16 has 3.8968 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  data: "0x3ccfd60b"
  from: "0x4f7121f7a66324d18b3ad2177a1265edb1c5f79c"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 10, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x4f7121f7a66324d18b3ad2177a1265edb1c5f79c"
  is: "delegation"
  says: "player 10's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x4f7121f7a66324d18b3ad2177a1265edb1c5f79c"
  is: 10
  says: "the delegated address is player 10"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 10
  is:
  - 0
  - 0
  - 3750000000000
  says: "player 10 has 0.00000375 ETH in its vaults"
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

HX is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xab4e6f106fff4e80f8d0689c61d235fc430f629e#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 16](https://etherscan.io/address/0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8), holding 3.8968 ETH, succeeds.
- [Player 10](https://etherscan.io/address/0x4f7121f7a66324d18b3ad2177a1265edb1c5f79c), whose account already holds an EIP-7702 delegation, is refused today with 0.00000375 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 503-505) carries isHuman, which reads extcodesize of the caller (lines 216-217) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 535 and 564). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 16 (0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8), which has no code and has sent 314 transactions, it succeeds. Its vaults: 3.8968 ETH. Player 10 (0x4f7121f7a66324d18b3ad2177a1265edb1c5f79c) already holds an EIP-7702 delegation to 0x0727ca41efc85f75cef26ee48f825893b4836786 and is refused today with 0.00000375 ETH in its vaults; 1 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 30 players, 11 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
