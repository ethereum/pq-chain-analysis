---
id: contract-7894ccf2-stipend-locked-payout
format: 2
title: 'thesimplegame pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7894ccf2997c8c89a80b86faa012d09d53ed48b9"
  name: thesimplegame
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7894ccf2997c8c89a80b86faa012d09d53ed48b9#code
  proxy_of:
  copies: 4
  family: "0x3ebf95461454a9a03cd1be9ab6eb4c9a7cfe8bb94d80fd6f467116554f520bf2"
  upgradeable: "no"
  admin: "0x97eedb324b5ab7ddd100d027e990a05037e61b37"
value:
  usd: 5882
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
  selector: '0x7894ccf2997c8c89a80b86faa012d09d53ed48b9'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0x7894ccf2997c8c89a80b86faa012d09d53ed48b9'
  fn: payoutIdx()(uint256)
  is: 17
  says: 'entrant 17 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0x7894ccf2997c8c89a80b86faa012d09d53ed48b9'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020'
  says: '32 entrants have joined'
  for: [evidence-2, notes]
- id: pool
  call: '0x7894ccf2997c8c89a80b86faa012d09d53ed48b9'
  fn: balance()(uint256)
  is: 3922935100000000000
  says: 'the pool counter is 3.9229 ETH'
  for: [notes, whose]
- id: head
  call: '0x7894ccf2997c8c89a80b86faa012d09d53ed48b9'
  fn: persons(uint256)(address,uint256)
  args: [17]
  is: ['0x61964af73638eb7a8b7d1c6fb2e2a067b7de63e7', 10000000000000000000]
  says: 'entrant 17 is 0x61964af7 with a 10 ETH entry'
  for: [evidence-2, notes]
- id: head-code
  code: '0x61964af73638eb7a8b7d1c6fb2e2a067b7de63e7'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x7894ccf2997c8c89a80b86faa012d09d53ed48b9']
  is: 3922935100000000000
  says: 'the contract holds 3.9229 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: enter() queues and pays the head by unchecked send in a later entrant's transaction; no withdraw, collectedFees 0; head 0x61964af7 no code; 3.9229 ETH held."
  claims: "96613e6f0aba2d5eadc4a30585079731b80c7ba0045bd2ae6c7a991beab8fc8c"
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies set to the in-use list (accounts on this code holding ETH or called in the 90 days to block 26,660,000); the other claims are unchanged and all checks pass."
  claims: "5a6e207167a5f132267d377508b78eb8d4c7c3466525b49db4a9233664bd2539"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "459edd3574fc9ddf1882b085379a1c540b9ad7b12170dd7e86efd9fe14bee174"
related: []
---

## What happens

thesimplegame is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x7894ccf2997c8c89a80b86faa012d09d53ed48b9#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x7894ccf2997c8c89a80b86faa012d09d53ed48b9#code) holds 3.9229 ETH; entrant 17 of 32 is next and entered 10 ETH, so its payout waits for new entries.

## Reviewer notes

### Mechanism

Etherscan's verified source: enter() (also the fallback) stores msg.sender as the next entrant (line 46), adds the entry to the pool counter less a fee, and while the counter covers the head's payout sends it (line 63) without checking the result, then reduces the counter and advances payoutIdx. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. At the block: 32 entrants, payoutIdx 17, entrant 17 (0x61964af7, no code) entered 10 ETH, pool counter 3.9229 ETH, balance 3.9229 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000; 3 addresses run this code.
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only take collectedFees and change the owner.
- Copies (#4356): 3 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 1, was the card's own address.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-22: copies 1 -> 3, the in-use accounts, with their list (#4356, skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43).
- 2026-12-24: #5097: at 26,690,000, 12 accounts are owed or hold value; at 26,699,774, 1 has an EIP-7702 delegation: 0xa6e2e910515e6cf485462eeb6e454df33c60cb0e.
