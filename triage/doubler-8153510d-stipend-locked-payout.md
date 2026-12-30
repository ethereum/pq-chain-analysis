---
id: doubler-8153510d-stipend-locked-payout
format: 2
title: Doubler pays queued participants only by sends the next entrant triggers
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
  address: '0x8153510d6b4205ae9fa956b1a3012922ded49350'
  name: Doubler
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x8153510d6b4205ae9fa956b1a3012922ded49350#code
  proxy_of: null
  copies: 4
  family: '0x6a418f2ae93295f3126c2fd64166397b9b33bf2512e62e092849cd055128544d'
  upgradeable: 'no'
  admin: '0x32a44a0d796644840695dd4fd1cc37c56875984a'
value:
  usd: 32
  whose: users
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
  source: '0x8153510d6b4205ae9fa956b1a3012922ded49350'
  file: Doubler.sol
  line: 34
  has: participants[idx].etherAddress = msg.sender;
  says: each entry of 1 ETH or more queues its sender
  for:
  - whose
  - what
  - evidence-1
- id: due
  source: '0x8153510d6b4205ae9fa956b1a3012922ded49350'
  file: Doubler.sol
  line: 45
  has: if (balance > participants[payoutIdx].amount * 2) {
  says: an entry pays the queue head once the pool covers twice its deposit
  for:
  - what
  - evidence-1
- id: push
  source: '0x8153510d6b4205ae9fa956b1a3012922ded49350'
  file: Doubler.sol
  line: 47
  has: participants[payoutIdx].etherAddress.send(transactionAmount);
  says: the payout is a send whose result is not checked
  for:
  - what
  - evidence-1
  - justification
  - action
- id: advance
  source: '0x8153510d6b4205ae9fa956b1a3012922ded49350'
  file: Doubler.sol
  lines:
  - 49
  - 50
  has: balance -= participants[payoutIdx].amount * 2;
  says: the pool and the queue move on either way
  for:
  - what
  - justification
- id: fees
  source: '0x8153510d6b4205ae9fa956b1a3012922ded49350'
  file: Doubler.sol
  lines:
  - 54
  - 59
  has: function collectFees() onlyowner {
  says: the owner can take only collectedFees
  for:
  - action
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies set to 4 to match its copies list; checks pass at block 26,660,000."
  claims: "3becad8ee81fe8ddbc86794c0b6abf9e2d0c5d9fb1eab4937a1386abbba5eb85"
related:
- doubler-c1824278-stipend-locked-payout
---

## What happens

Doubler is a 2016 queue: each entry of 1 ETH or more lines its sender up for 1.8 times its deposit, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x8153510d6b4205ae9fa956b1a3012922ded49350#code) queues each entrant and pays the queue head with an unchecked send in the next entrant's transaction, moving on either way.

## Reviewer notes

### Mechanism

The same code family as 0xc1824278b767d9efb304c63128b1a92babc3fa4b (the same code), whose reviewed card (doubler-c1824278-stipend-locked-payout) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,660,000 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check idx and what rests on it (evidence-2, notes), because it gives FAIL: 0.
- Left out here: check pool and what rests on it (evidence-2, notes), because it gives FAIL: 0.
- Left out here: check head and what rests on it (evidence-2, notes), because it gives FAIL: reverted (eth_call: {'message': 'revert: invalid jump destination', 'code'.
- Left out here: check next and what rests on it (whose, notes), because it gives FAIL: reverted (eth_call: {'code': 3, 'message': 'revert: invalid jump destinati.
- Whose money it is was judged from this address: `queue`.
- Left out with those parts: check head-code.
- Left out with those parts: check fees-now.
- Left out with those parts: check balance.

### History

- 2026-12-22: first written by tools/copies.py from doubler-c1824278-stipend-locked-payout.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; at 26,699,774, the number refused is not established.
- 2026-12-30: a note said whose was left out, though it is filled in; it now names the checks (#209).
- 2026-12-30: a card of its own: it no longer follows the card it was copied from, whose other facts do not hold here. Still to be confirmed by a reader (#209).
