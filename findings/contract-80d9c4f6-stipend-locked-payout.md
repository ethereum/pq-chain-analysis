---
id: contract-80d9c4f6-stipend-locked-payout
format: 2
title: 'The10ETHPyramid pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x80d9c4f6209044de069c545f68644419b520a02f"
  name: The10ETHPyramid
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x80d9c4f6209044de069c545f68644419b520a02f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x97eedb324b5ab7ddd100d027e990a05037e61b37"
value:
  usd: 1499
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
  selector: '0x80d9c4f6209044de069c545f68644419b520a02f'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0x80d9c4f6209044de069c545f68644419b520a02f'
  fn: payoutIdx()(uint256)
  is: 12
  says: 'entrant 12 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0x80d9c4f6209044de069c545f68644419b520a02f'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000014'
  says: '20 entrants have joined'
  for: [evidence-2, notes]
- id: pool
  call: '0x80d9c4f6209044de069c545f68644419b520a02f'
  fn: balance()(uint256)
  is: 1000000000000000000
  says: 'the pool counter is 1 ETH'
  for: [notes, whose]
- id: head
  call: '0x80d9c4f6209044de069c545f68644419b520a02f'
  fn: persons(uint256)(address,uint256)
  args: [12]
  is: ['0xd678de961ca01bbaea3e0b347141cd1ed8f10c36', 10000000000000000000]
  says: 'entrant 12 is 0xd678de96 with a 10 ETH entry'
  for: [evidence-2, notes]
- id: head-code
  code: '0xd678de961ca01bbaea3e0b347141cd1ed8f10c36'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x80d9c4f6209044de069c545f68644419b520a02f']
  is: 1000000000000000000
  says: 'the contract holds 1 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enter() queues and pays the head by unchecked send in a later entrant's transaction; no withdraw, collectedFees 0; head 0xd678de96 no code; 1 ETH held."
  claims: "f9cd355252ad9eacc1973e79a689cede1ba133eb584220c6d42739c33502c8b1"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "42ecd36a9949907dad6fef9c2a86fd5d7c92cb7b8b1d094c649ce614885405d7"
related: []
---

## What happens

The10ETHPyramid is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x80d9c4f6209044de069c545f68644419b520a02f#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x80d9c4f6209044de069c545f68644419b520a02f#code) holds 1 ETH; entrant 12 of 20 is next and entered 10 ETH, so its payout waits for new entries.

## Reviewer notes

### Mechanism

Etherscan's verified source: enter() (also the fallback) stores msg.sender as the next entrant (line 46), adds the entry to the pool counter less a fee, and while the counter covers the head's payout sends it (line 63) without checking the result, then reduces the counter and advances payoutIdx. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. At the block: 20 entrants, payoutIdx 12, entrant 12 (0xd678de96, no code) entered 10 ETH, pool counter 1 ETH, balance 1 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only take collectedFees and change the owner.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 5 accounts are owed or hold value; at 26,699,774, 1 has an EIP-7702 delegation: 0xa6e2e910515e6cf485462eeb6e454df33c60cb0e.
