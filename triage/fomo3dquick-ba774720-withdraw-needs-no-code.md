---
id: fomo3dquick-ba774720-withdraw-needs-no-code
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
  address: "0xba77472071578e7fa408bb00f9098b2f635ef62b"
  name: "FoMo3Dquick"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xba77472071578e7fa408bb00f9098b2f635ef62b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 245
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
  source: "0xba77472071578e7fa408bb00f9098b2f635ef62b"
  file: "FoMo3Dquick.sol"
  line: 217
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xba77472071578e7fa408bb00f9098b2f635ef62b"
  file: "FoMo3Dquick.sol"
  line: 218
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xba77472071578e7fa408bb00f9098b2f635ef62b"
  file: "FoMo3Dquick.sol"
  lines:
  - 504
  - 506
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xba77472071578e7fa408bb00f9098b2f635ef62b"
  file: "FoMo3Dquick.sol"
  line: 536
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xba77472071578e7fa408bb00f9098b2f635ef62b"
  file: "FoMo3Dquick.sol"
  line: 565
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: no-upgradeto
  selector: "0xba77472071578e7fa408bb00f9098b2f635ef62b"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: "0xba77472071578e7fa408bb00f9098b2f635ef62b"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - upgradeable
- id: no-upgrade
  selector: "0xba77472071578e7fa408bb00f9098b2f635ef62b"
  fn: "upgrade(address,address)"
  absent: true
  says: "the code has no upgrade function"
  for:
  - upgradeable
- id: no-impl-slot
  storage: "0xba77472071578e7fa408bb00f9098b2f635ef62b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: "the EIP-1967 implementation slot is empty"
  for:
  - upgradeable
- id: f4-in-metadata
  bytecode: "0xba77472071578e7fa408bb00f9098b2f635ef62b"
  has: "a165627a7a72305820b259fdb0b85be3660ae021589e8f0c51d1f49db438b4554baaa5120d04bab18f0029"
  says: "the code ends in the compiler's metadata, which holds the one 0xf4 byte the scaffold read as a DELEGATECALL"
  for:
  - upgradeable
  - notes
- id: activated
  call: "0xba77472071578e7fa408bb00f9098b2f635ef62b"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xba77472071578e7fa408bb00f9098b2f635ef62b"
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
  call: "0xba77472071578e7fa408bb00f9098b2f635ef62b"
  data: "0x3ccfd60b"
  from: "0xb39edd421f2d64aa5cdd4655388398b4db8aa619"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xb39edd421f2d64aa5cdd4655388398b4db8aa619"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xb39edd421f2d64aa5cdd4655388398b4db8aa619"
  is: 6
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xba77472071578e7fa408bb00f9098b2f635ef62b"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xb39edd421f2d64aa5cdd4655388398b4db8aa619"
  is: 12
  says: "the address is player 12 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xba77472071578e7fa408bb00f9098b2f635ef62b"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 12
  is:
  - 95754943012485537
  - 509987613671399
  - 54259989849775676
  says: "player 12 has 0.1505 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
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

FoMo3Dquick is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xba77472071578e7fa408bb00f9098b2f635ef62b#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 12](https://etherscan.io/address/0xb39edd421f2d64aa5cdd4655388398b4db8aa619), holding 0.1505 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 504-506) carries isHuman, which reads extcodesize of the caller (lines 217-218) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 536 and 565). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 12 (0xb39edd421f2d64aa5cdd4655388398b4db8aa619), which has no code and has sent 6 transactions, it succeeds. Its vaults: 0.1505 ETH.
- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the compiler metadata at the end of the code. The source has no delegatecall, the code no upgrade selector, and the EIP-1967 implementation slot is empty.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 22 players, 11 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
