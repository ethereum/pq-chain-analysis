---
id: contract-f82b842b-stipend-locked-payout
format: 2
title: "Dice game pays bettors only by a send its settler makes"
status: confirmed
severity: INFORMATIONAL
justification: "A coded bettor's win fails and stays with the house; the owner needn't pay it by hand."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf82b842bd96282ed2c50a2e64c8de1a9d6862825"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf82b842bd96282ed2c50a2e64c8de1a9d6862825#code
  proxy_of:
  copies: 2
  family: '0xd7428e0ebdbf547ad21ac034f12c28eb12ffbf7621e5a6b5a50bbc2a0ea70aaa'
  upgradeable: "no"
  admin: "0xf1e6d0a95ac2b2f0e1d9207708e914e952bf799c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Pay with call, or keep a failed payout owed; until then the owner can withdraw the ETH and repay a bettor by hand."
evidence_level: bytecode
checks:
- id: fn-pay
  bytecode: '0xf82b842bd96282ed2c50a2e64c8de1a9d6862825'
  has: 6332b19c65
  says: the settler's function settleBet(string)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x341561000757005b6020611fc060006000670de0b6b3a764000073f82b842bd96282ed2c50a2e64c8de1a9d68628255af16120005273f82b842bd96282ed2c50a2e64c8de1a9d68628256000527f4ae701fe746573740000000000000000000000000000000000000000000000006020527be36639bc8101c91167d3f91e033b6093c751bafa5b43a6669ab845516040527fb9796818000000000000000000000000000000000000000000000000000000006060527c32000000000000000000000000000000000000000000000000000000006080526020611fc060846000662386f26fc1000073491bb449745c12b4f73bdc088ec7089f8605db0d5af16120005273f82b842bd96282ed2c50a2e64c8de1a9d68628256000527f32b19c65000000000000000000000000000000000000000000000000000000006020527c20000000000000000000000000000000000000000000000000000000006040527c0971776572747939383700000000000000000000000000000000000000606052600060805273491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526020611fc060846000600073f1e6d0a95ac2b2f0e1d9207708e914e952bf799c5af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x491bb449745c12b4f73bdc088ec7089f8605db0d':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
    '0xf1e6d0a95ac2b2f0e1d9207708e914e952bf799c':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000004657febe8d8000'
  says: 1 ETH funds the house, an account bets 0.01 ETH, and the settler's settleBet pays it 0.0198 ETH
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x341561000757005b6020611fc060006000670de0b6b3a764000073f82b842bd96282ed2c50a2e64c8de1a9d68628255af16120005273f82b842bd96282ed2c50a2e64c8de1a9d68628256000527f4ae701fe746573740000000000000000000000000000000000000000000000006020527be36639bc8101c91167d3f91e033b6093c751bafa5b43a6669ab845516040527fb9796818000000000000000000000000000000000000000000000000000000006060527c32000000000000000000000000000000000000000000000000000000006080526020611fc060846000662386f26fc1000073491bb449745c12b4f73bdc088ec7089f8605db0d5af16120005273f82b842bd96282ed2c50a2e64c8de1a9d68628256000527f32b19c65000000000000000000000000000000000000000000000000000000006020527c20000000000000000000000000000000000000000000000000000000006040527c0971776572747939383700000000000000000000000000000000000000606052600060805273491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526020611fc060846000600073f1e6d0a95ac2b2f0e1d9207708e914e952bf799c5af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x491bb449745c12b4f73bdc088ec7089f8605db0d':
      code: '0x3661000c57600054600055005b60203603602060003760006000602036036000346000355af160005260206000f3'
    '0xf1e6d0a95ac2b2f0e1d9207708e914e952bf799c':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same once that account has code that needs more than 2,300 gas: nothing reaches it'
  for:
  - what
  - evidence-1
  - justification
  - action
