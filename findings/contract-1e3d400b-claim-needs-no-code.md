---
id: contract-1e3d400b-claim-needs-no-code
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
  address: "0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec#code
  proxy_of:
  copies: 2
  family: '0xad0a789179aa50a5f10e815de43b4c3dfb43dacf3bc7d2eb382f340a4e0a94be'
  upgradeable: "no"
  admin: "0xe1fce28a6b277d2d302f3e7e01313f0cbc5d130e"
value:
  usd: 60
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell ticket holders to claim their WETH winnings before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec"
  has: "333b15"
  says: "the runtime code reads the caller's code size (CALLER, EXTCODESIZE, ISZERO)"
  for:
  - what
  - evidence-1
- id: gate-contract
  bytecode: "0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec"
  has: "436f6e7472616374206e6f7420616c6c6f776564"
  says: "the runtime code carries the revert reason Contract not allowed"
  for:
  - what
  - evidence-1
  - justification
- id: gate-proxy
  bytecode: "0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec"
  has: "50726f787920636f6e7472616374206e6f7420616c6c6f776564"
  says: "the runtime code carries the revert reason Proxy contract not allowed"
  for:
  - what
  - evidence-1
  - notes
- id: claim-selector
  selector: "0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec"
  fn: "claimTickets(uint256,uint256[],uint32[])"
  says: "the contract has the claimTickets function"
  for:
  - what
  - evidence-1
- id: transfer-selector
  bytecode: "0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec"
  has: "a9059cbb"
  says: "the payout builds a token transfer call (selector a9059cbb)"
  for:
  - what
  - evidence-2
  - notes
- id: token
  call: "0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec"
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
  - "0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec"
  is: 40000000000000000
  says: "the contract holds 0.04 WETH at the block"
  for:
  - what
  - evidence-2
- id: lottery
  call: "0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec"
  fn: "viewLottery(uint256)(uint8,uint256,uint256,uint256,uint256,uint256[6],uint256,uint256[6],uint256[6],uint256,uint256,uint256,uint32)"
  args:
  - 2
  is:
  - 1
  - 1690026455
  - 1691168400
  - 10000000000000000
  - 2000
  - [250, 375, 625, 1250, 2500, 5000]
  - 500
  - [0, 0, 0, 0, 0, 0]
  - [0, 0, 0, 0, 0, 0]
  - 0
  - 0
  - 40000000000000000
  - 0
  says: "lottery 2 is Open past its end, with 0.04 WETH collected"
  for:
  - what
  - evidence-2
  - notes
- id: ticket-count
  call: "0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec"
  fn: "currentTicketId()(uint256)"
  is: 3
  says: "three tickets were sold in lottery 2"
  for:
  - notes
- id: claim-coded
  call: "0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec"
  data: "0xc914914f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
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
  call: "0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec"
  data: "0xc914914f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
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
- id: operator
  call: "0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec"
  fn: "operatorAddress()(address)"
  is: "0xe1fce28a6b277d2d302f3e7e01313f0cbc5d130e"
  says: "the operator, who closes and draws lotteries, is the owner"
  for:
  - notes
- id: operator-live
  nonce: "0xe1fce28a6b277d2d302f3e7e01313f0cbc5d130e"
  min: 70
  says: "the operator has sent 70 transactions, so it is live"
  for:
  - notes
- id: operator-eoa
  code: "0xe1fce28a6b277d2d302f3e7e01313f0cbc5d130e"
  is: "empty"
  says: "the operator is an account without code"
  for:
  - notes
- id: no-withdraw-bank
  selector: "0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec"
  fn: "withdrawBank(uint256)"
  absent: true
  says: "the code has no withdrawBank function"
  for:
  - notes
- id: lot1
  call: "0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec"
  fn: "viewLottery(uint256)(uint8,uint256,uint256,uint256,uint256,uint256[6],uint256,uint256[6],uint256[6],uint256,uint256,uint256,uint32)"
  args:
  - 1
  is:
  - 3
  - 1690026371
  - 1690026371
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
- id: lot2-owner
  call: "0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec"
  data: "0x05531eeb000000000000000000000000e1fce28a6b277d2d302f3e7e01313f0cbc5d130e000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064"
  is: "0x00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000ffa52000000000000000000000000000000000000000000000000000000000018379700000000000000000000000000000000000000000000000000000000001458550000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "the owner holds tickets 0, 1 and 2, all of lottery 2's tickets"
  for:
  - whose
  - notes
