---
id: doubler-9605373a-stipend-locked-payout
format: 2
title: 'Doubler pays queued participants only by transfers a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by transfer; a coded participant can''t be paid, and it blocks everyone behind it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x9605373acd82d2b9d0b39e0037d2b462db38fd10"
  name: "Doubler"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9605373acd82d2b9d0b39e0037d2b462db38fd10#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x18cb6385df91b20913ca0a8d7e1f7a7608637a15"
value:
  usd: 270
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves its ETH.'
evidence_level: source
checks:
- id: record
  source: '0x9605373acd82d2b9d0b39e0037d2b462db38fd10'
  file: Doubler.sol
  line: 139
  has: 'users.push(User(msg.sender, msg.value));'
  says: 'each entrant is stored as msg.sender'
  for: [what, evidence-1, whose]
- id: push
  source: '0x9605373acd82d2b9d0b39e0037d2b462db38fd10'
  file: Doubler.sol
  line: 146
  has: 'users[currentlyPaying].addr.transfer(sendAmount);'
  says: 'the payout is a transfer'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73006bd85b018f599422c02b5a5833107fc0e93f0f31611fe0527fb688a36300000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000016345785d8a0000739605373acd82d2b9d0b39e0037d2b462db38fd105af161200052611fe05173006bd85b018f599422c02b5a5833107fc0e93f0f3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000002c68af0bb140000'
  says: 'one entry of 0.1 ETH by a third party pay the next in line 0.2 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73006bd85b018f599422c02b5a5833107fc0e93f0f31611fe0527fb688a36300000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000016345785d8a0000739605373acd82d2b9d0b39e0037d2b462db38fd105af161200052611fe05173006bd85b018f599422c02b5a5833107fc0e93f0f3103612020526040612000f3'
    '0x006bd85b018f599422c02b5a5833107fc0e93f0f':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: idx
  call: '0x9605373acd82d2b9d0b39e0037d2b462db38fd10'
  fn: currentlyPaying()(uint256)
  is: 9
  says: 'entry 9, counted from 0, is next in line'
  for: [evidence-2, notes]
- id: head-code
  code: '0x006bd85b018f599422c02b5a5833107fc0e93f0f'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x9605373acd82d2b9d0b39e0037d2b462db38fd10']
  is: 180000000000000000
  says: 'the contract holds 0.18 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: join() pays the queue head by transfer, so a coded head reverts every later entry; checks pass at block 26,660,000."
  claims: "3f018eb8a491372285468c17a03e089fd51ef22643299b06f4dd1b3f713db7f1"
related: []
---

## What happens

Doubler is a queue: each entry lines its sender up for twice what it paid, and later entries pay the head of the queue with transfer. A participant whose account has code that can't take the 2,300-gas stipend makes every later entry fail, so the queue stops.

## Evidence

- [join](https://etherscan.io/address/0x9605373acd82d2b9d0b39e0037d2b462db38fd10#code) queues each entrant and pays the queue head with a transfer in a later entrant's transaction.
- [The contract](https://etherscan.io/address/0x9605373acd82d2b9d0b39e0037d2b462db38fd10#code) holds 0.18 ETH; 13 of 22 entries still wait, and the next one put in 0.1 ETH, so new entries must come first.

## Reviewer notes

### Mechanism

join() stores msg.sender (line 139) and pays the head of the queue once the pot covers its payout (line 146). A transfer to an account whose code needs more than 2,300 gas fails and reverts the entry, so the queue stops at that account for good: neither it nor anyone after it can be paid.

At the block: 22 entries, 9 of them passed or paid; the next is 0x006bd85b (no code) with 0.1 ETH, balance 0.18 ETH. Entry is open to anyone: one entry of 0.1 ETH would pay it 0.2 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: the owner has no function that pays a participant.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 3 accounts are owed or hold value; no refused account is established at 26,699,774.