- id: still-open
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x341561000757005b602061200060006000670de0b6b3a764000073f82b842bd96282ed2c50a2e64c8de1a9d68628255af1507f4ae701fe746573740000000000000000000000000000000000000000000000006000527be36639bc8101c91167d3f91e033b6093c751bafa5b43a6669ab845516020527fb9796818000000000000000000000000000000000000000000000000000000006040527c3200000000000000000000000000000000000000000000000000000000606052602061202060646000662386f26fc1000073f82b842bd96282ed2c50a2e64c8de1a9d68628255af15073f82b842bd96282ed2c50a2e64c8de1a9d686282531612040526060612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e043da617250000'
  says: once 1 ETH is sent in, which any account can do, a 0.01 ETH bet is accepted
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xf82b842bd96282ed2c50a2e64c8de1a9d6862825'
  fn: owner()(address)
  is: '0xf1e6d0a95ac2b2f0e1d9207708e914e952bf799c'
  says: the owner, also the settler, is 0xf1e6d0a9
  for:
  - evidence-2
  - notes
- id: settler
  call: '0xf82b842bd96282ed2c50a2e64c8de1a9d6862825'
  data: '0xab221a76'
  is: '0x000000000000000000000000f1e6d0a95ac2b2f0e1d9207708e914e952bf799c'
  says: the settler is the same account
  for:
  - notes
- id: settler-nonce
  nonce: '0xf1e6d0a95ac2b2f0e1d9207708e914e952bf799c'
  is: 4
  says: the settler has sent 4 transactions
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf82b842bd96282ed2c50a2e64c8de1a9d6862825'
  is: 0
  says: the contract holds nothing
  for:
  - evidence-2
  - notes
- id: same-code
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73d650565ee286f84c2cfe6369491e84abaf67a0b43f73f82b842bd96282ed2c50a2e64c8de1a9d68628253f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its code hash equals that of 0xd650565e, whose card is confirmed
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a441-e0b1-73cb-98cd-e58d8befd9de, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks show the game empty yet accepting a 0.01 ETH bet once funded, and the settler's settleBet pays a win of 0.0198 ETH by send while a coded bettor gets nothing; the code hash matches the confirmed card's."
  claims: "e1ce476fe4695cf4ce45dcfff8a361a5c8b3625f17e63bc3587088900da7753c"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "e461b4b7f68d4e884c1b98e50f10c638879a911dc48333f92e23424b14f66acb"
related: []
---

## What happens

This unused dice game stores each bettor, and only its settler can reveal the seed and pay a win, with send. If the bettor's account has code that can't take the 2,300-gas stipend, the bet is marked as settled and the win stays. It is empty, but takes bets once anyone funds it.

## Evidence

- [settleBet](https://etherscan.io/address/0xf82b842bd96282ed2c50a2e64c8de1a9d6862825#code) is for the settler alone; it pays the stored bettor, ignores a failure and marks the bet as settled.
- [The contract](https://etherscan.io/address/0xf82b842bd96282ed2c50a2e64c8de1a9d6862825#code) holds nothing at the block, but any account can fund it, and it then accepts a bet.

## Reviewer notes

### Mechanism

0x4ae701fe (placeBet) stores msg.sender, the stake and the seed's hash. settleBet(string), only for the settler, looks the bet up by the hash of the seed and pays a win with a CALL that carries the 2,300-gas stipend, whose result it does not check; it then marks the bet as settled. withdrawFunds, only for the owner, moves ETH not locked in bets.

Dormant: a bet needs ETH in the contract to cover its win, which any account can send; the settler 0xf1e6d0a9 then has to answer. Its key has sent transactions and is presumed live. The contract runs the code of 0xd650565ee286f84c2cfe6369491e84abaf67a0b4, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify, Routescan and Blockscout give none for this address, so the card rests on the bytecode and the node's reads.
- Executed as read-only calls, with stand-ins for the accounts that act. 1 ETH is sent in, a stand-in account bets, and the settler reveals the seed. The payout reaches the payee while its account accepts a plain transfer, and nothing reaches it once its code writes storage on receipt (over 2,300 gas).
- Ruled out: a refund the bettor can call: none in the code.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4478: filed as a candidate under PQ-40: an empty copy of a carded code that can still be used, which gets a card by the lead's rulings of that day.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
