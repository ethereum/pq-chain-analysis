---
id: fullfomo-820dfa17-withdraw-needs-no-code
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
  address: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  name: "FullFOMO"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x820dfa17d30f938dc2c172b716630a06ec759d99#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 10422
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
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 207
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 208
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  lines:
  - 494
  - 496
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 526
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 555
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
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
  call: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  data: "0x3ccfd60b"
  from: "0xf54910b52f6bd1c872232811b0437dab4da3f708"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xf54910b52f6bd1c872232811b0437dab4da3f708"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xf54910b52f6bd1c872232811b0437dab4da3f708"
  is: 39
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xf54910b52f6bd1c872232811b0437dab4da3f708"
  is: 181
  says: "the address is player 181 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 181
  is:
  - 0
  - 629080584758277584
  - 0
  says: "player 181 has 0.6291 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  data: "0x3ccfd60b"
  from: "0xe2122273ba002ce54550f766c26ea0ab1c382909"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 96, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xe2122273ba002ce54550f766c26ea0ab1c382909"
  is: "delegation"
  says: "player 96's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xe2122273ba002ce54550f766c26ea0ab1c382909"
  is: 96
  says: "the delegated address is player 96"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 96
  is:
  - 0
  - 14097852300748058
  - 0
  says: "player 96 has 0.0141 ETH in its vaults"
  for:
  - evidence-3
  - notes
sources:
- who: "x"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

FullFOMO is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x820dfa17d30f938dc2c172b716630a06ec759d99#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 181](https://etherscan.io/address/0xf54910b52f6bd1c872232811b0437dab4da3f708), holding 0.6291 ETH, succeeds.
- [Player 96](https://etherscan.io/address/0xe2122273ba002ce54550f766c26ea0ab1c382909), whose account already holds an EIP-7702 delegation, is refused today with 0.0141 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 494-496) carries isHuman, which reads extcodesize of the caller (lines 207-208) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 526 and 555). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 181 (0xf54910b52f6bd1c872232811b0437dab4da3f708), which has no code and has sent 39 transactions, it succeeds. Its vaults: 0.6291 ETH. Player 96 (0xe2122273ba002ce54550f766c26ea0ab1c382909) already holds an EIP-7702 delegation to 0x80296ff8d1ed46f8e3c7992664d13b833504c2bb and is refused today with 0.0141 ETH in its vaults; 7 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 345 players, 240 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
