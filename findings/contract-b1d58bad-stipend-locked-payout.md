---
id: contract-b1d58bad-stipend-locked-payout
format: 2
title: 'ResetPonzi pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded entrant is passed over and loses its payout.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb1d58bad78f33892719cdeba218f8641a71a3f05"
  name: ResetPonzi
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb1d58bad78f33892719cdeba218f8641a71a3f05#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1499
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves the ETH.'
evidence_level: bytecode
checks:
- id: entry
  selector: '0xb1d58bad78f33892719cdeba218f8641a71a3f05'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0xb1d58bad78f33892719cdeba218f8641a71a3f05'
  fn: payoutIdx()(uint256)
  is: 4
  says: 'entrant 4 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0xb1d58bad78f33892719cdeba218f8641a71a3f05'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000005'
  says: '5 entrants are queued'
  for: [evidence-2, notes]
- id: head
  call: '0xb1d58bad78f33892719cdeba218f8641a71a3f05'
  fn: persons(uint256)(address)
  args: [4]
  is: '0x2e10093233c94d02552b927cc78e5a31a9a40789'
  says: 'entrant 4 is 0x2e100932'
  for: [evidence-2, notes]
- id: head-code
  code: '0x2e10093233c94d02552b927cc78e5a31a9a40789'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb1d58bad78f33892719cdeba218f8641a71a3f05']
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
  note: "tools/verify_card.py, another model, from --prepare: enter() queues the sender and pays the queue head by unchecked send; no owner or withdraw; head 0x2e100932 no code; 1 ETH held."
  claims: "e7283bc2cb8fc9922820efe8e2e3dd0bdf1b7e12008597b38b6c587a13d329f7"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "e969ff3bbd3e639751ded3c915290032cceec93ca6163b7b4e1a27150b37b4c2"
related: []
---

## What happens

ResetPonzi is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xb1d58bad78f33892719cdeba218f8641a71a3f05#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xb1d58bad78f33892719cdeba218f8641a71a3f05#code) holds 1 ETH toward entrant 4's 10 ETH; new 9 ETH entries are needed first.

## Reviewer notes

### Mechanism

Etherscan's verified source: enter() (lines 31-67), also the fallback, takes exactly 9 ETH, queues msg.sender (line 49) and, while the balance exceeds 10 ETH, sends 10 ETH to the queue head (line 64) without checking the result and advances payoutIdx. A send to an account whose code needs more than 2,300 gas fails and that entrant is passed over for good; its 10 ETH stays and goes to the next entrant in line. At the block: 5 entrants, payoutIdx 4, entrant 4 0x2e100932 (no code), balance 1 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the contract has no owner and no other function that sends ETH.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
