---
id: f3dgame-09f3b2e7-withdraw-needs-no-code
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
  address: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  name: "F3DGame"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x09f3b2e744b62eff955a0e4cedadcff2fb923d55#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 218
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
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 216
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 217
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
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
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 535
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  file: "F3DGame.sol"
  line: 564
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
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
  call: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  data: "0x3ccfd60b"
  from: "0x421ef381ec576b1c5f4afc5f6ffaa236df84f61a"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x421ef381ec576b1c5f4afc5f6ffaa236df84f61a"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x421ef381ec576b1c5f4afc5f6ffaa236df84f61a"
  is: 41
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x421ef381ec576b1c5f4afc5f6ffaa236df84f61a"
  is: 7
  says: "the address is player 7 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x09f3b2e744b62eff955a0e4cedadcff2fb923d55"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 7
  is:
  - 0
  - 76128315190211956
  - 0
  says: "player 7 has 0.0761 ETH of winnings, dividends and referral rewards to withdraw"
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

F3DGame is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x09f3b2e744b62eff955a0e4cedadcff2fb923d55#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 7](https://etherscan.io/address/0x421ef381ec576b1c5f4afc5f6ffaa236df84f61a), holding 0.0761 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 503-505) carries isHuman, which reads extcodesize of the caller (lines 216-217) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 535 and 564). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 7 (0x421ef381ec576b1c5f4afc5f6ffaa236df84f61a), which has no code and has sent 41 transactions, it succeeds. Its vaults: 0.0761 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 24 players, 10 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
