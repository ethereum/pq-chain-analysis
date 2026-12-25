---
id: contract-85c84c94-stipend-locked-payout
format: 2
title: 'Doubler pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x85c84c949b1c29c85b777f2873a19450dbb1a057"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x85c84c949b1c29c85b777f2873a19450dbb1a057#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa5561b7cab0a24b7085b8b3e5ad5b58048065023"
value:
  usd: 1829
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
  selector: '0x85c84c949b1c29c85b777f2873a19450dbb1a057'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: count
  storage: '0x85c84c949b1c29c85b777f2873a19450dbb1a057'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000003c'
  says: '60 participants have entered'
  for: [evidence-2, notes]
- id: idx
  storage: '0x85c84c949b1c29c85b777f2873a19450dbb1a057'
  slot: '0x1'
  is: '0x000000000000000000000000000000000000000000000000000000000000002b'
  says: 'participant 43 is next in line'
  for: [evidence-2, notes]
- id: pool
  storage: '0x85c84c949b1c29c85b777f2873a19450dbb1a057'
  slot: '0x3'
  is: '0x00000000000000000000000000000000000000000000000010ee4f8941fa0000'
  says: 'the pool counter is 1.22 ETH'
  for: [whose, notes]
- id: fees
  storage: '0x85c84c949b1c29c85b777f2873a19450dbb1a057'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the fee counter is 0'
  for: [notes]
- id: head
  storage: '0x85c84c949b1c29c85b777f2873a19450dbb1a057'
  slot: '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e58e'
  is: '0x0000000000000000000000000066e15f1c3357b2be316084e7a785e1c0417446'
  says: 'participant 43 is 0x0066e15f'
  for: [evidence-2, notes]
- id: head-code
  code: '0x0066e15f1c3357b2be316084e7a785e1c0417446'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x85c84c949b1c29c85b777f2873a19450dbb1a057']
  is: 1220000000000000000
  says: 'the contract holds 1.22 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: enter() queues and pays the head by unchecked send in a later entrant's transaction; no withdraw, fee counter 0; head 0x0066e15f no code; 1.22 ETH held."
  claims: "cee3d556a7df3900d0d89c7d62bba2a94c4a7131907d6a596b11503d20923289"
related: []
---

## What happens

Doubler is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x85c84c949b1c29c85b777f2873a19450dbb1a057#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x85c84c949b1c29c85b777f2873a19450dbb1a057#code) holds 1.22 ETH; participant 43 of 60 is next and is owed 1.33 ETH on the next 1 ETH entry.

## Reviewer notes

### Mechanism

Etherscan's verified source: read from the bytecode (no verified source anywhere): each entry of exactly 1 ETH stores the caller as the next participant and, while the pool counter covers 1.33 ETH, pays the head by a CALL with gas 0 and value, which forwards only the 2,300-gas stipend, discarding the result, then advances the index. A send to an account whose code needs more than the stipend fails, the entrant's transaction succeeds, and the head is passed over for good. At the block: 60 participants, index 43, participant 43 0x0066e15f (no code), pool counter 1.22 ETH, balance 1.22 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner's collectFees takes only the fee counter, which is 0.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 8 accounts are owed or hold value; no refused account is established at 26,699,774.
