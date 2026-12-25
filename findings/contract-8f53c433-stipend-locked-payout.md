---
id: contract-8f53c433-stipend-locked-payout
format: 2
title: "Spot game pays commissions only by a transfer its owner sends"
status: confirmed
severity: INFORMATIONAL
justification: "Only the owner pays commissions, by transfer; a coded participant can't be paid, and nothing obliges the owner to."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x8f53c43398d3da8404c49cfa2d47ab5b7cfeac28"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8f53c43398d3da8404c49cfa2d47ab5b7cfeac28#code
  proxy_of:
  copies: 12
  family: "0x8e638c4ef5995fc7aa6f7feae7b61dfbcd60e70aa6391df3235de60abbbfdd1e"
  upgradeable: "no"
  admin: "0x2c4c97388c10667d904a012539ca5759dd2b6ef2"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Pay with call, or keep a failed commission owed; until then the owner can withdraw and pay a participant by hand."
evidence_level: bytecode
checks:
- id: fn-pay
  bytecode: '0x8f53c43398d3da8404c49cfa2d47ab5b7cfeac28'
  has: 63d37c5755
  says: the owner's processing function 0xd37c5755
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
      code: '0x341561000757005b738f53c43398d3da8404c49cfa2d47ab5b7cfeac286000526020611fc06020600067016345785d8a000073491bb449745c12b4f73bdc088ec7089f8605db0d5af161200052738f53c43398d3da8404c49cfa2d47ab5b7cfeac286000527fd37c5755000000000000000000000000000000000000000000000000000000006020527c01000000000000000000000000491bb449745c12b4f73bdc088ec7089f6040527f8605db0d000000000000000000000000000000000000000000000000000000006060526000608052600060a052600060c0527c010000000000000000000000000000000000000000000000000000000060e0527c0100000000000000000000000000000000000000000000000000000000610100526020611fc061010460006000732c4c97388c10667d904a012539ca5759dd2b6ef25af1612000526020611fc06000600067016345785d8a0000738f53c43398d3da8404c49cfa2d47ab5b7cfeac285af161200052738f53c43398d3da8404c49cfa2d47ab5b7cfeac286000527fd37c5755000000000000000000000000000000000000000000000000000000006020527c0200000000000000000000000000000000219ab540356cbb839cbe05306040527f3d7705fa000000000000000000000000000000000000000000000000000000006060527c01000000000000000000000000491bb449745c12b4f73bdc088ec7089f6080527f8605db0d0000000000000000000000000000000000000000000000000000000060a0527c010000000000000000000000000000000000000000000000000000000060c0527c010000000000000000000000000000000000000000000000000000000060e0527c01000000000000000000000000000000000000000000000000000000006101005273491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526020611fc061010460006000732c4c97388c10667d904a012539ca5759dd2b6ef25af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x491bb449745c12b4f73bdc088ec7089f8605db0d':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
    '0x2c4c97388c10667d904a012539ca5759dd2b6ef2':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000e35fa931a0000'
  says: two accounts buy a spot, and the owner's second processing call pays the first one 0.004 ETH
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
      code: '0x341561000757005b738f53c43398d3da8404c49cfa2d47ab5b7cfeac286000526020611fc06020600067016345785d8a000073491bb449745c12b4f73bdc088ec7089f8605db0d5af161200052738f53c43398d3da8404c49cfa2d47ab5b7cfeac286000527fd37c5755000000000000000000000000000000000000000000000000000000006020527c01000000000000000000000000491bb449745c12b4f73bdc088ec7089f6040527f8605db0d000000000000000000000000000000000000000000000000000000006060526000608052600060a052600060c0527c010000000000000000000000000000000000000000000000000000000060e0527c0100000000000000000000000000000000000000000000000000000000610100526020611fc061010460006000732c4c97388c10667d904a012539ca5759dd2b6ef25af1612000526020611fc06000600067016345785d8a0000738f53c43398d3da8404c49cfa2d47ab5b7cfeac285af161200052738f53c43398d3da8404c49cfa2d47ab5b7cfeac286000527fd37c5755000000000000000000000000000000000000000000000000000000006020527c0200000000000000000000000000000000219ab540356cbb839cbe05306040527f3d7705fa000000000000000000000000000000000000000000000000000000006060527c01000000000000000000000000491bb449745c12b4f73bdc088ec7089f6080527f8605db0d0000000000000000000000000000000000000000000000000000000060a0527c010000000000000000000000000000000000000000000000000000000060c0527c010000000000000000000000000000000000000000000000000000000060e0527c01000000000000000000000000000000000000000000000000000000006101005273491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526020611fc061010460006000732c4c97388c10667d904a012539ca5759dd2b6ef25af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x491bb449745c12b4f73bdc088ec7089f8605db0d':
      code: '0x3661000c57600054600055005b60203603602060003760006000602036036000346000355af160005260206000f3'
    '0x2c4c97388c10667d904a012539ca5759dd2b6ef2':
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
      code: '0x341561000757005b60206120006000600067016345785d8a0000738f53c43398d3da8404c49cfa2d47ab5b7cfeac285af150738f53c43398d3da8404c49cfa2d47ab5b7cfeac2831612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016345785d8a0000'
  says: a 0.1 ETH payment for a spot is accepted and stays
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x8f53c43398d3da8404c49cfa2d47ab5b7cfeac28'
  fn: owner()(address)
  is: '0x2c4c97388c10667d904a012539ca5759dd2b6ef2'
  says: the owner is 0x2c4c9738
  for:
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x2c4c97388c10667d904a012539ca5759dd2b6ef2'
  is: 219263
  says: the owner has sent 219,263 transactions
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8f53c43398d3da8404c49cfa2d47ab5b7cfeac28'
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
      code: '0x736e5c6d257ea6ccdbbaf9706dcf500d814d7d0ade3f738f53c43398d3da8404c49cfa2d47ab5b7cfeac283f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its code hash equals that of 0x6e5c6d25, whose card is confirmed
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
  note: "tools/verify_card.py, another model, from --prepare: The checks show the game empty yet accepting 0.1 ETH for a spot, and the owner's call pays a participant 0.004 ETH by transfer while a coded one gets nothing; the code hash matches the confirmed card's."
  claims: "7a7bfce4bbc92efab8e2595ab279dbfb59b6215c674dad518a6fedf09ec4baf1"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "3bbe7e07f28893ab6d64fecffce655c9d65394711ca954fece1ac22478f5e9b1"
