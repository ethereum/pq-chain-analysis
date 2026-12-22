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
- id: head-2300
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x60006000600060007f0000000000000000000000000000000000000000000000000214e8348c4f000073c9c99316bebb5d17dc5a9742cac012dd1ea7630c6108fcf160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'a 2,300-gas transfer of 0.15 ETH to the head, 0xc9c99316, fails with its code as it is'
  for: [what, evidence-2, notes]
- id: head-2300-empty
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x60006000600060007f0000000000000000000000000000000000000000000000000214e8348c4f000073c9c99316bebb5d17dc5a9742cac012dd1ea7630c6108fcf160005260206000f3'
    '0xc9c99316bebb5d17dc5a9742cac012dd1ea7630c':
      code: '0x'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the same transfer succeeds with the head''s code removed'
  for: [what, evidence-2, notes]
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

ethoz is a queue: members buy slots, and each new slot pays the oldest unpaid one with transfer when enough has come in. The slot next in line already has code that can't take the 2,300-gas stipend, so a purchase reverts today. No slot can be bought, and the members behind it are never paid.

## Evidence

- [buyslot](https://etherscan.io/address/0x9c8feeb4f6b5e69db5d9dd70b3fffa228aded01f#code) runs in each purchase and pays the stored owner of the next due slot with transfer.
- [The contract](https://etherscan.io/address/0x9c8feeb4f6b5e69db5d9dd70b3fffa228aded01f#code) holds 0.05 ETH. 14 slots wait for 0.15 ETH each; the next purchase would pay the first, 0xc9c99316, whose code refuses the 2,300-gas stipend.

## Reviewer notes

### Mechanism

buyslot stores the buyer's slot (line 129), adds 0.1 ETH to ethozbal and, when that covers the slot after lastsent, marks it as sent and pays its owner (line 149). A refusal reverts the purchase, so lastsent never moves.

A slot owner must have had no code when it registered (register checks the code size, line 94), but one that takes code while it waits stays in the queue. The administrator can withdraw only its own fees.

At the block: balance 0.05 ETH, ethozbal 0.05 ETH, next slot number 1041, lastsent 1026. Slot 1027 is next: 0xc9c99316, due 0.15 ETH. Its account has an EIP-7702 delegation whose receive needs more than 2,300 gas; a 2,300-gas transfer to it fails even with the account and its delegate warm, and 30,000 gas succeeds. A simulated buynewslot reverts with the head's code as it is and succeeds when its code is removed.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: a 2,300-gas transfer of 0.15 ETH to the head, 0xc9c99316, fails as its code is and succeeds with its code removed.
- Executed as a read-only call at the block, with a buyer's user record set by a state override: buynewslot reverts as the head's code is and succeeds with its code removed.
- Ruled out: a claim by a slot owner: none.
- Ruled out: a function that skips a slot: none.

### Questions

- The head, 0xc9c99316, already has code (an EIP-7702 delegation) whose receive refuses the 2,300-gas stipend, and the next purchase already reverts at the block with nobody migrating. PQ-40 excludes a push that already fails with nobody migrating, including a recipient whose code already refuses it. Is this entry not affected, or does it stay because the holder can clear the delegation and the queue is otherwise open?

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.01 to 0.1 ETH: its queue or claim is still open.
- 2026-12-22: #4537: the head's delegation found to refuse the 2,300-gas stipend; a simulated purchase already reverts at the block; kept a candidate with the question.
