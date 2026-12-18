---
id: star3dlong-df100fa9-withdraw-needs-no-code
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
  address: "0xdf100fa9a871669f1c99649fe7852ff45228a83b"
  name: "Star3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdf100fa9a871669f1c99649fe7852ff45228a83b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1849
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
  source: "0xdf100fa9a871669f1c99649fe7852ff45228a83b"
  file: "Star3Dlong.sol"
  line: 273
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xdf100fa9a871669f1c99649fe7852ff45228a83b"
  file: "Star3Dlong.sol"
  line: 274
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xdf100fa9a871669f1c99649fe7852ff45228a83b"
  file: "Star3Dlong.sol"
  lines:
  - 558
  - 560
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xdf100fa9a871669f1c99649fe7852ff45228a83b"
  file: "Star3Dlong.sol"
  line: 590
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xdf100fa9a871669f1c99649fe7852ff45228a83b"
  file: "Star3Dlong.sol"
  line: 618
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xdf100fa9a871669f1c99649fe7852ff45228a83b"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xdf100fa9a871669f1c99649fe7852ff45228a83b"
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
  call: "0xdf100fa9a871669f1c99649fe7852ff45228a83b"
  data: "0x3ccfd60b"
  from: "0x15d1d50d2e74e679679bb6ddca3ebddfe9ff9c73"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x15d1d50d2e74e679679bb6ddca3ebddfe9ff9c73"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x15d1d50d2e74e679679bb6ddca3ebddfe9ff9c73"
  is: 13
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xdf100fa9a871669f1c99649fe7852ff45228a83b"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x15d1d50d2e74e679679bb6ddca3ebddfe9ff9c73"
  is: 131
  says: "the address is player 131 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xdf100fa9a871669f1c99649fe7852ff45228a83b"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 131
  is:
  - 0
  - 300386349315675060
  - 0
  says: "player 131 has 0.3004 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xdf100fa9a871669f1c99649fe7852ff45228a83b"
  data: "0x3ccfd60b"
  from: "0x295a522b345a6e3f1e993b8db992afa933737840"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 106, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x295a522b345a6e3f1e993b8db992afa933737840"
  is: "delegation"
  says: "player 106's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xdf100fa9a871669f1c99649fe7852ff45228a83b"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x295a522b345a6e3f1e993b8db992afa933737840"
  is: 106
  says: "the delegated address is player 106"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xdf100fa9a871669f1c99649fe7852ff45228a83b"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 106
  is:
  - 0
  - 53103176911087
  - 0
  says: "player 106 has 0.0000531032 ETH in its vaults"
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

Star3Dlong is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xdf100fa9a871669f1c99649fe7852ff45228a83b#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 131](https://etherscan.io/address/0x15d1d50d2e74e679679bb6ddca3ebddfe9ff9c73), holding 0.3004 ETH, succeeds.
- [Player 106](https://etherscan.io/address/0x295a522b345a6e3f1e993b8db992afa933737840), whose account already holds an EIP-7702 delegation, is refused today with 0.0000531032 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 558-560) carries isHuman, which reads extcodesize of the caller (lines 273-274) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 590 and 618). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 131 (0x15d1d50d2e74e679679bb6ddca3ebddfe9ff9c73), which has no code and has sent 13 transactions, it succeeds. Its vaults: 0.3004 ETH. Player 106 (0x295a522b345a6e3f1e993b8db992afa933737840) already holds an EIP-7702 delegation to 0x7570fd41cbec8ecd46758c6c107248cf022de8f9 and is refused today with 0.0000531032 ETH in its vaults; 11 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 249 players, 85 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
