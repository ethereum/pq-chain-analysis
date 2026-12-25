---
id: ethoz-9c8feeb4-stipend-locked-payout
format: 2
title: 'One slot owner''s code at the head of ethoz''s queue stops all new slots'
status: confirmed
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
action: 'Keep a queued account free of code that can''t take 2,300 gas until it is paid; the head can clear its delegation to unblock the queue.'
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
- id: head-30k
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x60006000600060007f0000000000000000000000000000000000000000000000000214e8348c4f000073c9c99316bebb5d17dc5a9742cac012dd1ea7630c617530f160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the same 0.15 ETH transfer to the head succeeds with 30,000 gas'
  for: [what, evidence-2, notes]
- id: buy-reverts
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x60006000600060007f000000000000000000000000000000000000000000000000017508f1956a8000739c8feeb4f6b5e69db5d9dd70b3fffa228aded01f5af160005260206000f3'
    '0x9c8feeb4f6b5e69db5d9dd70b3fffa228aded01f':
      stateDiff:
        '0x3295498480ce0c2310ac70810aaa820ed528a4e936a24e8967fe23a50004dab5': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x3295498480ce0c2310ac70810aaa820ed528a4e936a24e8967fe23a50004dab6': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'a purchase through the receive function from a registered buyer reverts with the head''s code as it is'
  for: [what, evidence-2, notes]
- id: buy-ok
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x60006000600060007f000000000000000000000000000000000000000000000000017508f1956a8000739c8feeb4f6b5e69db5d9dd70b3fffa228aded01f5af160005260206000f3'
    '0x9c8feeb4f6b5e69db5d9dd70b3fffa228aded01f':
      stateDiff:
        '0x3295498480ce0c2310ac70810aaa820ed528a4e936a24e8967fe23a50004dab5': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x3295498480ce0c2310ac70810aaa820ed528a4e936a24e8967fe23a50004dab6': '0x0000000000000000000000000000000000000000000000000000000000000000'
    '0xc9c99316bebb5d17dc5a9742cac012dd1ea7630c':
      code: '0x'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the same purchase succeeds with the head''s code removed'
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
reviews:
- who: "skylenet:T-01a29d7f-8f16-773c-95ea-6350136da2ff, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a 2,300-gas transfer to the head fails and a simulated purchase reverts, while 30,000 gas and removing its delegation succeed; the head's delegation is the repair condition."
  claims: "d4e87753e54ac2f5bd937e978abeea7c9b0996adccb286bb420ba18d1ad0d42f"
related: []
---

## What happens

ethoz is a queue: members buy slots, and each new slot pays the oldest unpaid one with transfer when enough has come in. The slot next in line already has an EIP-7702 delegation that can't take the 2,300-gas stipend, so a purchase reverts today. The queue moves once its owner clears the delegation.

## Evidence

- [buyslot](https://etherscan.io/address/0x9c8feeb4f6b5e69db5d9dd70b3fffa228aded01f#code) runs in each purchase and pays the stored owner of the next due slot with transfer.
- [The contract](https://etherscan.io/address/0x9c8feeb4f6b5e69db5d9dd70b3fffa228aded01f#code) holds 0.05 ETH. 14 slots wait for 0.15 ETH each; the next purchase would pay the first, 0xc9c99316, whose delegation refuses the 2,300-gas stipend until its owner clears it.

## Reviewer notes

### Mechanism

buyslot stores the buyer's slot (line 129), adds 0.1 ETH to ethozbal and, when that covers the slot after lastsent, marks it as sent and pays its owner (line 149). A refusal reverts the purchase, so lastsent never moves.

A slot owner must have had no code when it registered (register checks the code size, line 94), but one that takes code while it waits stays in the queue. The administrator can withdraw only its own fees.

At the block: balance 0.05 ETH, ethozbal 0.05 ETH, next slot number 1041, lastsent 1026. Slot 1027 is next: 0xc9c99316, due 0.15 ETH. Its account has an EIP-7702 delegation whose receive needs more than 2,300 gas; a 2,300-gas transfer to it fails even with the account and its delegate warm, and 30,000 gas succeeds. A simulated purchase through the receive function reverts with the head's code as it is and succeeds when its code is removed.

The head's delegation is the repair condition: only the head's key can clear it (or move to a delegate whose receive fits the stipend). Until then every purchase reverts and nobody behind slot 1027 can be paid; no function skips a slot and the owner cannot change it.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: a 2,300-gas transfer of 0.15 ETH to the head, 0xc9c99316, fails as its code is, succeeds with 30,000 gas, and succeeds with its code removed.
- Executed as a read-only call at the block, with a buyer's user record set by a state override: a purchase through the receive function reverts as the head's code is and succeeds with its code removed.
- Ruled out: a claim by a slot owner: none.
- Ruled out: a function that skips a slot: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.01 to 0.1 ETH: its queue or claim is still open.
- 2026-12-22: #4537: the head's delegation found to refuse the 2,300-gas stipend; a simulated purchase already reverts at the block; kept a candidate with the question.
- 2026-12-22: #4537: lead's ruling of 12:46: the head's delegation is the card's effect happening now and a repair condition only the head controls; checks added for the simulated purchase revert and the 30,000-gas success; confirmed by a second reader.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; at 26,699,774, 1 has an EIP-7702 delegation: 0xc9c99316bebb5d17dc5a9742cac012dd1ea7630c.
