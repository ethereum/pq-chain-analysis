---
id: ratscam-8a883a20-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  name: "RatScam"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8a883a20940870dc055f2070ac8ec847ed2d9918#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 52802
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  line: 175
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  line: 176
  has: "non smart contract address only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  lines:
  - 442
  - 444
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  line: 471
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  line: 499
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "non smart contract address only"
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
  call: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  data: "0x3ccfd60b"
  from: "0x880a626997420e430f22afe2a98a2b942fc40e1e"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x880a626997420e430f22afe2a98a2b942fc40e1e"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x880a626997420e430f22afe2a98a2b942fc40e1e"
  is: 17
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x880a626997420e430f22afe2a98a2b942fc40e1e"
  is: 107
  says: "the address is player 107 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 107
  is:
  - 0
  - 3157721823026456102
  - 0
  says: "player 107 has 3.157722 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  data: "0x3ccfd60b"
  from: "0x843f2c19bc6df9e32b482e2f9ad6c078001088b1"
  reverts_with: "non smart contract address only"
  says: "withdraw called by player 567, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x843f2c19bc6df9e32b482e2f9ad6c078001088b1"
  is: "delegation"
  says: "player 567's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x843f2c19bc6df9e32b482e2f9ad6c078001088b1"
  is: 567
  says: "the delegated address is player 567"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 567
  is:
  - 0
  - 45667693064320484
  - 0
  says: "player 567 has 0.045668 ETH in its vaults"
  for:
  - evidence-3
  - notes
sources:
- who: "CPerezz:01a28342, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

RatScam is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again.

## Evidence

- The [verified source](https://etherscan.io/address/0x8a883a20940870dc055f2070ac8ec847ed2d9918#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "non smart contract address only"; [player 107](https://etherscan.io/address/0x880a626997420e430f22afe2a98a2b942fc40e1e), holding 3.157722 ETH, succeeds.
- [Player 567](https://etherscan.io/address/0x843f2c19bc6df9e32b482e2f9ad6c078001088b1), whose account already holds an EIP-7702 delegation, is refused today with 0.045668 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 442-444) carries isHuman, which reads extcodesize of the caller (lines 175-176) and reverts with "non smart contract address only" unless it is zero. withdraw pays the player's own address (lines 471 and 499). An EIP-7702 delegation reads as 23 bytes of code and is refused too; an account that takes code for good keeps its vaults here.

### Checks

- At block 26,663,900: withdraw called from WETH reverts with "non smart contract address only"; from player 107 (0x880a626997420e430f22afe2a98a2b942fc40e1e), which has no code and has sent 17 transactions, it succeeds. Its vaults: 3.157722 ETH. Player 567 (0x843f2c19bc6df9e32b482e2f9ad6c078001088b1) already holds an EIP-7702 delegation and is refused today with 0.045668 ETH in its vaults; 11 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 1385 players, 813 with a balance, 33.706634 ETH owed in all.

### History

- 2026-12-19: found as a selector cousin of carded PQ-26 games and read on #3658; scaffolded by tools/new_finding.py at block 26663900.
