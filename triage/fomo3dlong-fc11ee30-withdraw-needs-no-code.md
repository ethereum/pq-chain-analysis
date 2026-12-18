---
id: fomo3dlong-fc11ee30-withdraw-needs-no-code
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
  address: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfc11ee30936eff859cafe63cf0aaa425c43304a2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 436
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
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
  line: 219
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
  line: 220
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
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
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
  line: 534
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
  line: 563
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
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
  call: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  data: "0x3ccfd60b"
  from: "0xb60f39a5033c6516cf0e530dc9b8708de8622b1c"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xb60f39a5033c6516cf0e530dc9b8708de8622b1c"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xb60f39a5033c6516cf0e530dc9b8708de8622b1c"
  is: 11
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xb60f39a5033c6516cf0e530dc9b8708de8622b1c"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 0
  - 84233863013063182
  - 0
  says: "player 3 has 0.0842 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  data: "0x3ccfd60b"
  from: "0xd4c2bff60efb01d4af528da02fba2c5e7a0424cb"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 4, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xd4c2bff60efb01d4af528da02fba2c5e7a0424cb"
  is: "delegation"
  says: "player 4's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xd4c2bff60efb01d4af528da02fba2c5e7a0424cb"
  is: 4
  says: "the delegated address is player 4"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 4
  is:
  - 0
  - 4750068150802
  - 0
  says: "player 4 has 0.0000047501 ETH in its vaults"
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

FoMo3Dlong is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xfc11ee30936eff859cafe63cf0aaa425c43304a2#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 3](https://etherscan.io/address/0xb60f39a5033c6516cf0e530dc9b8708de8622b1c), holding 0.0842 ETH, succeeds.
- [Player 4](https://etherscan.io/address/0xd4c2bff60efb01d4af528da02fba2c5e7a0424cb), whose account already holds an EIP-7702 delegation, is refused today with 0.0000047501 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 502-504) carries isHuman, which reads extcodesize of the caller (lines 219-220) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 534 and 563). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 3 (0xb60f39a5033c6516cf0e530dc9b8708de8622b1c), which has no code and has sent 11 transactions, it succeeds. Its vaults: 0.0842 ETH. Player 4 (0xd4c2bff60efb01d4af528da02fba2c5e7a0424cb) already holds an EIP-7702 delegation to 0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0 and is refused today with 0.0000047501 ETH in its vaults; 2 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 6 players, 4 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
