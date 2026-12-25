---
id: fastrealisticpyramid-fe3672ef-stipend-locked-payout
format: 2
title: 'FastRealisticPyramid pays queued participants only by later entrants'' sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xfe3672eff595cfd36ed05aaf4622d1aec3b5e852"
  name: "FastRealisticPyramid"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfe3672eff595cfd36ed05aaf4622d1aec3b5e852#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xab092d201ccdbd22a08c13e717841d09bf61fb84"
value:
  usd: 6750
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; the owner can only take fees.'
evidence_level: source
checks:
- id: record
  source: '0xfe3672eff595cfd36ed05aaf4622d1aec3b5e852'
  file: FastRealisticPyramid.sol
  line: 34
  has: 'person[idx].etherAddress = msg.sender;'
  says: 'each entrant is stored as msg.sender'
  for: [what, evidence-1, whose]
- id: push
  source: '0xfe3672eff595cfd36ed05aaf4622d1aec3b5e852'
  file: FastRealisticPyramid.sol
  line: 51
  has: 'person[payoutIdx].etherAddress.send(transactionAmount);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0xfe3672eff595cfd36ed05aaf4622d1aec3b5e852'
  fn: payoutIdx()(uint256)
  is: 4
  says: 'entrant 4 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0xfe3672eff595cfd36ed05aaf4622d1aec3b5e852'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000000d'
  says: '13 entrants have joined'
  for: [evidence-2, notes]
- id: pool
  call: '0xfe3672eff595cfd36ed05aaf4622d1aec3b5e852'
  fn: balance()(uint256)
  is: 1462000000000000036
  says: 'the pool counter is 1.462 ETH'
  for: [notes, whose]
- id: head
  call: '0xfe3672eff595cfd36ed05aaf4622d1aec3b5e852'
  fn: person(uint256)(address,uint256)
  args: [4]
  is: ['0xebb8cd1cee016ad4b5b54d9f686523223e4ed273', 2500000000000000000]
  says: 'entrant 4 is 0xebb8cd1c with a 2.5 ETH entry'
  for: [evidence-2, notes]
- id: head-code
  code: '0xebb8cd1cee016ad4b5b54d9f686523223e4ed273'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xfe3672eff595cfd36ed05aaf4622d1aec3b5e852']
  is: 4502000000000000037
  says: 'the contract holds 4.502 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: enter() queues the sender and pays the head by unchecked send in a later entrant's transaction; no withdraw; head 0xebb8cd1c no code; 4.502 ETH held."
  claims: "8541c27acc8397bb5689c200792a95828d9a9f6567861a7e90ee50f9eed86278"
related: []
---

## What happens

FastRealisticPyramid is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xfe3672eff595cfd36ed05aaf4622d1aec3b5e852#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xfe3672eff595cfd36ed05aaf4622d1aec3b5e852#code) holds 4.502 ETH; entrant 4 of 13 is next and entered 2.5 ETH, so its payout waits for new entries.

## Reviewer notes

### Mechanism

enter() (also the fallback) stores msg.sender as the next entrant (line 34), adds the entry to the pool counter less a fee, and while the counter covers the head's payout sends it (line 51) without checking the result, then reduces the counter and advances payoutIdx. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. At the block: 13 entrants, payoutIdx 4, entrant 4 (0xebb8cd1c, no code) entered 2.5 ETH, pool counter 1.462 ETH, balance 4.502 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only take collectedFees and change the owner.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 4 accounts are owed or hold value; no refused account is established at 26,699,774.
