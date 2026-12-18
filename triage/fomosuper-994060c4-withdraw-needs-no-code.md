---
id: fomosuper-994060c4-withdraw-needs-no-code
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
  address: "0x994060c48c9b2ef77b99381926a848aef9ef4f10"
  name: "FomoSuper"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x994060c48c9b2ef77b99381926a848aef9ef4f10#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 12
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
  source: "0x994060c48c9b2ef77b99381926a848aef9ef4f10"
  file: "FomoSuper.sol"
  line: 218
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x994060c48c9b2ef77b99381926a848aef9ef4f10"
  file: "FomoSuper.sol"
  line: 219
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x994060c48c9b2ef77b99381926a848aef9ef4f10"
  file: "FomoSuper.sol"
  lines:
  - 505
  - 507
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x994060c48c9b2ef77b99381926a848aef9ef4f10"
  file: "FomoSuper.sol"
  line: 537
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x994060c48c9b2ef77b99381926a848aef9ef4f10"
  file: "FomoSuper.sol"
  line: 566
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: no-upgradeto
  selector: "0x994060c48c9b2ef77b99381926a848aef9ef4f10"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: "0x994060c48c9b2ef77b99381926a848aef9ef4f10"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - upgradeable
- id: no-upgrade
  selector: "0x994060c48c9b2ef77b99381926a848aef9ef4f10"
  fn: "upgrade(address,address)"
  absent: true
  says: "the code has no upgrade function"
  for:
  - upgradeable
- id: no-impl-slot
  storage: "0x994060c48c9b2ef77b99381926a848aef9ef4f10"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: "the EIP-1967 implementation slot is empty"
  for:
  - upgradeable
- id: f4-in-metadata
  bytecode: "0x994060c48c9b2ef77b99381926a848aef9ef4f10"
  has: "a165627a7a72305820ad414b03158d825c02371d40f956b4a35bc4f4f29fbea4ef6dba9080a578de640029"
  says: "the code ends in the compiler's metadata, which holds the one 0xf4 byte the scaffold read as a DELEGATECALL"
  for:
  - upgradeable
  - notes
- id: activated
  call: "0x994060c48c9b2ef77b99381926a848aef9ef4f10"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x994060c48c9b2ef77b99381926a848aef9ef4f10"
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
  call: "0x994060c48c9b2ef77b99381926a848aef9ef4f10"
  data: "0x3ccfd60b"
  from: "0xbd5932f5bf1de56965e973056ea61509034284d1"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xbd5932f5bf1de56965e973056ea61509034284d1"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xbd5932f5bf1de56965e973056ea61509034284d1"
  is: 27
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x994060c48c9b2ef77b99381926a848aef9ef4f10"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xbd5932f5bf1de56965e973056ea61509034284d1"
  is: 685
  says: "the address is player 685 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x994060c48c9b2ef77b99381926a848aef9ef4f10"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 685
  is:
  - 1968000000000007
  - 6457999999999984
  - 0
  says: "player 685 has 0.0084 ETH of winnings, dividends and referral rewards to withdraw"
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

FomoSuper is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x994060c48c9b2ef77b99381926a848aef9ef4f10#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 685](https://etherscan.io/address/0xbd5932f5bf1de56965e973056ea61509034284d1), holding 0.0084 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 505-507) carries isHuman, which reads extcodesize of the caller (lines 218-219) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 537 and 566). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 685 (0xbd5932f5bf1de56965e973056ea61509034284d1), which has no code and has sent 27 transactions, it succeeds. Its vaults: 0.0084 ETH.
- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the compiler metadata at the end of the code. The source has no delegatecall, the code no upgrade selector, and the EIP-1967 implementation slot is empty.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 6 players, 2 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
