---
id: escrow-bc578b1f-stipend-locked-payout
format: 2
title: "An escrow party whose code refuses the stipend loses its share"
status: confirmed
severity: INFORMATIONAL
justification: "Each party is paid only by transfer; if its receive can't take the stipend even warm, its share can't leave."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xbc578b1f8528ccdf5b418b90d264a4e486ce2356"
  name: "Escrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbc578b1f8528ccdf5b418b90d264a4e486ce2356#code
  proxy_of:
  copies: 15
  family: "0x13fed4913ab6110bf044372b0f6648da6962535017313af89cb774cc8e2e48af"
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
action: "Agree and pay out before either party's account takes code that refuses 2,300 gas; the parties can't be changed."
evidence_level: source
checks:
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x341561000757005b6020611fc060006000670de0b6b3a764000073bc578b1f8528ccdf5b418b90d264a4e486ce23565af16120005273bc578b1f8528ccdf5b418b90d264a4e486ce23566000527f2dddf3e100000000000000000000000000000000000000000000000006f05b596020527fd3b200000000000000000000000000000000000000000000000000000000000060405260006060526020611fc0606460006000739a3771f3592ebb04b59db34121f016bb6386c1ef5af16120005273bc578b1f8528ccdf5b418b90d264a4e486ce23566000527f2dddf3e100000000000000000000000000000000000000000000000006f05b596020527fd3b2000000000000000000000000000000000000000000000000000000000000604052600060605273c9cc83ec6309e93fc72e305d24bdf34c93ca0c5931611fe0526020611fc06064600060007347c8f28e6056374aba3df0854306c2556b1046015af161200052611fe05173c9cc83ec6309e93fc72e305d24bdf34c93ca0c593103612020526040612000f3'
    '0x9a3771f3592ebb04b59db34121f016bb6386c1ef':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
    '0x47c8f28e6056374aba3df0854306c2556b104601':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000006f05b59d3b20000'
  says: 1 ETH is paid in, party B and the operator agree, and party A gets 0.5 ETH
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
      code: '0x341561000757005b6020611fc060006000670de0b6b3a764000073bc578b1f8528ccdf5b418b90d264a4e486ce23565af16120005273bc578b1f8528ccdf5b418b90d264a4e486ce23566000527f2dddf3e100000000000000000000000000000000000000000000000006f05b596020527fd3b200000000000000000000000000000000000000000000000000000000000060405260006060526020611fc0606460006000739a3771f3592ebb04b59db34121f016bb6386c1ef5af16120005273bc578b1f8528ccdf5b418b90d264a4e486ce23566000527f2dddf3e100000000000000000000000000000000000000000000000006f05b596020527fd3b2000000000000000000000000000000000000000000000000000000000000604052600060605273c9cc83ec6309e93fc72e305d24bdf34c93ca0c5931611fe0526020611fc06064600060007347c8f28e6056374aba3df0854306c2556b1046015af161200052611fe05173c9cc83ec6309e93fc72e305d24bdf34c93ca0c593103612020526040612000f3'
    '0x9a3771f3592ebb04b59db34121f016bb6386c1ef':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
    '0x47c8f28e6056374aba3df0854306c2556b104601':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
    '0xc9cc83ec6309e93fc72e305d24bdf34c93ca0c59':
      code: '0x5f545f555f5ff3'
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
      code: '0x341561000757005b602061200060006000670de0b6b3a764000073bc578b1f8528ccdf5b418b90d264a4e486ce23565af15073bc578b1f8528ccdf5b418b90d264a4e486ce235631612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dbd2fc137a30000'
  says: a 1 ETH payment is accepted; 0.99 ETH stays
  for:
  - what
  - evidence-2
  - notes
- id: party-a
  call: '0xbc578b1f8528ccdf5b418b90d264a4e486ce2356'
  fn: party_a()(address)
  is: '0xc9cc83ec6309e93fc72e305d24bdf34c93ca0c59'
  says: party A is 0xc9cc83ec
  for:
  - evidence-2
  - notes
- id: party-b
  call: '0xbc578b1f8528ccdf5b418b90d264a4e486ce2356'
  fn: party_b()(address)
  is: '0x9a3771f3592ebb04b59db34121f016bb6386c1ef'
  says: party B is 0x9a3771f3
  for:
  - evidence-2
  - notes
- id: voter
  call: '0xbc578b1f8528ccdf5b418b90d264a4e486ce2356'
  fn: withdrawal_last_voter()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: nobody has asked for a payout
  for:
  - evidence-2
  - notes
- id: party-a-code
  code: '0xc9cc83ec6309e93fc72e305d24bdf34c93ca0c59'
  is: empty
  says: party A has no code at the block
  for:
  - notes
- id: party-b-code
  code: '0x9a3771f3592ebb04b59db34121f016bb6386c1ef'
  is: empty
  says: party B has no code at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbc578b1f8528ccdf5b418b90d264a4e486ce2356'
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
      code: '0x7326a868a88a558b0cdf7094cd9b84b03ad551a7d43f73bc578b1f8528ccdf5b418b90d264a4e486ce23563f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its code hash equals that of 0x26a868a8, whose card is confirmed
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
  note: "tools/verify_card.py, another model, from --prepare: The checks show the escrow empty yet accepting a 1 ETH payment (0.99 ETH stays), and a split pays party A 0.5 ETH while a coded party gets nothing; the code hash matches the confirmed card's."
  claims: "35c73a7d769aeeb536b339185f25514834633a9e3320dee67b8e46a6b8f81344"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "a4b44261f5e08b6f725e1b48786dd26fa454df2d805819861d171328b4b99049"
related: []
---

## What happens

This empty escrow still takes payments. It pays its two fixed parties by transfer once two of three approvers agree on a split. If a party's account has code whose receive can't take the 2,300-gas stipend, any split that pays it reverts and its share stays.

## Evidence

- [request_withdrawal](https://etherscan.io/address/0xbc578b1f8528ccdf5b418b90d264a4e486ce2356#code) pays both stored parties with transfer in the second approver's call, so one refusal reverts both.
- [The contract](https://etherscan.io/address/0xbc578b1f8528ccdf5b418b90d264a4e486ce2356#code) holds nothing at the block, but it still accepts a payment for its two parties.

## Reviewer notes

### Mechanism

party_a and party_b are fixed at deployment. request_withdrawal(a, b), for the two parties and the operator's wallet 0x47c8f28e, records a split; a second approver who asks for the same one triggers both transfers. A refusal reverts the call. A share of 0 is skipped, so two approvers can still pay the plain party alone; the coded party's own share then stays. Each payment in loses a 1% fee to the operator's wallet.

Dormant: nobody is owed anything until someone pays in, which is open to anyone. The contract runs the code of 0x26a868a88a558b0cdf7094cd9b84b03ad551a7d4, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: verified; the path was read in it.
- Executed as read-only calls, with stand-ins for the accounts that act. A payment comes in, then party B and the operator's wallet ask for the same split. The payout reaches the payee while its account accepts a plain transfer, and nothing reaches it once its code writes storage on receipt (over 2,300 gas).
- Ruled out: an owner rescue: the operator's wallet has one vote and no withdrawal of its own.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4478: filed as a candidate under PQ-40: an empty copy of a carded code that can still be used, which gets a card by the lead's rulings of that day.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
