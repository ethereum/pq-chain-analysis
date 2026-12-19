---
id: zomo5d-95524cea-withdraw-needs-no-code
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
  address: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  name: "ZoMo5D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x95524cea20f91fcad2c6cc8d6694760c28060088#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 8725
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
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 213
  has: "extcodesize("
  says: "NotContract reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 214
  has: "contract is not accepted"
  says: "NotContract reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  lines:
  - 569
  - 569
  has: "NotContract"
  says: "withdraw carries the NotContract check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 599
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  file: "ZoMo5D.sol"
  line: 629
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "contract is not accepted"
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
  call: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  data: "0x3ccfd60b"
  from: "0xec494f889a8231e016835488852551ffa772d6ef"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xec494f889a8231e016835488852551ffa772d6ef"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xec494f889a8231e016835488852551ffa772d6ef"
  is: 472
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xec494f889a8231e016835488852551ffa772d6ef"
  is: 38
  says: "the address is player 38 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 38
  is:
  - 0
  - 3530692497659982259
  - 0
  says: "player 38 has 3.530692 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  data: "0x3ccfd60b"
  from: "0x153685a03c2025b6825ae164e2ff5681ee487667"
  reverts_with: "contract is not accepted"
  says: "withdraw called by player 71, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x153685a03c2025b6825ae164e2ff5681ee487667"
  is: "delegation"
  says: "player 71's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x153685a03c2025b6825ae164e2ff5681ee487667"
  is: 71
  says: "the delegated address is player 71"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x95524cea20f91fcad2c6cc8d6694760c28060088"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 71
  is:
  - 0
  - 22206378564975
  - 0
  says: "player 71 has 0.000022 ETH in its vaults"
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

ZoMo5D is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again.

## Evidence

- The [verified source](https://etherscan.io/address/0x95524cea20f91fcad2c6cc8d6694760c28060088#code) pays players only in withdraw, whose NotContract check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "contract is not accepted"; [player 38](https://etherscan.io/address/0xec494f889a8231e016835488852551ffa772d6ef), holding 3.530692 ETH, succeeds.
- [Player 71](https://etherscan.io/address/0x153685a03c2025b6825ae164e2ff5681ee487667), whose account already holds an EIP-7702 delegation, is refused today with 0.000022 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (line 569) carries NotContract, which reads extcodesize of the caller (lines 213-214) and reverts with "contract is not accepted" unless it is zero. withdraw pays the player's own address (lines 599 and 629). An EIP-7702 delegation reads as 23 bytes of code and is refused too; an account that takes code for good keeps its vaults here.

### Checks

- At block 26,663,900: withdraw called from WETH reverts with "contract is not accepted"; from player 38 (0xec494f889a8231e016835488852551ffa772d6ef), which has no code and has sent 472 transactions, it succeeds. Its vaults: 3.530692 ETH. Player 71 (0x153685a03c2025b6825ae164e2ff5681ee487667) already holds an EIP-7702 delegation and is refused today with 0.000022 ETH in its vaults; 1 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 101 players, 25 with a balance, 5.379774 ETH owed in all.

### History

- 2026-12-19: found as a selector cousin of carded PQ-26 games and read on #3658; scaffolded by tools/new_finding.py at block 26663900.
