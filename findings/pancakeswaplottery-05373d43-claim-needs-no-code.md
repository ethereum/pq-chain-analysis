---
id: pancakeswaplottery-05373d43-claim-needs-no-code
format: 2
title: "Lottery winners who move their account to code cannot claim their WETH"
status: confirmed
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
  family: '0xb37da55f438bfe3455f879565c8fc8341930d4d4d0bdf2c32da296bdb0d88cfc'
  upgradeable: "no"
  admin: "0x70bf63bbb47032c767dbab5505b02a3a69545395"
value:
  usd: 19
  whose: mixed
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
  says: "lottery 4 is Claimable, with six winning tickets: five in bracket 0 and one in bracket 1"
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
- id: current
  call: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  fn: "viewCurrentLotteryId()(uint256)"
  is: 4
  says: "lottery 4 is the current lottery"
  for:
  - notes
- id: winners-claimed
  call: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  data: "0x8fc3539a00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000150000000000000000000000000000000000000000000000000000000000000021000000000000000000000000000000000000000000000000000000000000002d00000000000000000000000000000000000000000000000000000000000000320000000000000000000000000000000000000000000000000000000000000040"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000127ac80000000000000000000000000000000000000000000000000000000000199b3c000000000000000000000000000000000000000000000000000000000011ab020000000000000000000000000000000000000000000000000000000000154bae00000000000000000000000000000000000000000000000000000000001dd06200000000000000000000000000000000000000000000000000000000001dffb00000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  says: "the six tickets whose numbers match lottery 4's final number are all claimed (their owner is cleared)"
  for:
  - notes
- id: pending-injection
  call: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  fn: "pendingInjectionNextLottery()(uint256)"
  is: 12744271703576000
  says: "the WETH held is the next lottery's seed, carried over from lottery 4"
  for:
  - notes
- id: auto-injection
  source: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  file: "PancakeSwapLottery.sol"
  lines:
  - 978
  - 981
  has: "pendingInjectionNextLottery = amountToWithdrawToTreasury;"
  says: "on a draw with auto-injection, the unwon share seeds the next lottery instead of going to the treasury"
  for:
  - notes
- id: operator
  call: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  fn: "operatorAddress()(address)"
  is: "0x70bf63bbb47032c767dbab5505b02a3a69545395"
  says: "the operator, who starts and draws lotteries, is the owner"
  for:
  - notes
- id: operator-live
  nonce: "0x70bf63bbb47032c767dbab5505b02a3a69545395"
  min: 45
  says: "the operator has sent 45 transactions, so it is live"
  for:
  - notes
- id: seed-start
  source: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  file: "PancakeSwapLottery.sol"
  line: 1070
  has: "amountCollectedInCake: pendingInjectionNextLottery,"
  says: "a new lottery starts with the previous lottery's carried-over share"
  for:
  - whose
- id: tickets-add
  source: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  file: "PancakeSwapLottery.sol"
  line: 805
  has: "_lotteries[_lotteryId].amountCollectedInCake += amountCakeToTransfer;"
  says: "ticket purchases add the buyers' WETH to the pot"
  for:
  - whose
- id: inject-add
  source: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  file: "PancakeSwapLottery.sol"
  lines:
  - 1003
  - 1007
  has: "onlyOwnerOrInjector"
  says: "injectFunds adds WETH only from the owner or the injector the owner sets"
  for:
  - whose
- id: lot1
  call: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  fn: "viewLottery(uint256)(uint8,uint256,uint256,uint256,uint256,uint256[6],uint256,uint256[6],uint256[6],uint256,uint256,uint256,uint32)"
  args:
  - 1
  is:
  - 3
  - 1694106779
  - 1694106779
  - 0
  - 0
  - [250, 375, 625, 1250, 2500, 5000]
  - 2000
  - [0, 0, 0, 0, 0, 0]
  - [0, 0, 0, 0, 0, 0]
  - 0
  - 0
  - 0
  - 1000000
  says: "lottery 1 collected nothing, so lottery 2 started with no seed"
  for:
  - whose
  - notes
- id: lot2
  call: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  fn: "viewLottery(uint256)(uint8,uint256,uint256,uint256,uint256,uint256[6],uint256,uint256[6],uint256[6],uint256,uint256,uint256,uint32)"
  args:
  - 2
  is:
  - 3
  - 1694107871
  - 1694134800
  - 3000000000000000
  - 2000
  - [2000, 3000, 5000, 0, 0, 0]
  - 1800
  - [221121090666666666, 0, 0, 0, 0, 0]
  - [3, 0, 0, 0, 0, 0]
  - 0
  - 15
  - 4044898000000000000
  - 1983558
  says: "lottery 2 collected 4.044898 WETH from 15 tickets at 0.003 WETH, so at least 3.999 WETH was injected"
  for:
  - whose
  - notes
