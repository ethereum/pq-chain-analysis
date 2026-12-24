---
id: zeroponzi-f7070fc7-stipend-locked-payout
format: 2
title: 'ZeroPonzi pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf7070fc72e2b92c6309785a39338d7c919a3cf4a"
  name: "ZeroPonzi"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf7070fc72e2b92c6309785a39338d7c919a3cf4a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 7480
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves the ETH.'
evidence_level: source
checks:
- id: record
  source: '0xf7070fc72e2b92c6309785a39338d7c919a3cf4a'
  file: ZeroPonzi.sol
  line: 41
  has: 'payouts[entryIndex].addr = msg.sender;'
  says: 'each entrant is stored as msg.sender'
  for: [what, evidence-1, whose]
- id: push
  source: '0xf7070fc72e2b92c6309785a39338d7c919a3cf4a'
  file: ZeroPonzi.sol
  line: 47
  has: 'payouts[payoutIndex].addr.send(payouts[payoutIndex].yield);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0xf7070fc72e2b92c6309785a39338d7c919a3cf4a'
  fn: payoutIndex()(uint256)
  is: 23
  says: 'entry 23 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0xf7070fc72e2b92c6309785a39338d7c919a3cf4a'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000001c'
  says: '28 entries have been made'
  for: [evidence-2, notes]
- id: head
  call: '0xf7070fc72e2b92c6309785a39338d7c919a3cf4a'
  fn: payouts(uint256)(address,uint256)
  args: [23]
  is: ['0x36a80f9f6015e36102449b933944c278191acd73', 11000000000000000000]
  says: 'entry 23 is 0x36a80f9f''s, owed 11 ETH'
  for: [evidence-2, notes]
- id: head-code
  code: '0x36a80f9f6015e36102449b933944c278191acd73'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf7070fc72e2b92c6309785a39338d7c919a3cf4a']
  is: 4988600000000000000
  says: 'the contract holds 4.9886 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: the fallback queues the sender and pays the head by unchecked send in a later entrant's transaction; no owner or withdraw; head 0x36a80f9f no code; 4.9886 ETH held."
  claims: "ab4f253876850478adbbbb4b6f366c21995c72c88250b8be400f28e118a0e34a"
related: []
---

## What happens

ZeroPonzi is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0xf7070fc72e2b92c6309785a39338d7c919a3cf4a#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xf7070fc72e2b92c6309785a39338d7c919a3cf4a#code) holds 4.9886 ETH; entry 23 of 28 is next and owed 11 ETH, more than the balance.

## Reviewer notes

### Mechanism

The fallback stores msg.sender as the next payee (line 41) and, while the balance covers the head's yield, sends it (line 47) without checking the result and advances payoutIndex. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. At the block: 28 entries, payoutIndex 23, entry 23 by 0x36a80f9f (no code) owed 11 ETH, balance 4.9886 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the contract has no owner and no other function that sends ETH.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 4 accounts are owed or hold value; no refused account is established at 26,699,774.
