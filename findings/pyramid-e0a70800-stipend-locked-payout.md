---
id: pyramid-e0a70800-stipend-locked-payout
format: 2
title: "Pyramid pays queued participants only by sends a later entrant triggers"
status: confirmed
severity: INFORMATIONAL
justification: "Every third entry pays the queue head by unchecked send; a coded participant is passed over for good, with no exit."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe0a7080052a3768a75454abe3a2d1ea1f6270330"
  name: "Pyramid"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe0a7080052a3768a75454abe3a2d1ea1f6270330#code
  proxy_of:
  copies: 2
  family: '0x9430536e6a0193924a02f834e56205e0f8abb4b3bd9b1ac4e001e1c2d265a0cf'
  upgradeable: "no"
  admin: "0xc469e0161968f12a38e4c1a1c153a18207e040c8"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep a queued participant's account free of code that can't take 2,300 gas until it is paid; the owner can only take fees."
evidence_level: source
checks:
- id: queue
  source: '0xe0a7080052a3768a75454abe3a2d1ea1f6270330'
  file: Pyramid.sol
  line: 59
  has: participants[idx].etherAddress = msg.sender;
  says: each 1 ETH entry queues its sender for an Ether payout
  for:
  - what
  - evidence-1
- id: push
  source: '0xe0a7080052a3768a75454abe3a2d1ea1f6270330'
  file: Pyramid.sol
  line: 79
  has: participants[payoutIdx].etherAddress.send(amount);
  says: the 2.7 ETH payout is a send whose result is not checked
  for:
  - what
  - evidence-1
  - justification
  - action
- id: waiting-1
  call: '0xe0a7080052a3768a75454abe3a2d1ea1f6270330'
  fn: participants(uint256)(uint8,bytes,address,bytes)
  args:
  - 1
  is:
  - 0
  - '0x4c6574277320706f6e7a6921'
  - '0x0d82cd113dc35ddda93f38166cd5cde8b88e36a1'
  - 0x
  says: participant 1 takes Ether at 0x0d82cd11
  for:
  - what
  - evidence-2
  - notes
- id: waiting-2
  call: '0xe0a7080052a3768a75454abe3a2d1ea1f6270330'
  fn: participants(uint256)(uint8,bytes,address,bytes)
  args:
  - 2
  is:
  - 0
  - '0x4c6574277320706f6e7a6921'
  - '0x0d82cd113dc35ddda93f38166cd5cde8b88e36a1'
  - 0x
  says: participant 2 takes Ether at 0x0d82cd11
  for:
  - what
  - evidence-2
  - notes
- id: waiting-3
  call: '0xe0a7080052a3768a75454abe3a2d1ea1f6270330'
  fn: participants(uint256)(uint8,bytes,address,bytes)
  args:
  - 3
  is:
  - 0
  - '0x4c6574277320706f6e7a6921'
  - '0x0d82cd113dc35ddda93f38166cd5cde8b88e36a1'
  - 0x
  says: participant 3 takes Ether at 0x0d82cd11
  for:
  - what
  - evidence-2
  - notes
- id: idx
  call: '0xe0a7080052a3768a75454abe3a2d1ea1f6270330'
  fn: payoutIdx()(uint256)
  is: 1
  says: participant 1 is next in line
  for:
  - evidence-2
  - notes
- id: fees-now
  call: '0xe0a7080052a3768a75454abe3a2d1ea1f6270330'
  fn: collectedFees()(uint256)
  is: 0
  says: no fee waits for the owner
  for:
  - notes
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x730d82cd113dc35ddda93f38166cd5cde8b88e36a131611fe0526000600060006000670de0b6b3a764000073e0a7080052a3768a75454abe3a2d1ea1f62703305af1612000526000600060006000670de0b6b3a764000073e0a7080052a3768a75454abe3a2d1ea1f62703305af1612000526000600060006000670de0b6b3a764000073e0a7080052a3768a75454abe3a2d1ea1f62703305af161200052611fe051730d82cd113dc35ddda93f38166cd5cde8b88e36a13103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000257853b1dd8e0000'
  says: three entries by a third party pay participant 1 2.7 ETH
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
      code: '0x730d82cd113dc35ddda93f38166cd5cde8b88e36a131611fe0526000600060006000670de0b6b3a764000073e0a7080052a3768a75454abe3a2d1ea1f62703305af1612000526000600060006000670de0b6b3a764000073e0a7080052a3768a75454abe3a2d1ea1f62703305af1612000526000600060006000670de0b6b3a764000073e0a7080052a3768a75454abe3a2d1ea1f62703305af161200052611fe051730d82cd113dc35ddda93f38166cd5cde8b88e36a13103612020526040612000f3'
    '0x0d82cd113dc35ddda93f38166cd5cde8b88e36a1':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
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
      code: '0x6000600060006000670de0b6b3a764000073e0a7080052a3768a75454abe3a2d1ea1f62703305af1612000527fc80c28a200000000000000000000000000000000000000000000000000000000600052602061202060046000600073e0a7080052a3768a75454abe3a2d1ea1f62703305af1506040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005'
  says: 'a 1 ETH entry is accepted: the participant count goes from 4 to 5'
  for:
  - what
  - evidence-2
  - notes
