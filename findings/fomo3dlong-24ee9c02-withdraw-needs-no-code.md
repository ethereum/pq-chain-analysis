---
id: fomo3dlong-24ee9c02-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x594a7173a8576611eedde5c4dac93a6e14d56b05"
value:
  usd: 1333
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
  source: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  file: "FoMo3Dlong.sol"
  line: 348
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  file: "FoMo3Dlong.sol"
  line: 349
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  file: "FoMo3Dlong.sol"
  lines:
  - 473
  - 475
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  file: "FoMo3Dlong.sol"
  line: 505
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  file: "FoMo3Dlong.sol"
  line: 534
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: library-delegatecall
  bytecode: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  has: "7354a368853d8b1c398ea4b9c364c24e4dc2d9fcf1635b4ef70b"
  says: "the code's DELEGATECALL goes to a library address fixed in the code (0x54a36885), a public library call"
  for:
  - upgradeable
  - notes
- id: no-upgradeto
  selector: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - upgradeable
- id: no-impl-slot
  storage: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: "the EIP-1967 implementation slot is empty"
  for:
  - upgradeable
- id: owner-powers
  source: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  file: "FoMo3Dlong.sol"
  lines:
  - 1741
  - 1767
  has: "onlyOwner"
  says: "the owner's only game functions are activate and setOtherFomo, which change no code and move no funds"
  for:
  - upgradeable
  - notes
- id: activated
  call: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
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
  call: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  data: "0x3ccfd60b"
  from: "0x2089ca2286f2c97449daf86e74c5e585ac49a17e"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x2089ca2286f2c97449daf86e74c5e585ac49a17e"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x2089ca2286f2c97449daf86e74c5e585ac49a17e"
  is: 623
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x2089ca2286f2c97449daf86e74c5e585ac49a17e"
  is: 427
  says: "the address is player 427 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 427
  is:
  - 812087640000001548
  - 8735440627246741
  - 0
  says: "player 427 has 0.8208 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  data: "0x3ccfd60b"
  from: "0xe567968d6757ae00403606cec41f4aeb12cd8b95"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 464, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xe567968d6757ae00403606cec41f4aeb12cd8b95"
  is: "delegation"
  says: "player 464's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xe567968d6757ae00403606cec41f4aeb12cd8b95"
  is: 464
  says: "the delegated address is player 464"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 464
  is:
  - 0
  - 106700536615736
  - 0
  says: "player 464 has 0.0001 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: owner-read
  call: "0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18"
  fn: "owner()(address)"
  is: "0x594a7173a8576611eedde5c4dac93a6e14d56b05"
  says: "the game's owner is 0x594a7173a8576611eedde5c4dac93a6e14d56b05"
  for:
  - admin
  - notes
- id: library-code
  code: "0x54a368853d8b1c398ea4b9c364c24e4dc2d9fcf1"
  is: "contract"
  bytes: 540
  says: "the DELEGATECALL's target is a 540-byte library contract of its own"
  for:
  - upgradeable
  - notes
- id: library-no-impl-slot
  storage: "0x54a368853d8b1c398ea4b9c364c24e4dc2d9fcf1"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: "the library is no proxy (its EIP-1967 implementation slot is empty)"
  for:
  - upgradeable
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28a8f-bfdb-70f6-81d3-423825400cd4, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: the verified source pays players only in withdraw behind isHuman; a contract caller is refused, a player with 0.82 ETH succeeds, a delegated player is refused, and no upgrade path or owner payout exists."
  claims: "a3b81fd49667891e6ce27b5915caa6f0cdb0737136f464430dc44ea701dd9ae6"
related: []
---

## What happens

FoMo3Dlong is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x24ee9c02fa209c3f5d27f630ce208c193b2fdc18#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 427](https://etherscan.io/address/0x2089ca2286f2c97449daf86e74c5e585ac49a17e), holding 0.8208 ETH, succeeds.
- [Player 464](https://etherscan.io/address/0xe567968d6757ae00403606cec41f4aeb12cd8b95), whose account already holds an EIP-7702 delegation, is refused today with 0.0001 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 473-475) carries isHuman, which reads extcodesize of the caller (lines 348-349) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 505 and 534). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 427 (0x2089ca2286f2c97449daf86e74c5e585ac49a17e), which has no code and has sent 623 transactions, it succeeds. Its vaults: 0.8208 ETH. Player 464 (0xe567968d6757ae00403606cec41f4aeb12cd8b95) already holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b and is refused today with 0.0001 ETH in its vaults; 1 delegated players with a balance in all.
- Upgradeability: the scaffold left it open because of a DELEGATECALL; it goes to a library fixed in the code (0x54a368853d8b1c398ea4b9c364c24e4dc2d9fcf1), the code has no upgrade selector and the EIP-1967 slot is empty. The library itself is a 540-byte contract of its own with an empty EIP-1967 slot, so no proxy stands behind it. The owner (0x594a7173…6b05, read at the block) can only activate the game and link another game.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 209 players, 8 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-18: confirmed; the library behind the DELEGATECALL and the owner were read at the block.
