---
id: fomo4dsoon-c2748e34-withdraw-needs-no-code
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
  address: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  name: "FoMo4DSoon"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc2748e342411a2b1f84f9fa807d4e1c81365da1c#code
  proxy_of:
  copies: 2
  family: "0x8c352448225aea4cb40f0bddb46d2d26bc383a362a83fb4acc0ad5d6c7bac22b"
  upgradeable: "no"
  admin:
value:
  usd: 3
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
  source: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  file: "FoMo4DSoon.sol"
  line: 186
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  file: "FoMo4DSoon.sol"
  line: 187
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  file: "FoMo4DSoon.sol"
  lines:
  - 469
  - 471
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  file: "FoMo4DSoon.sol"
  line: 501
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  file: "FoMo4DSoon.sol"
  line: 530
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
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
  call: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  data: "0x3ccfd60b"
  from: "0xe9c6f61b80505b211027955df0d45f9c12009da4"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xe9c6f61b80505b211027955df0d45f9c12009da4"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xe9c6f61b80505b211027955df0d45f9c12009da4"
  is: 237
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xe9c6f61b80505b211027955df0d45f9c12009da4"
  is: 103
  says: "the address is player 103 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 103
  is:
  - 322191766769267
  - 680275464212828
  - 0
  says: "player 103 has 0.0010 ETH of winnings, dividends and referral rewards to withdraw"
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

FoMo4DSoon is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xc2748e342411a2b1f84f9fa807d4e1c81365da1c#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 103](https://etherscan.io/address/0xe9c6f61b80505b211027955df0d45f9c12009da4), holding 0.0010 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 469-471) carries isHuman, which reads extcodesize of the caller (lines 186-187) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 501 and 530). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 103 (0xe9c6f61b80505b211027955df0d45f9c12009da4), which has no code and has sent 237 transactions, it succeeds. Its vaults: 0.0010 ETH. The same code runs at 2 addresses at the block: 0xc2748e342411a2b1f84f9fa807d4e1c81365da1c, 0xb8abc1490c4fd684015354d04c34a33c73536db3.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 3 players, 3 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
