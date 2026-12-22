---
id: dynamicpyramid-6b62497f-stipend-locked-payout
format: 2
title: DynamicPyramid pays queued participants only by sends a later entrant triggers
status: candidate
severity: INFORMATIONAL
justification: A later entry pays the queue by unchecked send; a coded participant is passed over and its payout
  stays, with no exit.
category: migration-notice
pattern: PQ-40
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d'
  name: DynamicPyramid
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d#code
  proxy_of: null
  copies: 4
  family: '0x6291d69f86f62322716234e4ab2d3449eca5bf0c3a31d6b69e332c708d5e6940'
  upgradeable: 'no'
  admin: null
value:
  usd: 167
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
- id: queue
  source: '0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d'
  file: DynamicPyramid.sol
  line: 49
  has: participants.push(Participant(msg.sender, (msg.value * pyramidMultiplier) / 100));
  says: each entry queues its sender with a payout
  for:
  - what
  - evidence-1
- id: loop
  source: '0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d'
  file: DynamicPyramid.sol
  line: 60
  has: while (balance > participants[payoutOrder].payout) {
  says: a later entry pays queued participants while the pool covers them
  for:
  - what
  - evidence-1
- id: push
  source: '0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d'
  file: DynamicPyramid.sol
  line: 62
  has: participants[payoutOrder].etherAddress.send(payoutToSend);
  says: the payout is a send whose result is not checked
  for:
  - what
  - evidence-1
  - justification
  - action
- id: advance
  source: '0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d'
  file: DynamicPyramid.sol
  lines:
  - 64
  - 65
  has: balance -= participants[payoutOrder].payout;
  says: the pool and the queue move on either way
  for:
  - what
  - justification
- id: fees
  source: '0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d'
  file: DynamicPyramid.sol
  lines:
  - 70
  - 75
  has: function collectAllFees() onlyowner {
  says: the owner can take only collectedFees
  for:
  - action
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews: []
related:
- dynamicpyramid-a9e4e3b1-stipend-locked-payout
---

## What happens

DynamicPyramid is a 2016 pyramid: each entry of 1 ETH or more queues its sender for a multiple back, and later entries pay the queue in order with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0x6b62497fc36e1f47c4c2d9f29fdf28cc3ebed72d#code) queues each entrant and pays earlier ones with an unchecked send in the later entrant's transaction, moving on either way.

## Reviewer notes

### Mechanism

The same code family as 0xa9e4e3b1da2462752aea980698c335e70e9ab26c (the same code), whose reviewed card (dynamicpyramid-a9e4e3b1-stipend-locked-payout) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,660,000 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check pool and what rests on it (evidence-2, notes, whose), because it gives FAIL: 0x0000000000000000000000000000000000000000000000000000000000000000.
- Left out here: check fees-held and what rests on it (whose, notes), because it gives FAIL: 0x000000000000000000000000000000000000000000000000002386f26fc10000.
- Left out here: check order and what rests on it (evidence-2, notes), because it gives FAIL: 0x0000000000000000000000000000000000000000000000000000000000000000.
- Left out here: check count and what rests on it (notes), because it gives FAIL: 0x0000000000000000000000000000000000000000000000000000000000000000.
- Left out here: check head-payout and what rests on it (evidence-2, notes), because it gives FAIL: 0x0000000000000000000000000000000000000000000000000000000000000000.
- Left out here: whose, because its balance, 0.111 ETH, is not the card's, on which whose money it is was judged.
- Left out with those parts: check head.
- Left out with those parts: check head-code.
- Left out with those parts: check balance.

### History

- 2026-12-22: Written by script from the reviewed card of the same code (dynamicpyramid-a9e4e3b1-stipend-locked-payout), by tools/copies.py; no reader has read this address.
