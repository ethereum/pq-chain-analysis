---
id: pancakeswaplottery-05373d43-claim-needs-no-code
format: 2
title: "Lottery winners who move their account to code cannot claim their WETH"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a winner moves its account to code; then claimTickets, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  name: "PancakeSwapLottery"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x05373d439429817478f641fc3d3f9f8bd2695f5e#code
  proxy_of:
  copies: 3
  family: "0xb37da55f438bfe3455f879565c8fc8341930d4d4d0bdf2c32da296bdb0d88cfc"
  upgradeable: "no"
  admin: "0x70bf63bbb47032c767dbab5505b02a3a69545395"
value:
  usd: 19
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell winning ticket holders to claim their WETH before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: gate-size
  source: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  file: "PancakeSwapLottery.sol"
  line: 1365
  has: "size := extcodesize(_addr)"
  says: "_isContract reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-contract
  source: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  file: "PancakeSwapLottery.sol"
  line: 691
  has: 'require(!_isContract(msg.sender), "Contract not allowed")'
  says: "notContract refuses a caller that has code"
  for:
  - what
  - evidence-1
  - justification
- id: gate-origin
  source: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  file: "PancakeSwapLottery.sol"
  line: 692
  has: 'require(msg.sender == tx.origin, "Proxy contract not allowed")'
  says: "notContract also requires the caller to be the transaction's sender"
  for:
  - notes
- id: claim-gated
  source: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  file: "PancakeSwapLottery.sol"
  lines:
  - 838
  - 842
  has: "notContract"
  says: "claimTickets carries notContract"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: claim-pays
  source: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  file: "PancakeSwapLottery.sol"
  line: 880
  has: "cakeToken.safeTransfer(msg.sender, rewardInCakeToTransfer)"
  says: "claimTickets pays the caller its winnings in the lottery token"
  for:
  - what
  - evidence-2
- id: token
  call: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  fn: "cakeToken()(address)"
  is: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  says: "the lottery token is WETH"
  for:
  - what
  - evidence-2
- id: balance
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  is: 12744271703576002
  says: "the contract holds 0.012744271703576002 WETH at the block"
  for:
  - what
  - evidence-2
- id: lottery
  call: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  fn: "viewLottery(uint256)(uint8,uint256,uint256,uint256,uint256,uint256[6],uint256,uint256[6],uint256[6],uint256,uint256,uint256,uint32)"
  args:
  - 4
  is:
  - 3
  - 1694149955
  - 1694150400
  - 10000000000000
  - 2000
  - [9900, 50, 50, 0, 0, 0]
  - 200
  - [504673159461609600, 12744271703576000, 0, 0, 0, 0]
  - [5, 1, 0, 0, 0, 0]
  - 15
  - 65
  - 2600871776240000000
  - 1808440
  says: "lottery 4 is Claimable with one unclaimed bracket-1 prize of 0.012744271703576 WETH"
  for:
  - what
  - evidence-2
  - notes
- id: claim-coded
  call: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  data: "0xc914914f00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "Contract not allowed"
  says: "claimTickets called from an account with code reverts at the code-size check"
  for:
  - what
  - evidence-3
  - justification
  - action
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - evidence-3
- id: claim-eoa
  call: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  data: "0xc914914f00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  reverts_with: "Length must be >0"
  says: "claimTickets called from an account without code passes the code-size check"
  for:
  - what
  - evidence-3
  - justification
- id: eoa-code
  code: "0x0000000000000000000000000000000000000001"
  is: "empty"
  says: "the calling account has no code"
  for:
  - evidence-3
- id: claim-selector
  selector: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  fn: "claimTickets(uint256,uint256[],uint32[])"
  says: "the contract has the claimTickets function"
  for:
  - what
  - evidence-1
sources:
- who: "skylenet:T-01a2990b-a4fd-7170-99d9-50b6c3a65a1e, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This lottery holds players' ticket money and prizes in WETH and pays winning tickets in claimTickets. That function refuses callers with code and requires the caller to be the transaction's sender. A winner whose account moves to code can no longer claim its WETH, and the code cannot change.

## Evidence

- The [source](https://etherscan.io/address/0x05373d439429817478f641fc3d3f9f8bd2695f5e#code) gates claimTickets with notContract: it refuses callers with code and callers that are not the sender.
- claimTickets pays the caller with safeTransfer; its token is [WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2#code), and the contract holds 0.012744 WETH at the block.
- From a coded account, [claimTickets](https://etherscan.io/address/0x05373d439429817478f641fc3d3f9f8bd2695f5e#code) reverts "Contract not allowed"; from a codeless one it passes the gate.

## Reviewer notes

### Mechanism

The verified source (PancakeSwapLottery.sol) defines notContract at lines 690-694: require(!_isContract(msg.sender), "Contract not allowed") and require(msg.sender == tx.origin, "Proxy contract not allowed"). _isContract (lines 1362-1368) reads extcodesize. claimTickets(uint256,uint256[],uint32[]) at lines 838-883 carries notContract and nonReentrant, checks that msg.sender owns each ticket (line 858), and pays the total with cakeToken.safeTransfer(msg.sender, rewardInCakeToTransfer) (line 880). At the block cakeToken() is WETH (0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2), and lottery 4 is Claimable with one unclaimed bracket-1 prize of 0.012744271703576 WETH, which matches the contract's WETH balance (0.012744271703576002 WETH). recoverWrongTokens and withdrawBank are onlyOwner and pay the owner, so no other function pays a ticket holder. An account that adopts code under EIP-8298 keeps it; an EIP-7702 delegation also reads as code.

### Checks

- Source lines 690-694, 838-842, 880 and 1362-1368.
- At block 26,660,000: claimTickets(4, [], []) from WETH reverts "Contract not allowed"; from 0x0000000000000000000000000000000000000001 (no code) it passes the gate and reverts "Length must be >0". cakeToken() returns WETH; WETH.balanceOf(contract) is 12,744,271,703,576,002 wei (0.012744271703576002 WETH). viewLottery(4) is Claimable with countWinnersPerBracket [5, 1, 0, 0, 0, 0] and cakePerBracket [0.5046731594616096, 0.012744271703576, 0, 0, 0, 0] WETH; the balance equals the bracket-1 prize.
- The code runs at three addresses: 0x05373d439429817478f641fc3d3f9f8bd2695f5e, 0x094970376e18725ceadeb0e00a1ff9d46f2f3112 and 0x7971ec518c7fc18ef02f23f8fb656f5658a03265; only this one holds a priced token at the block.
- eth_getCode at block 26,660,000: 20,187 bytes; not a proxy; owner() is 0x70bf63bbb47032c767dbab5505b02a3a69545395.

### History

- 2026-12-21: filed from the token-holder scan of #3514's CALLER EXTCODESIZE matches on #4207.
