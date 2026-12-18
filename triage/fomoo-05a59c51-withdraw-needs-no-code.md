---
id: fomoo-05a59c51-withdraw-needs-no-code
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
  address: "0x05a59c5172152ac21cc5ec2b77656ef25f811c37"
  name: "FOMOO"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x05a59c5172152ac21cc5ec2b77656ef25f811c37#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 200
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
  source: "0x05a59c5172152ac21cc5ec2b77656ef25f811c37"
  file: "FOMOO.sol"
  line: 216
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x05a59c5172152ac21cc5ec2b77656ef25f811c37"
  file: "FOMOO.sol"
  line: 217
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x05a59c5172152ac21cc5ec2b77656ef25f811c37"
  file: "FOMOO.sol"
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
  source: "0x05a59c5172152ac21cc5ec2b77656ef25f811c37"
  file: "FOMOO.sol"
  line: 535
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x05a59c5172152ac21cc5ec2b77656ef25f811c37"
  file: "FOMOO.sol"
  line: 564
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x05a59c5172152ac21cc5ec2b77656ef25f811c37"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x05a59c5172152ac21cc5ec2b77656ef25f811c37"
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
  call: "0x05a59c5172152ac21cc5ec2b77656ef25f811c37"
  data: "0x3ccfd60b"
  from: "0xe565cf461a8d06d43f3e79b62803d403e67f000d"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xe565cf461a8d06d43f3e79b62803d403e67f000d"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xe565cf461a8d06d43f3e79b62803d403e67f000d"
  is: 1
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x05a59c5172152ac21cc5ec2b77656ef25f811c37"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xe565cf461a8d06d43f3e79b62803d403e67f000d"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x05a59c5172152ac21cc5ec2b77656ef25f811c37"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 54832635301061190
  - 0
  says: "player 1 has 0.0548 ETH of winnings, dividends and referral rewards to withdraw"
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

FOMOO is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x05a59c5172152ac21cc5ec2b77656ef25f811c37#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0xe565cf461a8d06d43f3e79b62803d403e67f000d), holding 0.0548 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 503-505) carries isHuman, which reads extcodesize of the caller (lines 216-217) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 535 and 564). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 1 (0xe565cf461a8d06d43f3e79b62803d403e67f000d), which has no code and has sent 1 transactions, it succeeds. Its vaults: 0.0548 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 10 players, 4 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
