---
id: fffultra-8a233644-withdraw-needs-no-code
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
  address: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  name: "FFFultra"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8a233644e464b382a48a3ff4b00752bef73be465#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 233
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
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 226
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 227
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  lines:
  - 513
  - 515
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 545
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 574
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x8a233644e464b382a48a3ff4b00752bef73be465"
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
  call: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  data: "0x3ccfd60b"
  from: "0x4057f863e6d10086c0b35eb17c2f918bb23ec602"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x4057f863e6d10086c0b35eb17c2f918bb23ec602"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x4057f863e6d10086c0b35eb17c2f918bb23ec602"
  is: 39
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x4057f863e6d10086c0b35eb17c2f918bb23ec602"
  is: 9
  says: "the address is player 9 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 9
  is:
  - 23427012099326833
  - 53540921452368776
  - 0
  says: "player 9 has 0.0770 ETH of winnings, dividends and referral rewards to withdraw"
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

FFFultra is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x8a233644e464b382a48a3ff4b00752bef73be465#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 9](https://etherscan.io/address/0x4057f863e6d10086c0b35eb17c2f918bb23ec602), holding 0.0770 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 513-515) carries isHuman, which reads extcodesize of the caller (lines 226-227) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 545 and 574). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 9 (0x4057f863e6d10086c0b35eb17c2f918bb23ec602), which has no code and has sent 39 transactions, it succeeds. Its vaults: 0.0770 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 13 players, 6 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
