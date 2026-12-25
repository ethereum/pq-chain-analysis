---
id: contract-1afd9522-stipend-locked-payout
format: 2
title: 'smallponzi pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1afd952269873fe009c7bdff5f07fd91605a7227"
  name: smallponzi
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1afd952269873fe009c7bdff5f07fd91605a7227#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x89a64c31240eee15e8884667ad1877761c63afe6"
value:
  usd: 1589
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
  selector: '0x1afd952269873fe009c7bdff5f07fd91605a7227'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0x1afd952269873fe009c7bdff5f07fd91605a7227'
  fn: payoutIdx()(uint256)
  is: 7
  says: 'entrant 7 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0x1afd952269873fe009c7bdff5f07fd91605a7227'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000000d'
  says: '13 entrants have joined'
  for: [evidence-2, notes]
- id: pool
  call: '0x1afd952269873fe009c7bdff5f07fd91605a7227'
  fn: balance()(uint256)
  is: 1059681212121212124
  says: 'the pool counter is 1.0597 ETH'
  for: [notes, whose]
- id: head
  call: '0x1afd952269873fe009c7bdff5f07fd91605a7227'
  fn: persons(uint256)(address,uint256)
  args: [7]
  is: ['0x5dec981c2216c6390475dd891909a4b023919267', 1000000000000000000]
  says: 'entrant 7 is 0x5dec981c with a 1 ETH entry'
  for: [evidence-2, notes]
- id: head-code
  code: '0x5dec981c2216c6390475dd891909a4b023919267'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x1afd952269873fe009c7bdff5f07fd91605a7227']
  is: 1059681212121212124
  says: 'the contract holds 1.0597 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: enter() queues the sender and pays the queue head by unchecked send; no withdraw, owner takes only collectedFees (0); head 0x5dec981c no code; 1.0597 ETH held."
  claims: "519943155d58b91d7087379c5099a6ed2d5acc7045684a0a660f4a2b16fafae4"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "04b7e1956d28b228ecdbffba6e61518a890b88772c415267426013eaa06383d2"
related: []
---

## What happens

smallponzi is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x1afd952269873fe009c7bdff5f07fd91605a7227#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x1afd952269873fe009c7bdff5f07fd91605a7227#code) holds 1.0597 ETH; entrant 7 of 13 is next and entered 1 ETH, so its payout waits for new entries.

## Reviewer notes

### Mechanism

Etherscan's verified source: enter() (also the fallback) stores msg.sender as the next entrant (line 46), adds the entry to the pool counter less a fee, and while the counter covers the head's payout sends it (line 63) without checking the result, then reduces the counter and advances payoutIdx. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. At the block: 13 entrants, payoutIdx 7, entrant 7 (0x5dec981c, no code) entered 1 ETH, pool counter 1.0597 ETH, balance 1.0597 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only take collectedFees and change the owner.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 4 accounts are owed or hold value; no refused account is established at 26,699,774.
