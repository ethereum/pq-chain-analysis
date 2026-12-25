---
id: contract-1e95852c-stipend-locked-payout
format: 2
title: "Pyramid pays queued participants only by sends a later entrant triggers"
status: confirmed
severity: INFORMATIONAL
justification: "Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1e95852c885f08854c2437845e1e6d5e50d03cbc"
  name: Pyramid
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e95852c885f08854c2437845e1e6d5e50d03cbc#code
  proxy_of:
  copies: 2
  family: '0x2d589f053e8ab1e0078b3a4cc140c1f0067175e1c42e30a577da999d149f613b'
  upgradeable: "no"
  admin: "0x88aa96de94e51d1d00001988e6865c3f49bbe34b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep a queued participant's account free of code that can't take 2,300 gas until it is paid; the owner can only take fees."
evidence_level: bytecode
checks:
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x341561000757005b731e95852c885f08854c2437845e1e6d5e50d03cbc6000526020611fc060206000670de0b6b3a764000073491bb449745c12b4f73bdc088ec7089f8605db0d5af1612000526020611fc060006000670de0b6b3a7640000731e95852c885f08854c2437845e1e6d5e50d03cbc5af1612000526020611fc060006000670de0b6b3a7640000731e95852c885f08854c2437845e1e6d5e50d03cbc5af16120005273491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526020611fc060006000670de0b6b3a7640000731e95852c885f08854c2437845e1e6d5e50d03cbc5af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x491bb449745c12b4f73bdc088ec7089f8605db0d':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000257853b1dd8e0000'
  says: one account enters, then three entries by another pay it 2.7 ETH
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
      code: '0x341561000757005b731e95852c885f08854c2437845e1e6d5e50d03cbc6000526020611fc060206000670de0b6b3a764000073491bb449745c12b4f73bdc088ec7089f8605db0d5af1612000526020611fc060006000670de0b6b3a7640000731e95852c885f08854c2437845e1e6d5e50d03cbc5af1612000526020611fc060006000670de0b6b3a7640000731e95852c885f08854c2437845e1e6d5e50d03cbc5af16120005273491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526020611fc060006000670de0b6b3a7640000731e95852c885f08854c2437845e1e6d5e50d03cbc5af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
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
      code: '0x341561000757005b602061200060006000670de0b6b3a7640000731e95852c885f08854c2437845e1e6d5e50d03cbc5af1507fc80c28a2000000000000000000000000000000000000000000000000000000006000526020612020600460006000731e95852c885f08854c2437845e1e6d5e50d03cbc5af1506040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  says: 'a 1 ETH entry is accepted: the participant count goes to 1'
  for:
  - what
  - evidence-2
  - notes
- id: count
  call: '0x1e95852c885f08854c2437845e1e6d5e50d03cbc'
  fn: getNumberOfParticipants()(uint256)
  is: 0
  says: nobody has entered
  for:
  - evidence-2
  - notes
- id: entry
  selector: '0x1e95852c885f08854c2437845e1e6d5e50d03cbc'
  fn: enter(bytes,bytes)
  says: the code has enter(bytes,bytes), the function that queues and pays
  for:
  - what
  - evidence-1
  - justification
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1e95852c885f08854c2437845e1e6d5e50d03cbc'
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
      code: '0x73e31fecd188c3d0ae6785b0d697937261722bd1b03f731e95852c885f08854c2437845e1e6d5e50d03cbc3f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its code hash equals that of 0xe31fecd1, whose card is confirmed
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
  note: "tools/verify_card.py, another model, from --prepare: The checks show the queue empty yet accepting a 1 ETH entry, and three later entries pay the head 2.7 ETH by send while a coded one gets nothing; the code hash matches the confirmed card's."
  claims: "a98179e3a0ad3cefeb911da238b4c5b856a2a266b9685d1b5dec314ea043598e"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "4d06f00ba3520cb285ba750717ea245a1c674da0d604607b2279167173077206"
related: []
---

## What happens

Pyramid is an empty queue still open to entries: each 1 ETH entry lines its sender up for 2.7 ETH, and every third later entry pays the head with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x1e95852c885f08854c2437845e1e6d5e50d03cbc#code) queues each entrant and pays the queue head with an unchecked send in every third entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x1e95852c885f08854c2437845e1e6d5e50d03cbc#code) holds nothing at the block: nobody is in the queue, and it still takes entries.

## Reviewer notes

### Mechanism

enter (also the fallback) keeps 1 ETH of each entry and stores msg.sender. On every third entry after the first it sends the head 2.7 ETH without checking the result, then advances payoutIdx. A participant who gave a Bitcoin address is paid through a bridge call instead.

Dormant: nobody is owed anything until someone enters, which is open to anyone. The contract runs the code of 0xe31fecd188c3d0ae6785b0d697937261722bd1b0, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify, Routescan and Blockscout give none for this address, so the card rests on the bytecode and the node's reads.
- Executed as read-only calls, with stand-ins for the accounts that act. One stand-in account enters, then another enters three times. The payout reaches the payee while its account accepts a plain transfer, and nothing reaches it once its code writes storage on receipt (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only take collected fees and change the owner or the bridge.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4478: filed as a candidate under PQ-40: an empty copy of a carded code that can still be used, which gets a card by the lead's rulings of that day.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
