---
id: star3dlong-4d2c5308-withdraw-needs-no-code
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
  address: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  name: "Star3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 10130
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
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  line: 273
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  line: 274
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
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
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  line: 590
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  line: 618
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: no-upgradeto
  selector: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - upgradeable
- id: no-upgrade
  selector: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  fn: "upgrade(address,address)"
  absent: true
  says: "the code has no upgrade function"
  for:
  - upgradeable
- id: no-impl-slot
  storage: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: "the EIP-1967 implementation slot is empty"
  for:
  - upgradeable
- id: f4-in-metadata
  bytecode: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  has: "a165627a7a723058202a2af0a428520c8802942e41af26ac3c5984d3da44e59f63e6075ed55b2b97f40029"
  says: "the code ends in the compiler's metadata, which holds the one 0xf4 byte the scaffold read as a DELEGATECALL"
  for:
  - upgradeable
  - notes
- id: activated
  call: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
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
  call: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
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
  call: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8"
  is: 49
  says: "the address is player 49 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 49
  is:
  - 3277481212208532156
  - 2131434040267585
  - 0
  says: "player 49 has 3.2796 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  data: "0x3ccfd60b"
  from: "0x683da9df7377d3ffbfa7e2d7713c88f74e5e9bd8"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 62, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x683da9df7377d3ffbfa7e2d7713c88f74e5e9bd8"
  is: "delegation"
  says: "player 62's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x683da9df7377d3ffbfa7e2d7713c88f74e5e9bd8"
  is: 62
  says: "the delegated address is player 62"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 62
  is:
  - 0
  - 307861352671354
  - 0
  says: "player 62 has 0.0003 ETH in its vaults"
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

- The [verified source](https://etherscan.io/address/0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 49](https://etherscan.io/address/0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8), holding 3.2796 ETH, succeeds.
- [Player 62](https://etherscan.io/address/0x683da9df7377d3ffbfa7e2d7713c88f74e5e9bd8), whose account already holds an EIP-7702 delegation, is refused today with 0.0003 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 558-560) carries isHuman, which reads extcodesize of the caller (lines 273-274) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 590 and 618). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 49 (0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8), which has no code and has sent 314 transactions, it succeeds. Its vaults: 3.2796 ETH. Player 62 (0x683da9df7377d3ffbfa7e2d7713c88f74e5e9bd8) already holds an EIP-7702 delegation to 0x88cf071b4bf5facab6712070a671f71282188d46 and is refused today with 0.0003 ETH in its vaults; 1 delegated players with a balance in all.
- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the compiler metadata at the end of the code. The source has no delegatecall, the code no upgrade selector, and the EIP-1967 implementation slot is empty.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 68 players, 47 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
