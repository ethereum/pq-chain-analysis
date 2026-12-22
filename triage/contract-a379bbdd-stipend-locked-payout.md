---
id: contract-a379bbdd-stipend-locked-payout
format: 2
title: 'quadrupler pays queued participants only by sends a later entrant triggers'
status: candidate
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec"
  name:
  project:
  label:
  code: bytecode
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

quadrupler is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xa379bbdd0af814502eb9b38d475c7fa7411bb4ec#code) holds 1.5 ETH; entrant 7 of 12 is next and entered 25 ETH, so its payout waits for new entries.

## Reviewer notes

### Mechanism

Etherscan's verified source: enter() (also the fallback) stores msg.sender as the next entrant (line 46), adds the entry to the pool counter less a fee, and while the counter covers the head's payout sends it (line 63) without checking the result, then reduces the counter and advances payoutIdx. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. At the block: 12 entrants, payoutIdx 7, entrant 7 (0x88169e3f, 49 bytes of code) entered 25 ETH, pool counter 1.5 ETH, balance 1.5 ETH. A 2,300-gas send to 0x88169e3f fails at the block (executed with eth_call): its forwarder CALLCODEs its library with value, which costs more than the stipend; entrants 8 to 11 (0x06046ea7, no code) wait behind it and are paid the same way.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only take collectedFees and change the owner.

### Questions

- A 2,300-gas send to entrant 7 (0x88169e3f) fails at the block (executed with eth_call): its 49-byte forwarder CALLCODEs its library with value, which costs more than the stipend. Its payout already fails today with nobody migrating; entrants 8 to 11 wait behind it and are paid the same way. Does the card stand for them, or is it not affected because the next recipient's code already refuses the stipend?

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
