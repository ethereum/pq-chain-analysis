---
id: contract-7a6aa2e2-stipend-locked-payout
format: 2
title: "Auction refunds bidders only by a send its manager makes"
status: confirmed
severity: INFORMATIONAL
justification: "Only the manager refunds and pays bidders; a coded bidder's payment fails, and it can't claim it."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7a6aa2e235433b2a0a786673c6c8d4bbbed99a6d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7a6aa2e235433b2a0a786673c6c8d4bbbed99a6d#code
  proxy_of:
  copies: 2
  family: '0x38657533b6fbde9cb63f9179b58d2338aa434f67468f2863bd610347c91218a8'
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
action: "Keep a bidder's account free of code that can't take 2,300 gas until it is refunded; no function lets it claim."
evidence_level: bytecode
checks:
- id: fn-pay
  bytecode: '0x7a6aa2e235433b2a0a786673c6c8d4bbbed99a6d'
  has: 63876d9940
  says: the manager's refund function 0x876d9940
  for:
  - what
  - evidence-1
  - justification
  - action
- id: real
  tx: '0xa376d8d8451ce0dd8f161d875a5eafad8974364139aa432259726f6687d0e4da'
  to: '0x7a6aa2e235433b2a0a786673c6c8d4bbbed99a6d'
  ok: true
  says: the last real refund, in block 6,299,113
  for:
  - evidence-1
  - notes
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  at: 6299112
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x341561000757005b737a6aa2e235433b2a0a786673c6c8d4bbbed99a6d6000527f876d9940000000000000000000000000000000000000000000000000000000006020527c0a0000000000000000000000000000000000000000000000000000000060405273efdd4c11efd4df6f1173150e89102d343ae50aa431611fe0526020611fc060446000600073b5288ce67780cb667b67dbf84af9e66bebb8ddd45af161200052611fe05173efdd4c11efd4df6f1173150e89102d343ae50aa43103612020526040612000f3'
    '0xb5288ce67780cb667b67dbf84af9e66bebb8ddd4':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000e35fa931a0000'
  says: on the state before that refund, the manager's call pays a stored bidder 0.004 ETH
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  at: 6299112
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x341561000757005b737a6aa2e235433b2a0a786673c6c8d4bbbed99a6d6000527f876d9940000000000000000000000000000000000000000000000000000000006020527c0a0000000000000000000000000000000000000000000000000000000060405273efdd4c11efd4df6f1173150e89102d343ae50aa431611fe0526020611fc060446000600073b5288ce67780cb667b67dbf84af9e66bebb8ddd45af161200052611fe05173efdd4c11efd4df6f1173150e89102d343ae50aa43103612020526040612000f3'
    '0xb5288ce67780cb667b67dbf84af9e66bebb8ddd4':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
    '0xefdd4c11efd4df6f1173150e89102d343ae50aa4':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same once that account has code that needs more than 2,300 gas: nothing reaches it'
  for:
  - what
  - evidence-1
  - justification
  - action
- id: reopen
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x341561000757005b737a6aa2e235433b2a0a786673c6c8d4bbbed99a6d6000527f3f0ebdcd000000000000000000000000000000000000000000000000000000006020527c0a000000000000000000000000000000000000000000000000000000006040527d025800000000000000000000000000000000000000000000000000000000606052602061200060646000600073b5288ce67780cb667b67dbf84af9e66bebb8ddd45af1507f875f0671000000000000000000000000000000000000000000000000000000006000526020612020600460006000737a6aa2e235433b2a0a786673c6c8d4bbbed99a6d5af1506040612000f3'
    '0xb5288ce67780cb667b67dbf84af9e66bebb8ddd4':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: 'the manager''s draw closes the old round and opens a new one: the round state goes from 2 to 1 (open)'
  for:
  - what
  - evidence-2
  - notes
- id: state
  call: '0x7a6aa2e235433b2a0a786673c6c8d4bbbed99a6d'
  data: '0x875f0671'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the last round has ended (2), so bids are refused now
  for:
  - evidence-2
  - notes
- id: manager-nonce
  nonce: '0xb5288ce67780cb667b67dbf84af9e66bebb8ddd4'
  is: 16450
  says: the manager has sent 16,450 transactions
  for:
  - notes
- id: payee-code
  code: '0xefdd4c11efd4df6f1173150e89102d343ae50aa4'
  is: empty
  says: that bidder has no code at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7a6aa2e235433b2a0a786673c6c8d4bbbed99a6d'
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
      code: '0x737d73e5441ea998a83d2f09aeebd6ab11f7ca66bb3f737a6aa2e235433b2a0a786673c6c8d4bbbed99a6d3f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its code hash equals that of 0x7d73e544, whose card is confirmed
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
  note: "tools/verify_card.py, another model, from --prepare: The checks show the last round ended and the manager's draw reopening it, and before the last real refund the manager's call pays a bidder 0.004 ETH while a coded one gets nothing; the code hash matches the confirmed card's."
  claims: "faf2c93100a24bf0ff11f3a7f7d5fbc839e89aba442cc6eb79573b4d751d69ea"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "28c939921bebc455dbe706a22c3f9f7e853add476ba3f5e4c8a1771b64b57a9b"
related: []
---

## What happens

This auction collects bids, and only its manager's calls refund a cancelled round, by 2,300-gas transfers. If a bidder's account has code that can't take one, its refund is skipped and it can't claim it. The last round is over and the contract is empty; the manager can open a new one.

## Evidence

- [The refund function](https://etherscan.io/address/0x7a6aa2e235433b2a0a786673c6c8d4bbbed99a6d#code) is for the manager alone and pays each bidder stored in the round, going on when a payment fails.
- [The contract](https://etherscan.io/address/0x7a6aa2e235433b2a0a786673c6c8d4bbbed99a6d#code) holds nothing at the block and refuses bids; one call by its manager opens a new round.

## Reviewer notes

### Mechanism

A bid is stored for its sender. 0x3f0ebdcd(count, delay) draws and opens the next round; 0x876d9940(count) returns the bids of a round that failed. Only the manager can call them. Each payment carries the 2,300-gas stipend, and the refund goes on when one fails. 0xdb2e21bc, only for the owner, takes the whole balance.

Reopening condition: a new round. Setter: the manager 0xb5288ce6 with 0x3f0ebdcd; it made every earlier draw here, its key has sent transactions and is presumed live. The last draw was in 2018. The contract runs the code of 0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify, Routescan and Blockscout give none for this address, so the card rests on the bytecode and the node's reads.
- Executed as read-only calls, with stand-ins for the accounts that act. The refund runs on the state before a real one (block 6,299,113), with a stand-in at the manager's address; the draw runs at the block. The payout reaches the payee while its account accepts a plain transfer, and nothing reaches it once its code writes storage on receipt (over 2,300 gas).
- Ruled out: a claim only the bidder can make: none seen in the decompiled code.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4478: filed as a candidate under PQ-40: an empty copy of a carded code that can still be used, which gets a card by the lead's rulings of that day.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