- id: injector
  call: "0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec"
  fn: "injectorAddress()(address)"
  is: "0xe1fce28a6b277d2d302f3e7e01313f0cbc5d130e"
  says: "the injector is the owner"
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: claimTickets (0xc914914f) is gated and the only payout; whose operator: the owner holds all of lottery 2's tickets and is its injector, with no seed from lottery 1 (lot1, lot2-owner, injector)"
  claims: "d4cbc37c96493b0face4cd1c2c0b8a54b72cd68e06191e888c03e49c6ecbb0ca"
related: []
---

## What happens

This unverified lottery holds players' ticket money in WETH and pays winners in claimTickets. That function refuses callers with code and requires the caller to be the transaction's sender. A ticket holder whose account moves to code can no longer claim a WETH prize, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec#code) reads the caller's code size and reverts "Contract not allowed" or "Proxy contract not allowed".
- claimTickets (0xc914914f) pays the caller in [WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2#code) (cakeToken); the contract holds 0.04 WETH at the block.
- From a coded account, [claimTickets](https://etherscan.io/address/0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec#code) reverts "Contract not allowed"; from a codeless one it passes the gate.

## Reviewer notes

### Mechanism

The code is unverified (18,510 bytes), the same code as 0x36a96d039cf0b6b8472cf4b970ef3b314a2d637c. claimTickets(uint256,uint256[],uint32[]) has selector 0xc914914f. Its entry reads CALLER EXTCODESIZE and reverts "Contract not allowed" when the caller has code (gate at 0x2a35; the same gate is at 0x179f in buyTickets), then requires msg.sender == tx.origin and reverts "Proxy contract not allowed". Each ticket is checked against msg.sender as owner, and the total is paid with a token transfer (selector a9059cbb, helper at 0x3854) in the token at storage slot 0x0b, which cakeToken() answers as WETH (0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2). At the block, currentTicketId is 3 and lottery 2 is Open past its end with 0.04 WETH collected, exactly the contract's WETH balance. Until the operator, the owner and a live account, closes and draws lottery 2, no ticket can claim: the claim path is dormant, and after the draw its winners claim WETH only through claimTickets. No other function pays a ticket holder; recoverWrongTokens is onlyOwner and pays the owner. Where the WETH came from: lottery 2 started with no seed, the owner holds all three of its tickets (currentTicketId 3), and the rest of its 0.04 WETH (above three tickets at 0.01 WETH) can only be injectFunds from the owner or its injector, which is the owner: all of it is the operator's own, `whose` operator.

### Checks

- Bytecode at block 26,660,000: 18,510 bytes, CALLER EXTCODESIZE ISZERO gates, revert reasons "Contract not allowed" and "Proxy contract not allowed", claimTickets selector 0xc914914f, and transfer selector a9059cbb in the payout helper.
- At block 26,660,000: claimTickets(2, [], []) from WETH reverts "Contract not allowed"; from 0x0000000000000000000000000000000000000001 (no code) it passes the gate and reverts "Length must be >0". cakeToken() returns WETH; WETH.balanceOf(contract) is 40,000,000,000,000,000 wei (0.04 WETH). viewLottery(2) is Open with amountCollected 0.04 WETH; currentTicketId is 3.
- The code runs at two addresses: 0x36a96d039cf0b6b8472cf4b970ef3b314a2d637c and 0x1e3d400b9dfc445ce0d51fe10723638ac92bcbec; both hold WETH at the block.
- eth_getCode at block 26,660,000: 18,510 bytes; not a proxy; owner() is 0xe1fce28a6b277d2d302f3e7e01313f0cbc5d130e.

### History

- 2026-12-21: filed from the token-holder scan of #3514's CALLER EXTCODESIZE matches on #4207.
- 2026-12-21: checked on task #4252: the operator is live, the claim path is dormant until a draw, and `whose` emptied with the question.
- 2026-12-21: on task #4329: `whose` set to operator: the owner holds every ticket and is the injector.
- 2026-12-24: copies list published (#3670).
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
