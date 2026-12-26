---
id: contract-9f1d916a-stipend-locked-payout
format: 2
title: "NanoPyramid pays queued participants only by sends a later entrant triggers"
status: confirmed
severity: INFORMATIONAL
justification: "Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x9f1d916a456b96146e9f0dbbd0e107a1f389a061"
  name: NanoPyramid
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9f1d916a456b96146e9f0dbbd0e107a1f389a061#code
  proxy_of:
  copies: 2
  family: '0x5d690b11cdf08b82fd88e790a76b159c6f5fed068a173e5905232e6e56023312'
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep a queued participant's account free of code that can't take 2,300 gas until it is paid; nothing else moves its ETH."
evidence_level: bytecode
checks:
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x341561000757005b739f1d916a456b96146e9f0dbbd0e107a1f389a0616000526020611fc06020600067016345785d8a000073491bb449745c12b4f73bdc088ec7089f8605db0d5af16120005273491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526020611fc06000600067016345785d8a0000739f1d916a456b96146e9f0dbbd0e107a1f389a0615af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x491bb449745c12b4f73bdc088ec7089f8605db0d':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000001f161421c8e0000'
  says: one account enters with 0.1 ETH, then another's 0.1 ETH entry pays it 0.14 ETH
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
      code: '0x341561000757005b739f1d916a456b96146e9f0dbbd0e107a1f389a0616000526020611fc06020600067016345785d8a000073491bb449745c12b4f73bdc088ec7089f8605db0d5af16120005273491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526020611fc06000600067016345785d8a0000739f1d916a456b96146e9f0dbbd0e107a1f389a0615af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x491bb449745c12b4f73bdc088ec7089f8605db0d':
      code: '0x3661000c57600054600055005b60203603602060003760006000602036036000346000355af160005260206000f3'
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
      code: '0x341561000757005b60206120006000600067016345785d8a0000739f1d916a456b96146e9f0dbbd0e107a1f389a0615af1507f35c1d3490000000000000000000000000000000000000000000000000000000060005260006020526020612020602460006000739f1d916a456b96146e9f0dbbd0e107a1f389a0615af1506040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000219ab540356cbb839cbe05303d7705fa'
  says: a 0.1 ETH entry is accepted and stored as participant 0
  for:
  - what
  - evidence-2
  - notes
- id: idx
  call: '0x9f1d916a456b96146e9f0dbbd0e107a1f389a061'
  fn: payoutOrder()(uint256)
  is: 0
  says: the queue head is entry 0
  for:
  - evidence-2
  - notes
- id: count
  call: '0x9f1d916a456b96146e9f0dbbd0e107a1f389a061'
  fn: balance()(uint256)
  is: 0
  says: the pool counter is 0
  for:
  - evidence-2
  - notes
- id: entry
  selector: '0x9f1d916a456b96146e9f0dbbd0e107a1f389a061'
  fn: enter()
  says: the code has enter(), the function that queues and pays
  for:
  - what
  - evidence-1
  - justification
  - action
- id: slot
  storage: '0x9f1d916a456b96146e9f0dbbd0e107a1f389a061'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the list of participants is empty
  for:
  - evidence-2
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9f1d916a456b96146e9f0dbbd0e107a1f389a061'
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
      code: '0x73e19e5f100d6a31169b5dca265c9285059c41d4f63f739f1d916a456b96146e9f0dbbd0e107a1f389a0613f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its code hash equals that of 0xe19e5f10, whose card is confirmed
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
  note: "tools/verify_card.py, another model, from --prepare: The checks show the queue empty yet accepting a 0.1 ETH entry, and a later entry pays the head 0.14 ETH by send while a coded one gets nothing; the code hash matches the confirmed card's."
  claims: "45e896bf637e624b46dddd1f83344de41881a3d0e0a7dba01055e0a5502d0351"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "30493ba637284093c67598717673f038a0953195ce30182590fbabb32276dc21"
related: []
---

## What happens

NanoPyramid is an empty queue still open to entries: each entry lines its sender up for 140% of it, and later entries pay the head with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x9f1d916a456b96146e9f0dbbd0e107a1f389a061#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x9f1d916a456b96146e9f0dbbd0e107a1f389a061#code) holds nothing at the block: nobody is in the queue, and it still takes entries.

## Reviewer notes

### Mechanism

enter() (also the fallback) takes 0.001 ETH or more (at most 1 ETH counts), stores msg.sender with 140% of its entry, adds 98% of the entry to the pool counter, and while the counter exceeds the head's payout sends it without checking the result, lowers the counter and moves on.

Dormant: nobody is owed anything until someone enters, which is open to anyone. The contract runs the code of 0xe19e5f100d6a31169b5dca265c9285059c41d4f6, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify, Routescan and Blockscout give none for this address, so the card rests on the bytecode and the node's reads.
- Executed as read-only calls, with stand-ins for the accounts that act. One stand-in account enters, then another. The payout reaches the payee while its account accepts a plain transfer, and nothing reaches it once its code writes storage on receipt (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner has no function that pays a participant.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4478: filed as a candidate under PQ-40: an empty copy of a carded code that can still be used, which gets a card by the lead's rulings of that day.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
