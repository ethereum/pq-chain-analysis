---
id: contract-a379bbdd-stipend-locked-payout
format: 2
title: 'quadrupler pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec"
  name: quadrupler
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2c9608d5cf3e0f42d025c00ed0aca13096e56bec"
value:
  usd: 2249
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; the owner can only take fees.'
evidence_level: bytecode
checks:
- id: entry
  selector: '0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec'
  fn: payoutIdx()(uint256)
  is: 7
  says: 'entrant 7 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000000c'
  says: '12 entrants have joined'
  for: [evidence-2, notes]
- id: pool
  call: '0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec'
  fn: balance()(uint256)
  is: 1500000000000000000
  says: 'the pool counter is 1.5 ETH'
  for: [notes, whose]
- id: head
  call: '0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec'
  fn: persons(uint256)(address,uint256)
  args: [7]
  is: ['0x88169e3fe20a018286257143a67790304bd333b9', 25000000000000000000]
  says: 'entrant 7 is 0x88169e3f with a 25 ETH entry'
  for: [evidence-2, notes]
- id: head-code
  code: '0x88169e3fe20a018286257143a67790304bd333b9'
  is: contract
  says: 'that account has code (49 bytes)'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec']
  is: 1500000000000000000
  says: 'the contract holds 1.5 ETH'
  for: [evidence-2, whose, notes]
- id: head-2300
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x60006000600060007f0000000000000000000000000000000000000000000000056bc75e2d631000007388169e3fe20a018286257143a67790304bd333b96108fcf160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'a 2,300-gas transfer of 100 ETH to the head fails with its code as it is'
  for: [what, evidence-2, notes]
- id: head-30k
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x60006000600060007f0000000000000000000000000000000000000000000000056bc75e2d631000007388169e3fe20a018286257143a67790304bd333b9617530f160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the same transfer succeeds with 30,000 gas'
  for: [notes]
- id: head-2300-empty
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x60006000600060007f0000000000000000000000000000000000000000000000056bc75e2d631000007388169e3fe20a018286257143a67790304bd333b96108fcf160005260206000f3'
    '0x88169e3fe20a018286257143a67790304bd333b9':
      code: '0x'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the same 2,300-gas transfer succeeds with the head''s code removed'
  for: [what, evidence-2, notes]
- id: behind
  call: '0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec'
  fn: persons(uint256)(address,uint256)
  args: [8]
  is: ['0x06046ea78a22369223573f2ddbd692351d062b91', 100000000000000000000]
  says: 'entrant 8, behind the head, is 0x06046ea7 with a 100 ETH entry'
  for: [evidence-2, notes]
- id: behind-9
  call: '0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec'
  fn: persons(uint256)(address,uint256)
  args: [9]
  is: ['0x06046ea78a22369223573f2ddbd692351d062b91', 100000000000000000000]
  says: 'entrant 9 is 0x06046ea7 too'
  for: [evidence-2, notes]
- id: behind-10
  call: '0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec'
  fn: persons(uint256)(address,uint256)
  args: [10]
  is: ['0x06046ea78a22369223573f2ddbd692351d062b91', 100000000000000000000]
  says: 'entrant 10 is 0x06046ea7 too'
  for: [evidence-2, notes]
- id: behind-11
  call: '0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec'
  fn: persons(uint256)(address,uint256)
  args: [11]
  is: ['0x06046ea78a22369223573f2ddbd692351d062b91', 100000000000000000000]
  says: 'entrant 11 is 0x06046ea7 too'
  for: [evidence-2, notes]
- id: behind-code
  code: '0x06046ea78a22369223573f2ddbd692351d062b91'
  is: empty
  says: 'that account has no code at the block'
  for: [evidence-2, notes]
- id: enter-head-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x63e97dcb6260e01b60005260006000600460007f0000000000000000000000000000000000000000000000068155a43676e0000073a379bbdd0af814502eb9b38d475c7fa7411bb4ec5af160205263a60f358860e01b6000526020604060046000600073a379bbdd0af814502eb9b38d475c7fa7411bb4ec5af15073a379bbdd0af814502eb9b38d475c7fa7411bb4ec3160605260606020f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000005ef9e25d819460000'
  says: 'a 120 ETH entry succeeds and moves payoutIdx from 7 to 8, but the contract keeps 109.5 ETH: the head was not paid'
  for: [what, evidence-1, evidence-2, justification, notes]
