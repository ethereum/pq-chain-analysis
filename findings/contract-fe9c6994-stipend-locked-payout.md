---
id: contract-fe9c6994-stipend-locked-payout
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
  address: "0xfe9c69945687539fabbf531133838d9cce522a76"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfe9c69945687539fabbf531133838d9cce522a76#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x97d7cc33229cb82c0974e5c43c81bc4348ab1d96"
value:
  usd: 3792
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
  selector: '0xfe9c69945687539fabbf531133838d9cce522a76'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0xfe9c69945687539fabbf531133838d9cce522a76'
  fn: payoutIdx()(uint256)
  is: 61
  says: 'participant 61 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0xfe9c69945687539fabbf531133838d9cce522a76'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000066'
  says: '102 participants have entered'
  for: [evidence-2, notes]
- id: pool
  call: '0xfe9c69945687539fabbf531133838d9cce522a76'
  fn: balance()(uint256)
  is: 2794103300370744512
  says: 'the pool counter is 2.7941 ETH'
  for: [notes, whose]
- id: head
  call: '0xfe9c69945687539fabbf531133838d9cce522a76'
  fn: participants(uint256)(address,uint256)
  args: [61]
  is: ['0xdd098bb908985d9f9ef7029da4b1c9b7953334b6', 1910000000000000000]
  says: 'participant 61 is 0xdd098bb9 with a 1.91 ETH entry'
  for: [evidence-2, notes]
- id: head-code
  code: '0xdd098bb908985d9f9ef7029da4b1c9b7953334b6'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xfe9c69945687539fabbf531133838d9cce522a76']
  is: 2528962574847344512
  says: 'the contract holds 2.529 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: enter() queues and pays the head by unchecked send in a later entrant's transaction; no withdraw, collectedFees 0; head 0xdd098bb9 no code; 2.529 ETH held."
  claims: "6ee7e0527ff440fac650d63b7a993a28d425c0fb435d69b06b927994f95513c6"
related: []
---

## What happens

Doubler is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xfe9c69945687539fabbf531133838d9cce522a76#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xfe9c69945687539fabbf531133838d9cce522a76#code) holds 2.529 ETH; participant 61 of 102 is next and entered 1.91 ETH.

## Reviewer notes

### Mechanism

Etherscan's verified source: read from the bytecode (no verified source anywhere): enter(), also the fallback, stores the caller as the next participant and, while the pool counter covers the head's payout, pays it by a CALL with gas 0 and value, which forwards only the 2,300-gas stipend, discarding the result, then advances payoutIdx. A send to an account whose code needs more than the stipend fails, the entrant's transaction succeeds, and the head is passed over for good. At the block: 102 participants, payoutIdx 61, participant 61 0xdd098bb9 (no code) entered 1.91 ETH, pool counter 2.7941 ETH, balance 2.529 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the only owner functions take collectedFees or change the owner.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 32 accounts are owed or hold value; no refused account is established at 26,699,774.
