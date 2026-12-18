---
id: fomo3dlong-e19c616f-withdraw-needs-no-code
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
  address: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe19c616ff1efc079792df6b5583d2cf3e6e77d10#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 3905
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
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 194
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 195
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  lines:
  - 480
  - 483
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 512
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 541
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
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
  call: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  data: "0x3ccfd60b"
  from: "0x5632ca98e5788eddb2397757aa82d1ed6171e5ad"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x5632ca98e5788eddb2397757aa82d1ed6171e5ad"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x5632ca98e5788eddb2397757aa82d1ed6171e5ad"
  is: 3557
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x5632ca98e5788eddb2397757aa82d1ed6171e5ad"
  is: 34
  says: "the address is player 34 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 34
  is:
  - 0
  - 26727378280946553
  - 0
  says: "player 34 has 0.0267 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  data: "0x3ccfd60b"
  from: "0x3c84c7285623e7f7539ff60d6f3cf1c3cccd868f"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 24, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x3c84c7285623e7f7539ff60d6f3cf1c3cccd868f"
  is: "delegation"
  says: "player 24's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x3c84c7285623e7f7539ff60d6f3cf1c3cccd868f"
  is: 24
  says: "the delegated address is player 24"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 24
  is:
  - 0
  - 620513082760828
  - 0
  says: "player 24 has 0.0006 ETH in its vaults"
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

- The [verified source](https://etherscan.io/address/0xe19c616ff1efc079792df6b5583d2cf3e6e77d10#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 34](https://etherscan.io/address/0x5632ca98e5788eddb2397757aa82d1ed6171e5ad), holding 0.0267 ETH, succeeds.
- [Player 24](https://etherscan.io/address/0x3c84c7285623e7f7539ff60d6f3cf1c3cccd868f), whose account already holds an EIP-7702 delegation, is refused today with 0.0006 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 480-483) carries isHuman, which reads extcodesize of the caller (lines 194-195) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 512 and 541). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 34 (0x5632ca98e5788eddb2397757aa82d1ed6171e5ad), which has no code and has sent 3557 transactions, it succeeds. Its vaults: 0.0267 ETH. Player 24 (0x3c84c7285623e7f7539ff60d6f3cf1c3cccd868f) already holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b and is refused today with 0.0006 ETH in its vaults; 3 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 100 players, 36 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
