---
id: fomo3dshort-ec4e41ff-withdraw-needs-no-code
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
  address: "0xec4e41ffc9e17aa71b7ddcc5c1c6e9960a70a11c"
  name: "FoMo3Dshort"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xec4e41ffc9e17aa71b7ddcc5c1c6e9960a70a11c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2558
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
  source: "0xec4e41ffc9e17aa71b7ddcc5c1c6e9960a70a11c"
  file: "FoMo3Dshort.sol"
  line: 216
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xec4e41ffc9e17aa71b7ddcc5c1c6e9960a70a11c"
  file: "FoMo3Dshort.sol"
  line: 217
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xec4e41ffc9e17aa71b7ddcc5c1c6e9960a70a11c"
  file: "FoMo3Dshort.sol"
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
  source: "0xec4e41ffc9e17aa71b7ddcc5c1c6e9960a70a11c"
  file: "FoMo3Dshort.sol"
  line: 535
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xec4e41ffc9e17aa71b7ddcc5c1c6e9960a70a11c"
  file: "FoMo3Dshort.sol"
  line: 564
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xec4e41ffc9e17aa71b7ddcc5c1c6e9960a70a11c"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xec4e41ffc9e17aa71b7ddcc5c1c6e9960a70a11c"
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
  call: "0xec4e41ffc9e17aa71b7ddcc5c1c6e9960a70a11c"
  data: "0x3ccfd60b"
  from: "0x1cb84ce6365592c63ff3242a4cc9a50cfc31fa0b"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x1cb84ce6365592c63ff3242a4cc9a50cfc31fa0b"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x1cb84ce6365592c63ff3242a4cc9a50cfc31fa0b"
  is: 92
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xec4e41ffc9e17aa71b7ddcc5c1c6e9960a70a11c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x1cb84ce6365592c63ff3242a4cc9a50cfc31fa0b"
  is: 613
  says: "the address is player 613 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xec4e41ffc9e17aa71b7ddcc5c1c6e9960a70a11c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 613
  is:
  - 0
  - 0
  - 184207500000000000
  says: "player 613 has 0.1842 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xec4e41ffc9e17aa71b7ddcc5c1c6e9960a70a11c"
  data: "0x3ccfd60b"
  from: "0xe567968d6757ae00403606cec41f4aeb12cd8b95"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 659, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xe567968d6757ae00403606cec41f4aeb12cd8b95"
  is: "delegation"
  says: "player 659's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xec4e41ffc9e17aa71b7ddcc5c1c6e9960a70a11c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xe567968d6757ae00403606cec41f4aeb12cd8b95"
  is: 659
  says: "the delegated address is player 659"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xec4e41ffc9e17aa71b7ddcc5c1c6e9960a70a11c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 659
  is:
  - 172770988417525
  - 0
  - 0
  says: "player 659 has 0.0002 ETH in its vaults"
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

- The [verified source](https://etherscan.io/address/0xec4e41ffc9e17aa71b7ddcc5c1c6e9960a70a11c#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 613](https://etherscan.io/address/0x1cb84ce6365592c63ff3242a4cc9a50cfc31fa0b), holding 0.1842 ETH, succeeds.
- [Player 659](https://etherscan.io/address/0xe567968d6757ae00403606cec41f4aeb12cd8b95), whose account already holds an EIP-7702 delegation, is refused today with 0.0002 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 503-505) carries isHuman, which reads extcodesize of the caller (lines 216-217) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 535 and 564). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 613 (0x1cb84ce6365592c63ff3242a4cc9a50cfc31fa0b), which has no code and has sent 92 transactions, it succeeds. Its vaults: 0.1842 ETH. Player 659 (0xe567968d6757ae00403606cec41f4aeb12cd8b95) already holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b and is refused today with 0.0002 ETH in its vaults; 1 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 102 players, 10 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