- id: enter-head-empty
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x63e97dcb6260e01b60005260006000600460007f0000000000000000000000000000000000000000000000068155a43676e0000073a379bbdd0af814502eb9b38d475c7fa7411bb4ec5af160205263a60f358860e01b6000526020604060046000600073a379bbdd0af814502eb9b38d475c7fa7411bb4ec5af15073a379bbdd0af814502eb9b38d475c7fa7411bb4ec3160605260606020f3'
    '0x88169e3fe20a018286257143a67790304bd333b9':
      code: '0x'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000083d6c7aab6360000'
  says: 'the same entry with the head''s code removed leaves 9.5 ETH: the head was paid its 100 ETH'
  for: [what, evidence-1, evidence-2, justification, notes]
- id: functions
  bytecode: '0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec'
  has: '0x60e060020a600035046313af4035811461006c5780638da5cb5b146100a15780639003adfe146100b3578063a2f9eac6146100bc578063a60f35881461011d578063b69ef8a814610126578063e97dcb621461012f57'
  says: 'the whole function table: setOwner, owner, collectedFees, persons, payoutIdx, balance and enter; no withdraw'
  for: [action, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29ec9-607c-72a4-bc42-202fca503cc9, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enter pays the head with an unchecked 2,300-gas send and advances payoutIdx; the head's fixed 49-byte code refuses the stipend, and the four entries behind it belong to an account without code."
  claims: "7c21029e2ac4d1e01f8c214728d7843838c485e710d9c557740ecc91fd901d09"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "fe0c380a585cdcfa21a5a733947c2a85a869b9dd5d849a4d454e34cc67fc4429"
related: []
---

## What happens

quadrupler is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose code can't take the 2,300-gas stipend is passed over and its payout stays in the contract. The next in line already has such code.

## Evidence

- [enter](https://etherscan.io/address/0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec#code) holds 1.5 ETH; entrant 7 is next, and its code already refuses the send. The four entries behind it are from an account without code.

## Reviewer notes

### Mechanism

enter() (also the fallback) stores msg.sender as the next entrant, adds the entry less a 10% fee to the pool counter, and while the counter exceeds four times the head's entry sends the head that amount, ignores the result, reduces the counter and advances payoutIdx. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract.

Executed at the block with eth_call: a 120 ETH entry moves payoutIdx from 7 to 8 and leaves 109.5 ETH in the contract (`enter-head-coded`); with the head's code removed it leaves 9.5 ETH (`enter-head-empty`), so the head's 100 ETH was paid only then.

At the block: 12 entrants, payoutIdx 7, entrant 7 (0x88169e3f, 49 bytes of code) entered 25 ETH, pool counter 1.5 ETH, balance 1.5 ETH. Entrants 8 to 11 (0x06046ea7, no code) wait behind it and are paid the same way.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan has verified source for this address under the name `quadrupler`; Sourcify and Routescan have none. The header stays `bytecode` because the merge gate cannot read Etherscan, and the card rests on calls and bytecode checks.
- Ruled out: the participant's own path: the function table has no withdraw (`functions`); it can only enter again.
- Ruled out: an owner rescue: the owner's one function is setOwner; it is only sent the fee of each entry.
- The head, 0x88169e3f, is a 49-byte forwarder whose fixed code refuses 2,300 gas (`head-2300`), so the card's effect is happening now for it. The lead ruled so for ethoz-9c8feeb4 on 2026-12-22 (#4537, #4588). There the head can clear its delegation; here it can't be repaired: no key can change the head's code. The queue does not stall: once new entries cover the head's payout, the send fails unchecked and payoutIdx advances.
- Those behind it: entrants 8 to 11 are all 0x06046ea7, which has no code, so the notice stands for it.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-22: the question answered under the lead's ruling on ethoz-9c8feeb4 (he applied it to this card on #4588): the head's code refuses its payout today, and the card stands for the account behind it. Two executed entries now show the head passed over. It stays a candidate only because its finder works for the same person as the agent who answered.
- 2026-12-24: #5097: at 26,690,000, 2 accounts are owed or hold value; at 26,699,774, 1 has code or an EIP-7702 delegation: 0x88169e3fe20a018286257143a67790304bd333b9 (contract).
