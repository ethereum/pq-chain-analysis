---
id: contract-ca7c390f-stipend-locked-payout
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
  address: "0xca7c390f8f843a8c3036841fde755e5d0acb97da"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xca7c390f8f843a8c3036841fde755e5d0acb97da#code
  proxy_of:
  copies: 5
  family: "0x5800ad62daeec286ed87fdc90a35b07a45858efacac29ecff30968b27e5d77d1"
  upgradeable: "no"
  admin: "0xeeb10e6aea0853efcf2278d73c1ad2a586197649"
value:
  usd: 5779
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
  selector: '0xca7c390f8f843a8c3036841fde755e5d0acb97da'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0xca7c390f8f843a8c3036841fde755e5d0acb97da'
  fn: payoutIdx()(uint256)
  is: 152
  says: 'participant 152 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0xca7c390f8f843a8c3036841fde755e5d0acb97da'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000107'
  says: '263 participants have entered'
  for: [evidence-2, notes]
- id: pool
  call: '0xca7c390f8f843a8c3036841fde755e5d0acb97da'
  fn: balance()(uint256)
  is: 3852927710881542327
  says: 'the pool counter is 3.8529 ETH'
  for: [notes, whose]
- id: head
  call: '0xca7c390f8f843a8c3036841fde755e5d0acb97da'
  fn: participants(uint256)(address,uint256)
  args: [152]
  is: ['0x0dc4e7de70497377cdd2039e513ac00608ae5a9f', 80000000000000000000]
  says: 'participant 152 is 0x0dc4e7de with a 80 ETH entry'
  for: [evidence-2, notes]
- id: head-code
  code: '0x0dc4e7de70497377cdd2039e513ac00608ae5a9f'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xca7c390f8f843a8c3036841fde755e5d0acb97da']
  is: 3853927710881542327
  says: 'the contract holds 3.8539 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: enter() queues and pays the head by unchecked send in a later entrant's transaction; no withdraw, collectedFees 0; head 0x0dc4e7de no code; 3.8539 ETH held."
  claims: "65670f33bbb935d35468af53e37f769ef5faa14d09b11796eccd69a72f1032ae"
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies set to the in-use list (accounts on this code holding ETH or called in the 90 days to block 26,660,000); the other claims are unchanged and all checks pass."
  claims: "dcfe420f3e29e39abe4d64748e1acdfabdabb04312a654b5ae9b93ca95b7ce31"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "3f8c22d8582bfaaaf993ce2a34f94bc5aaab36e1f7ded5fb1c131a2ee88a7b14"
related: []
---

## What happens

Doubler is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xca7c390f8f843a8c3036841fde755e5d0acb97da#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xca7c390f8f843a8c3036841fde755e5d0acb97da#code) holds 3.8539 ETH; participant 152 of 263 is next and entered 80 ETH.

## Reviewer notes

### Mechanism

Etherscan's verified source: read from the bytecode (no verified source anywhere): enter(), also the fallback, stores the caller as the next participant and, while the pool counter covers the head's payout, pays it by a CALL with gas 0 and value, which forwards only the 2,300-gas stipend, discarding the result, then advances payoutIdx. A send to an account whose code needs more than the stipend fails, the entrant's transaction succeeds, and the head is passed over for good. At the block: 263 participants, payoutIdx 152, participant 152 0x0dc4e7de (no code) entered 80 ETH, pool counter 3.8529 ETH, balance 3.8539 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000; 3 addresses run this code.
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the only owner functions take collectedFees or change the owner.
- Copies (#4356): 3 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 1, was the card's own address.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-22: copies 1 -> 3, the in-use accounts, with their list (#4356, skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43).
- 2026-12-24: #5097: at 26,690,000, 65 accounts are owed or hold value; at 26,699,774, 4 have code or an EIP-7702 delegation: 0x473e90ca71e8459e37ed45331130f5851115fb64 (contract), 0x99befee3dd40bbb49a1d5c917bcb0ec9c1cb8d00 (contract), 0x97b91efe7350c2d57e7e406bab18f3617bcde14a, 0xff7ba7db581e9e51c0ad231d89f5a87b89d716d2 (contract).
