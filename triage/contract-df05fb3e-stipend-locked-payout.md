---
id: contract-df05fb3e-stipend-locked-payout
format: 2
title: Doubler pays queued participants only by sends a later entrant triggers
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
  address: '0xdf05fb3eab68898ec07cadba5849c30fafe9b113'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xdf05fb3eab68898ec07cadba5849c30fafe9b113#code
  proxy_of: null
  copies: 3
  family: '0x5800ad62daeec286ed87fdc90a35b07a45858efacac29ecff30968b27e5d77d1'
  upgradeable: 'no'
  admin: '0x55eaf253f6cbf6b7bcbc18942acc41006a3a0cc3'
value:
  usd: 445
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
  selector: '0xdf05fb3eab68898ec07cadba5849c30fafe9b113'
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
- contract-ca7c390f-stipend-locked-payout
---

## What happens

Doubler is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xdf05fb3eab68898ec07cadba5849c30fafe9b113#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.

## Reviewer notes

### Mechanism

The same code family as 0xca7c390f8f843a8c3036841fde755e5d0acb97da (the same code), whose reviewed card (contract-ca7c390f-stipend-locked-payout) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,660,000 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check idx and what rests on it (evidence-2, notes), because it gives FAIL: 6.
- Left out here: check count and what rests on it (evidence-2, notes), because it gives FAIL: 0x000000000000000000000000000000000000000000000000000000000000000a.
- Left out here: check pool and what rests on it (notes, whose), because it gives FAIL: 297000000000000000.
- Left out here: check head and what rests on it (evidence-2, notes), because it gives FAIL: reverted (eth_call: {'code': 3, 'message': 'revert: invalid jump destinati.
- Left out here: whose, because its balance, 0.297 ETH, is not the card's, on which whose money it is was judged.
- Left out with those parts: check head-code.
- Left out with those parts: check balance.

### History

- 2026-12-22: Written by script from the reviewed card of the same code (contract-ca7c390f-stipend-locked-payout), by tools/copies.py; no reader has read this address.
