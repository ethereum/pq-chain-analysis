---
id: fomo3dworld-f1ae594c-withdraw-needs-no-code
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
  address: "0xf1ae594cefee0bf519f227f3262ee2a851b14b9a"
  name: "FoMo3DWorld"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf1ae594cefee0bf519f227f3262ee2a851b14b9a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb776ccf30a718b83ded3445000cdcd40d9d2a496"
value:
  usd: 3079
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
  source: "0xf1ae594cefee0bf519f227f3262ee2a851b14b9a"
  file: "FoMo3DWorld.sol"
  line: 478
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xf1ae594cefee0bf519f227f3262ee2a851b14b9a"
  file: "FoMo3DWorld.sol"
  line: 479
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xf1ae594cefee0bf519f227f3262ee2a851b14b9a"
  file: "FoMo3DWorld.sol"
  lines:
  - 761
  - 763
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xf1ae594cefee0bf519f227f3262ee2a851b14b9a"
  file: "FoMo3DWorld.sol"
  line: 793
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xf1ae594cefee0bf519f227f3262ee2a851b14b9a"
  file: "FoMo3DWorld.sol"
  line: 822
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xf1ae594cefee0bf519f227f3262ee2a851b14b9a"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xf1ae594cefee0bf519f227f3262ee2a851b14b9a"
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
  call: "0xf1ae594cefee0bf519f227f3262ee2a851b14b9a"
  data: "0x3ccfd60b"
  from: "0x064fd3d828d84434b09327bf93615db20117b7a3"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x064fd3d828d84434b09327bf93615db20117b7a3"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x064fd3d828d84434b09327bf93615db20117b7a3"
  is: 58
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xf1ae594cefee0bf519f227f3262ee2a851b14b9a"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x064fd3d828d84434b09327bf93615db20117b7a3"
  is: 182
  says: "the address is player 182 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xf1ae594cefee0bf519f227f3262ee2a851b14b9a"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 182
  is:
  - 99522526365223354
  - 565033601739235915
  - 0
  says: "player 182 has 0.6646 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xf1ae594cefee0bf519f227f3262ee2a851b14b9a"
  data: "0x3ccfd60b"
  from: "0x7c9095416fe8d08b07cc08e295102d82d2cb0929"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 3, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x7c9095416fe8d08b07cc08e295102d82d2cb0929"
  is: "delegation"
  says: "player 3's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xf1ae594cefee0bf519f227f3262ee2a851b14b9a"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x7c9095416fe8d08b07cc08e295102d82d2cb0929"
  is: 3
  says: "the delegated address is player 3"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xf1ae594cefee0bf519f227f3262ee2a851b14b9a"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 0
  - 0
  - 15107885194394
  says: "player 3 has 0.0000151079 ETH in its vaults"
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

FoMo3DWorld is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xf1ae594cefee0bf519f227f3262ee2a851b14b9a#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 182](https://etherscan.io/address/0x064fd3d828d84434b09327bf93615db20117b7a3), holding 0.6646 ETH, succeeds.
- [Player 3](https://etherscan.io/address/0x7c9095416fe8d08b07cc08e295102d82d2cb0929), whose account already holds an EIP-7702 delegation, is refused today with 0.0000151079 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 761-763) carries isHuman, which reads extcodesize of the caller (lines 478-479) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 793 and 822). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 182 (0x064fd3d828d84434b09327bf93615db20117b7a3), which has no code and has sent 58 transactions, it succeeds. Its vaults: 0.6646 ETH. Player 3 (0x7c9095416fe8d08b07cc08e295102d82d2cb0929) already holds an EIP-7702 delegation to 0x0727ca41efc85f75cef26ee48f825893b4836786 and is refused today with 0.0000151079 ETH in its vaults; 2 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 191 players, 51 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
