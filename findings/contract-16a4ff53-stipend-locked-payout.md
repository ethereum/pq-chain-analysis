---
id: contract-16a4ff53-stipend-locked-payout
format: 2
title: 'plusOnePonzi pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x16a4ff536001405f2b0d7ddafc79f6a10d024640"
  name: plusOnePonzi
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x16a4ff536001405f2b0d7ddafc79f6a10d024640#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 3269
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves the ETH.'
evidence_level: bytecode
checks:
- id: deployed
  code: '0x16a4ff536001405f2b0d7ddafc79f6a10d024640'
  is: contract
  says: 'the contract''s code is deployed at the block'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0x16a4ff536001405f2b0d7ddafc79f6a10d024640'
  fn: payoutIndex()(uint256)
  is: 16
  says: 'entry 16 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0x16a4ff536001405f2b0d7ddafc79f6a10d024640'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000012'
  says: '18 entries have been made'
  for: [evidence-2, notes]
- id: head
  call: '0x16a4ff536001405f2b0d7ddafc79f6a10d024640'
  fn: payouts(uint256)(address,uint256)
  args: [16]
  is: ['0x06046ea78a22369223573f2ddbd692351d062b91', 10000000000000000000]
  says: 'entry 16 is 0x06046ea7''s, owed 10 ETH'
  for: [evidence-2, notes]
- id: head-code
  code: '0x06046ea78a22369223573f2ddbd692351d062b91'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x16a4ff536001405f2b0d7ddafc79f6a10d024640']
  is: 2180000000000000000
  says: 'the contract holds 2.18 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: enter() queues the sender and pays the queue head by unchecked send in a later entrant's transaction; no owner or withdraw; head 0x06046ea7 no code; 2.18 ETH held."
  claims: "67a149c9a1a0b291ba026d989b606dec3093f73dfe2e7862e9273c1f9d23099d"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "2d9a269a85fde06393f6db6e2e1a23b277f63c96fc3a8b844273454cc5352c38"
related: []
---

## What happens

plusOnePonzi is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0x16a4ff536001405f2b0d7ddafc79f6a10d024640#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x16a4ff536001405f2b0d7ddafc79f6a10d024640#code) holds 2.18 ETH; entry 16 of 18 is next and owed 10 ETH, more than the balance.

## Reviewer notes

### Mechanism

Etherscan's verified source: The fallback stores msg.sender as the next payee (line 25) and, while the balance covers the head's yield, sends it (line 30) without checking the result and advances payoutIndex. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. At the block: 18 entries, payoutIndex 16, entry 16 by 0x06046ea7 (no code) owed 10 ETH, balance 2.18 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the contract has no owner and no other function that sends ETH.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
