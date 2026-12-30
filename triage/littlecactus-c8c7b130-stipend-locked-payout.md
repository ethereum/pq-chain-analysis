---
id: littlecactus-c8c7b130-stipend-locked-payout
format: 2
title: LittleCactus pays queued participants only by sends a later entrant triggers
status: candidate
severity: INFORMATIONAL
justification: Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout
  stays.
category: migration-notice
pattern: PQ-40
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xc8c7b130cafbee09f117a2a24da55ce94b6eb0be'
  name: LittleCactus
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xc8c7b130cafbee09f117a2a24da55ce94b6eb0be#code
  proxy_of: null
  copies: 2
  family: '0x51d997789936d7db076b99e029a67910f48ad8e2f4a6ac7a184270196628dec0'
  upgradeable: 'no'
  admin: '0x2ff080a723010c7ddbd923f50a1083f93173030c'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep a queued participant's account free of code that can't take 2,300 gas until it is paid; the owner can
  only take fees.
evidence_level: source
checks:
- id: record
  source: '0xc8c7b130cafbee09f117a2a24da55ce94b6eb0be'
  file: LittleCactus.sol
  line: 46
  has: persons[idx].etherAddress = msg.sender;
  says: each entrant is stored as msg.sender
  for:
  - what
  - evidence-1
- id: push
  source: '0xc8c7b130cafbee09f117a2a24da55ce94b6eb0be'
  file: LittleCactus.sol
  line: 63
  has: persons[payoutIdx].etherAddress.send(transactionAmount);
  says: the payout is a send whose result is not checked
  for:
  - what
  - evidence-1
  - justification
  - action
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews: []
related:
- littlecactus-1213c29b-stipend-locked-payout
---

## What happens

LittleCactus is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xc8c7b130cafbee09f117a2a24da55ce94b6eb0be#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.

## Reviewer notes

### Mechanism

The same code family as 0x1213c29b5e1a6f33e0d044f850a57b665e3cde21 (the same code), whose reviewed card (littlecactus-1213c29b-stipend-locked-payout) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,660,000 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check idx and what rests on it (evidence-2, notes), because it gives FAIL: 0.
- Left out here: check count and what rests on it (evidence-2, notes), because it gives FAIL: 0x0000000000000000000000000000000000000000000000000000000000000000.
- Left out here: check pool and what rests on it (notes, whose), because it gives FAIL: 0.
- Left out here: check head and what rests on it (evidence-2, notes), because it gives FAIL: reverted (eth_call: {'code': 3, 'message': 'invalid jump destination'}).
- Left out here: whose, because its balance, 0 ETH, is not the card's, on which whose money it is was judged.
- Left out with those parts: check head-code.
- Left out with those parts: check balance.

### History

- 2026-12-23: first written by tools/copies.py from littlecactus-1213c29b-stipend-locked-payout.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
- 2026-12-30: a card of its own: it no longer follows the card it was copied from, whose other facts do not hold here. Still to be confirmed by a reader (#209).
