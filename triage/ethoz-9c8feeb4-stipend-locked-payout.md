---
id: ethoz-9c8feeb4-stipend-locked-payout
format: 2
title: 'One slot owner''s code at the head of ethoz''s queue stops all new slots'
status: candidate
severity: INFORMATIONAL
justification: 'Each new slot pays the head of the queue by transfer once the money is there; a coded head makes it revert.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x9c8feeb4f6b5e69db5d9dd70b3fffa228aded01f"
  name: "ethoz"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9c8feeb4f6b5e69db5d9dd70b3fffa228aded01f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0fa6aa23f1242174311accf507cd760bc89833b8"
value:
  usd: 75
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued account free of code that can''t take 2,300 gas until it is paid; the queue has no way to skip it.'
evidence_level: source
checks:
- id: record
  source: '0x9c8feeb4f6b5e69db5d9dd70b3fffa228aded01f'
  file: browser/testo.sol
  line: 129
  has: 'ethozslots[ethzslotid] = newslot;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x9c8feeb4f6b5e69db5d9dd70b3fffa228aded01f'
  file: browser/testo.sol
  line: 149
  has: 'ethozslots[dueslot].uadress.transfer(dueamt);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: sent
  call: '0x9c8feeb4f6b5e69db5d9dd70b3fffa228aded01f'
  fn: lastsent()(uint256)
  is: 1026
  says: 'slot 1026 was the last one paid'
  for: [evidence-2, notes]
- id: next
  call: '0x9c8feeb4f6b5e69db5d9dd70b3fffa228aded01f'
  fn: ethzslotid()(uint256)
  is: 1041
  says: 'the next slot sold is number 1041'
  for: [evidence-2, notes]
- id: pool
  call: '0x9c8feeb4f6b5e69db5d9dd70b3fffa228aded01f'
  fn: ethozbal()(uint256)
  is: 50000000000000000
  says: '0.05 ETH is set aside for payouts'
  for: [evidence-2, notes]
- id: head
  call: '0x9c8feeb4f6b5e69db5d9dd70b3fffa228aded01f'
  fn: ethozslots(uint256)(address,uint256,uint256,uint8)
  args: [1027]
  is: ['0xc9c99316bebb5d17dc5a9742cac012dd1ea7630c', 100000000000000000, 150000000000000000, 1]
  says: 'slot 1027 is 0xc9c99316''s and is due 0.15 ETH'
  for: [evidence-2, notes]
- id: payee-code
  code: '0xc9c99316bebb5d17dc5a9742cac012dd1ea7630c'
  is: delegation
  says: 'that account has an EIP-7702 delegation at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x9c8feeb4f6b5e69db5d9dd70b3fffa228aded01f']
  is: 50000000000000000
  says: 'the contract holds 0.05 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

ethoz is a queue: members buy slots, and each new slot pays the oldest unpaid one with transfer when enough has come in. If that slot's owner has code that can't take the 2,300-gas stipend, the purchase reverts. No slot can be bought then, and the members behind it are never paid.

## Evidence

- [buyslot](https://etherscan.io/address/0x9c8feeb4f6b5e69db5d9dd70b3fffa228aded01f#code) runs in each purchase and pays the stored owner of the next due slot with transfer.
- [The contract](https://etherscan.io/address/0x9c8feeb4f6b5e69db5d9dd70b3fffa228aded01f#code) holds 0.05 ETH. 14 slots wait for 0.15 ETH each; the next purchase brings in enough to pay the first, 0xc9c99316.

## Reviewer notes

### Mechanism

buyslot stores the buyer's slot (line 129), adds 0.1 ETH to ethozbal and, when that covers the slot after lastsent, marks it as sent and pays its owner (line 149). A refusal reverts the purchase, so lastsent never moves.

A slot owner must have had no code when it registered, but one that takes code while it waits stays in the queue. The administrator can withdraw only its own fees.

At the block: balance 0.05 ETH, ethozbal 0.05 ETH, next slot number 1041, lastsent 1026.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Not executed: a purchase needs a registered buyer without an open slot, so the payout was read in the source.
- Ruled out: a claim by a slot owner: none.
- Ruled out: a function that skips a slot: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.01 to 0.1 ETH: its queue or claim is still open.