related: []
---

## What happens

Participants buy spots in this contract, and its owner then processes each purchase and pays commissions to earlier participants with transfer. If such a participant's account has code that can't take the 2,300-gas stipend, the payment reverts. It is empty, but still sells spots.

## Evidence

- [The processing function](https://etherscan.io/address/0x8f53c43398d3da8404c49cfa2d47ab5b7cfeac28#code) is for the owner alone and pays a stored participant with transfer; a refusal reverts the whole call.
- [The contract](https://etherscan.io/address/0x8f53c43398d3da8404c49cfa2d47ab5b7cfeac28#code) holds nothing at the block, but it still accepts 0.1 ETH for a spot.

## Reviewer notes

### Mechanism

The fallback takes a participant's ETH. 0xd37c5755 is owner-only: it records the purchase, takes a commission off the counted balance and pays it to the participant stored for the spot it is given, with a CALL that carries the 2,300-gas stipend. A failure reverts. No function lets a participant take ETH. withdraw(address), also the owner's, can move the ETH; nothing obliges the owner to repay anyone.

Dormant: nobody is owed anything until someone buys a spot, which is open to anyone; the owner 0x2c4c9738 then has to process it. Its key has sent transactions and is presumed live. The contract runs the code of 0x6e5c6d257ea6ccdbbaf9706dcf500d814d7d0ade, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify, Routescan and Blockscout give none for this address, so the card rests on the bytecode and the node's reads.
- Executed as read-only calls, with stand-ins for the accounts that act. Two stand-in accounts buy a spot and the owner processes both purchases. The payout reaches the payee while its account accepts a plain transfer, and nothing reaches it once its code writes storage on receipt (over 2,300 gas).
- Ruled out: a claim only the participant can make: none in the code.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4478: filed as a candidate under PQ-40: an empty copy of a carded code that can still be used, which gets a card by the lead's rulings of that day.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
