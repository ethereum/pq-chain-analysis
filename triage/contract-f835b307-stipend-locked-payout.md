---
id: contract-f835b307-stipend-locked-payout
format: 2
title: thesimplegame pays queued participants only by sends a later entrant triggers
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
  address: '0xf835b307bc5348194ae01ed729170c84217ba688'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xf835b307bc5348194ae01ed729170c84217ba688#code
  proxy_of: null
  copies: 3
  family: '0x3ebf95461454a9a03cd1be9ab6eb4c9a7cfe8bb94d80fd6f467116554f520bf2'
  upgradeable: 'no'
  admin: '0x2c9608d5cf3e0f42d025c00ed0aca13096e56bec'
value:
  usd: 870
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep a queued participant's account free of code that can't take 2,300 gas until it is paid; the owner can
  only take fees.
evidence_level: bytecode
checks:
- id: entry
  selector: '0xf835b307bc5348194ae01ed729170c84217ba688'
  fn: enter()
  says: the code has enter(), the function that queues and pays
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
- contract-7894ccf2-stipend-locked-payout
---

## What happens

thesimplegame is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xf835b307bc5348194ae01ed729170c84217ba688#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.

## Reviewer notes

### Mechanism

The same code family as 0x7894ccf2997c8c89a80b86faa012d09d53ed48b9 (the same code), whose reviewed card (contract-7894ccf2-stipend-locked-payout) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,660,000 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check idx and what rests on it (evidence-2, notes), because it gives FAIL: 12.
- Left out here: check count and what rests on it (evidence-2, notes), because it gives FAIL: 0x000000000000000000000000000000000000000000000000000000000000001e.
- Left out here: check head and what rests on it (evidence-2, notes), because it gives FAIL: 0x04528fb91840ce4bcfc7390919a455d530da8ecb, 400000000000000000.
- Left out here: whose, because its balance, 0.58 ETH, is not the card's, on which whose money it is was judged.
- Left out with those parts: check pool.
- Left out with those parts: check head-code.
- Left out with those parts: check balance.

### History

- 2026-12-22: Written by script from the reviewed card of the same code (contract-7894ccf2-stipend-locked-payout), by tools/copies.py; no reader has read this address.
