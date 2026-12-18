---
id: supercard-a8a259af-withdraw-needs-no-code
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
  address: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  name: "SuperCard"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1035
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
  source: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  file: "SuperCard.sol"
  line: 235
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  file: "SuperCard.sol"
  line: 236
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  file: "SuperCard.sol"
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
  source: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  file: "SuperCard.sol"
  line: 560
  has: "plyr_[_pID].addr.transfer(ethout);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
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
  call: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  data: "0x3ccfd60b"
  from: "0x97a2cb22138fa65e2a22c1ec67fe57bae5c8dfb3"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x97a2cb22138fa65e2a22c1ec67fe57bae5c8dfb3"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x97a2cb22138fa65e2a22c1ec67fe57bae5c8dfb3"
  is: 9
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x97a2cb22138fa65e2a22c1ec67fe57bae5c8dfb3"
  is: 18
  says: "the address is player 18 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 18
  is:
  - 222854169990066562
  - 15534270746140911
  - 0
  says: "player 18 has 0.2384 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  data: "0x3ccfd60b"
  from: "0x961a78c7ba9bbade8e37dc7248d935e1477ad7b4"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 10, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x961a78c7ba9bbade8e37dc7248d935e1477ad7b4"
  is: "delegation"
  says: "player 10's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x961a78c7ba9bbade8e37dc7248d935e1477ad7b4"
  is: 10
  says: "the delegated address is player 10"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 10
  is:
  - 0
  - 250466622761267120
  - 0
  says: "player 10 has 0.2505 ETH in its vaults"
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

SuperCard is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 18](https://etherscan.io/address/0x97a2cb22138fa65e2a22c1ec67fe57bae5c8dfb3), holding 0.2384 ETH, succeeds.
- [Player 10](https://etherscan.io/address/0x961a78c7ba9bbade8e37dc7248d935e1477ad7b4), whose account already holds an EIP-7702 delegation, is refused today with 0.2505 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 504-506) carries isHuman, which reads extcodesize of the caller (lines 235-236) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (line 560). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 18 (0x97a2cb22138fa65e2a22c1ec67fe57bae5c8dfb3), which has no code and has sent 9 transactions, it succeeds. Its vaults: 0.2384 ETH. Player 10 (0x961a78c7ba9bbade8e37dc7248d935e1477ad7b4) already holds an EIP-7702 delegation to 0x0727ca41efc85f75cef26ee48f825893b4836786 and is refused today with 0.2505 ETH in its vaults; 1 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 41 players, 2 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
