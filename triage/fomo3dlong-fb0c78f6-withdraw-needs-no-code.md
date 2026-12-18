---
id: fomo3dlong-fb0c78f6-withdraw-needs-no-code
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
  address: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1090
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
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 280
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 281
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  lines:
  - 567
  - 569
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 599
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 628
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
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
  call: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  data: "0x3ccfd60b"
  from: "0xb09acbd8127e8fa52f0d973499f5a542a67b62b2"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xb09acbd8127e8fa52f0d973499f5a542a67b62b2"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xb09acbd8127e8fa52f0d973499f5a542a67b62b2"
  is: 12
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xb09acbd8127e8fa52f0d973499f5a542a67b62b2"
  is: 49
  says: "the address is player 49 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 49
  is:
  - 0
  - 171818850983720256
  - 0
  says: "player 49 has 0.1718 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  data: "0x3ccfd60b"
  from: "0xa322bafebb305bf55ead5e03fd6372c2574df6a3"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 77, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xa322bafebb305bf55ead5e03fd6372c2574df6a3"
  is: "delegation"
  says: "player 77's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xa322bafebb305bf55ead5e03fd6372c2574df6a3"
  is: 77
  says: "the delegated address is player 77"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 77
  is:
  - 2722132034366987
  - 4675366398107769
  - 0
  says: "player 77 has 0.0074 ETH in its vaults"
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

- The [verified source](https://etherscan.io/address/0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 49](https://etherscan.io/address/0xb09acbd8127e8fa52f0d973499f5a542a67b62b2), holding 0.1718 ETH, succeeds.
- [Player 77](https://etherscan.io/address/0xa322bafebb305bf55ead5e03fd6372c2574df6a3), whose account already holds an EIP-7702 delegation, is refused today with 0.0074 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 567-569) carries isHuman, which reads extcodesize of the caller (lines 280-281) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 599 and 628). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 49 (0xb09acbd8127e8fa52f0d973499f5a542a67b62b2), which has no code and has sent 12 transactions, it succeeds. Its vaults: 0.1718 ETH. Player 77 (0xa322bafebb305bf55ead5e03fd6372c2574df6a3) already holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b and is refused today with 0.0074 ETH in its vaults; 2 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 81 players, 54 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
