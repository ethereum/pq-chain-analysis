---
id: contract-f835b307-stipend-locked-payout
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
  address: "0xf835b307bc5348194ae01ed729170c84217ba688"
  name: newponzi
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf835b307bc5348194ae01ed729170c84217ba688#code
  proxy_of:
  copies: 4
  family: '0x3ebf95461454a9a03cd1be9ab6eb4c9a7cfe8bb94d80fd6f467116554f520bf2'
  upgradeable: "no"
  admin: "0x2c9608d5cf3e0f42d025c00ed0aca13096e56bec"
value:
  usd: 870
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
  selector: '0xf835b307bc5348194ae01ed729170c84217ba688'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0xf835b307bc5348194ae01ed729170c84217ba688'
  fn: payoutIdx()(uint256)
  is: 12
  says: 'entrant 12 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0xf835b307bc5348194ae01ed729170c84217ba688'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000001e'
  says: '30 entrants have joined'
  for: [evidence-2, notes]
- id: pool
  call: '0xf835b307bc5348194ae01ed729170c84217ba688'
  fn: balance()(uint256)
  is: 580000000000000000
  says: 'the pool counter is 0.58 ETH'
  for: [notes, whose]
- id: head
  call: '0xf835b307bc5348194ae01ed729170c84217ba688'
  fn: persons(uint256)(address,uint256)
  args: [12]
  is: ['0x36a80f9f6015e36102449b933944c278191acd73', 1000000000000000000]
  says: 'entrant 12 is 0x36a80f9f with a 1 ETH entry'
  for: [evidence-2, notes]
- id: head-code
  code: '0x36a80f9f6015e36102449b933944c278191acd73'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf835b307bc5348194ae01ed729170c84217ba688']
  is: 580000000000000000
  says: 'the contract holds 0.58 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enter() pays the queue head by unchecked send and advances either way; checks pass at block 26,660,000."
  claims: "19f46e3fa083673a1e97031cfd2abc3c567ee3599f28e58bca853323fda5133b"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "e85b9020686d54392f076ef746610d428fd23355a99445b2d623bd8788b61d76"
related: []
---

## What happens

thesimplegame is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xf835b307bc5348194ae01ed729170c84217ba688#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xf835b307bc5348194ae01ed729170c84217ba688#code) holds 0.58 ETH; entrant 12 of 30 is next and entered 1 ETH, so its payout waits for new entries.

## Reviewer notes

### Mechanism

Etherscan's verified source: enter() (also the fallback) stores msg.sender as the next entrant (line 46), adds the entry to the pool counter less a fee, and while the counter covers the head's payout sends it (line 63) without checking the result, then reduces the counter and advances payoutIdx. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. At the block: 30 entrants, payoutIdx 12, entrant 12 (0x36a80f9f, no code) entered 1 ETH, pool counter 0.58 ETH, balance 0.58 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only take collectedFees and change the owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 16 accounts are owed or hold value; at 26,699,774, 1 has an EIP-7702 delegation: 0xa6e2e910515e6cf485462eeb6e454df33c60cb0e.