- id: count
  call: '0xe0a7080052a3768a75454abe3a2d1ea1f6270330'
  fn: getNumberOfParticipants()(uint256)
  is: 4
  says: 4 participants have entered
  for:
  - evidence-2
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe0a7080052a3768a75454abe3a2d1ea1f6270330'
  is: 0
  says: the contract holds nothing
  for:
  - evidence-2
  - notes
- id: standin-code
  code: '0x0d82cd113dc35ddda93f38166cd5cde8b88e36a1'
  is: empty
  says: that account has no code at the block
  for:
  - notes
- id: same-code
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x737011f3edc7fa43c81440f9f43a6458174113b1623f73e0a7080052a3768a75454abe3a2d1ea1f62703303f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its code hash equals that of 0x7011f3ed, whose card is confirmed
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a3fd-0734-717c-921a-8160f8a4b3ef, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every third 1 ETH entry pays the queue head 2.7 ETH by an unchecked 2,300-gas send that a coded payee misses; participants 1 to 3 wait, and it still takes entries."
  claims: "51e22713d808797bbb4fae65fdbf11a8c4b5a913c4230731f397904bf8baa118"
related: []
---

## What happens

Pyramid is a queue, empty of ETH but open: each 1 ETH entry lines its sender up, and every third entry pays the head 2.7 ETH with send. A participant whose code can't take the 2,300-gas stipend is passed over and its payout stays in the contract. Three entries of one account still wait.

## Evidence

- [enter](https://etherscan.io/address/0xe0a7080052a3768a75454abe3a2d1ea1f6270330#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xe0a7080052a3768a75454abe3a2d1ea1f6270330#code) holds nothing at the block: participants 1 to 3 of its queue, all one account, wait for three new entries each, and it still takes entries.

## Reviewer notes

### Mechanism

enter (lines 36-86), also reached by the fallback, keeps 1 ETH of each entry, queues msg.sender for an Ether payout (line 59), and on every third entry (line 74) sends the queue head 2.7 ETH (line 79) without checking the result, then advances payoutIdx (line 84). The owner's collectFees (lines 92-97) pays only collectedFees, 0 at the block. Four participants have entered; participant 0 asked for a Bitcoin payout and is already behind the head, and participants 1 to 3 are one account, 0x0d82cd11 (no code). The third new entry pays the first of them. A send to an account whose code needs more than 2,300 gas fails and the sender's transaction still succeeds, so the payout is lost to that account.

Dormant, but usable: entry is open, and each third entry pays one of the three that wait. The contract runs the code of 0x7011f3edc7fa43c81440f9f43a6458174113b162, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source; the line numbers refer to it.
- Executed as read-only calls at the block, with a stand-in for the sender: the payout reaches the account while it has no code, and nothing reaches it once it has code that writes storage (over 2,300 gas). A last call checks that a new entry is accepted.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: collectFees, setBitcoinBridge and setOwner are the only owner functions.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4338: filed as a candidate under PQ-40: an empty copy of a carded code that still takes entries, which gets a card by the lead's ruling of that day.
- 2026-12-23: #4874: confirmed: a deposit goes in at the block and a payout to a coded payee fails on the stipend; rating and copies follow the parent card.
- 2026-12-24: #5097: at 26,690,000, 4 accounts are owed or hold value; no refused account is established at 26,699,774.