- id: lot2-owner
  call: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  data: "0x05531eeb00000000000000000000000070bf63bbb47032c767dbab5505b02a3a69545395000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064"
  is: "0x000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "the owner holds none of lottery 2's tickets"
  for:
  - whose
  - notes
- id: lot3
  call: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  fn: "viewLottery(uint256)(uint8,uint256,uint256,uint256,uint256,uint256[6],uint256,uint256[6],uint256[6],uint256,uint256,uint256,uint32)"
  args:
  - 3
  is:
  - 3
  - 1694148959
  - 1694149380
  - 10000000000000
  - 2000
  - [9900, 50, 50, 0, 0, 0]
  - 200
  - [0, 0, 0, 0, 0, 0]
  - [0, 0, 0, 0, 0, 0]
  - 15
  - 15
  - 2653453088000000000
  - 1711048
  says: "lottery 3 sold no ticket; its pot is lottery 2's carry-over"
  for:
  - whose
  - notes
- id: lot4-owner
  call: "0x05373d439429817478f641fc3d3f9f8bd2695f5e"
  data: "0x05531eeb00000000000000000000000070bf63bbb47032c767dbab5505b02a3a69545395000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064"
  is: "0x000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "the owner holds none of lottery 4's 50 tickets"
  for:
  - whose
  - notes
sources:
- who: "skylenet:T-01a2990b-a4fd-7170-99d9-50b6c3a65a1e, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2928c-d8d3-756a-8dd2-ccfc38726bc7, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimTickets is the only payout and carries notContract; whose mixed: lottery 2's pot was >=3.999 WETH injection by the operator side, with tickets none the owner's (lot2, lot2-owner, lot4-owner)"
  claims: "0c1c71c6a1c98a0102cf4c91a37ae57f92b46a3819179cd429146759b4575172"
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

notContract (lines 690-694) refuses a caller with code (_isContract reads extcodesize, 1362-1368) and one that is not tx.origin. claimTickets(uint256,uint256[],uint32[]) at lines 838-883 carries notContract and nonReentrant, checks that msg.sender owns each ticket (line 858), and pays the total with cakeToken.safeTransfer(msg.sender, rewardInCakeToTransfer) (line 880). At the block cakeToken() is WETH, and lottery 4, the current one, is Claimable; all six of its winning tickets are claimed. The WETH held equals pendingInjectionNextLottery, the unwon share auto-injected into the next lottery (lines 978-981), so at the block it is owed to no ticket holder. Claims are live: the owner, also the operator and live, can start the next lottery, whose winners claim only through claimTickets. recoverWrongTokens and withdrawBank are onlyOwner and pay the owner, so no other function pays a ticket holder. Where the WETH came from: a lottery's pot has three sources only, the previous lottery's carry-over (line 1070), ticket purchases (805) and injectFunds from the owner or injector (1003-1007). Lottery 1 collected nothing; lottery 2 collected 4.044898 WETH from 15 tickets priced 0.003 WETH, none the owner's, so at least 3.999 WETH was injected by the operator side; lottery 3 sold no ticket and carried that pot; lottery 4 added 50 tickets at 0.00001 WETH, none the owner's. The 0.0127 WETH held, lottery 4's unwon share, is about 99% operator injection and 1% outside buyers' ticket money, kept as the next lottery's prize: `whose` mixed.

### Checks

- At block 26,660,000: claimTickets(4, [], []) from WETH reverts "Contract not allowed"; from 0x…01 (no code) it passes the gate and reverts "Length must be >0". cakeToken() returns WETH; WETH.balanceOf(contract) is 12,744,271,703,576,002 wei (0.012744271703576002 WETH). viewLottery(4) is Claimable with countWinnersPerBracket [5, 1, 0, 0, 0, 0]; tickets 18, 21, 33, 45, 50 and 64 match its final number 1808440 and are all claimed; pendingInjectionNextLottery equals the balance. None of lottery 4's 50 tickets is the owner's (lot4-owner).
- The code runs at three addresses (also 0x09497037 and 0x7971ec51); only this one holds a priced token at the block.
- eth_getCode at block 26,660,000: 20,187 bytes; not a proxy; owner() is 0x70bf63bbb47032c767dbab5505b02a3a69545395.

### History

- 2026-12-21: filed from the token-holder scan of #3514's CALLER EXTCODESIZE matches on #4207.
- 2026-12-21: checked on task #4252: no prize is unclaimed at the block (all six winners claimed); the balance is the next lottery's seed; `whose` emptied with the question.
- 2026-12-21: on task #4329: `whose` set to mixed from each lottery's collected amount, its tickets and whose they are (state reads).
- 2026-12-24: copies list published (#3670).
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
