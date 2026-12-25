---
id: littlecactus-1213c29b-stipend-locked-payout
format: 2
title: 'LittleCactus pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1213c29b5e1a6f33e0d044f850a57b665e3cde21"
  name: "LittleCactus"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1213c29b5e1a6f33e0d044f850a57b665e3cde21#code
  proxy_of:
  copies: 2
  family: '0x51d997789936d7db076b99e029a67910f48ad8e2f4a6ac7a184270196628dec0'
  upgradeable: "no"
  admin: "0xebb8cd1cee016ad4b5b54d9f686523223e4ed273"
value:
  usd: 5156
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
  source: '0x1213c29b5e1a6f33e0d044f850a57b665e3cde21'
  file: LittleCactus.sol
  line: 46
  has: 'persons[idx].etherAddress = msg.sender;'
  says: 'each entrant is stored as msg.sender'
  for: [what, evidence-1, whose]
- id: push
  source: '0x1213c29b5e1a6f33e0d044f850a57b665e3cde21'
  file: LittleCactus.sol
  line: 63
  has: 'persons[payoutIdx].etherAddress.send(transactionAmount);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0x1213c29b5e1a6f33e0d044f850a57b665e3cde21'
  fn: payoutIdx()(uint256)
  is: 80
  says: 'entrant 80 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0x1213c29b5e1a6f33e0d044f850a57b665e3cde21'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000007a'
  says: '122 entrants have joined'
  for: [evidence-2, notes]
- id: pool
  call: '0x1213c29b5e1a6f33e0d044f850a57b665e3cde21'
  fn: balance()(uint256)
  is: 3438404698788456907
  says: 'the pool counter is 3.4384 ETH'
  for: [notes, whose]
- id: head
  call: '0x1213c29b5e1a6f33e0d044f850a57b665e3cde21'
  fn: persons(uint256)(address,uint256)
  args: [80]
  is: ['0x5c3f567faff7bad1b5120022e8cbcaa82b4917b3', 6000000000000000000]
  says: 'entrant 80 is 0x5c3f567f with a 6 ETH entry'
  for: [evidence-2, notes]
- id: head-code
  code: '0x5c3f567faff7bad1b5120022e8cbcaa82b4917b3'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x1213c29b5e1a6f33e0d044f850a57b665e3cde21']
  is: 3438404698788456908
  says: 'the contract holds 3.4384 ETH'
  for: [evidence-2, whose, notes]
- id: other-copy
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x731213c29b5e1a6f33e0d044f850a57b665e3cde213f73c8c7b130cafbee09f117a2a24da55ce94b6eb0be3f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the code hash of 0xc8c7b130 equals this contract''s'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: enter() queues the sender and pays the head by unchecked send in a later entrant's transaction; no withdraw, collectedFees 0; head 0x5c3f567f no code; 3.4384 ETH held."
  claims: "0341ca620b579f6fb6546c141ca40d1729378091e537c21b049b692d15e32ded"
- who: "skylenet:T-01a2a427-2964-70a4-8519-9cecd82057bf, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies 2 and 0xc8c7b130 have the parent's code hash at block 26,660,000 (other-copy); enter's record and send still pass."
  claims: "16b3c9eac5b269fa3c947fb9cd889f2e04b5e22f90c136c212ae7eeb61585f09"
related: []
---

## What happens

LittleCactus is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x1213c29b5e1a6f33e0d044f850a57b665e3cde21#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x1213c29b5e1a6f33e0d044f850a57b665e3cde21#code) holds 3.4384 ETH; entrant 80 of 122 is next and entered 6 ETH, so its payout waits for new entries.

## Reviewer notes

### Mechanism

enter() (also the fallback) stores msg.sender as the next entrant (line 46), adds the entry to the pool counter less a fee, and while the counter covers the head's payout sends it (line 63) without checking the result, then reduces the counter and advances payoutIdx. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. At the block: 122 entrants, payoutIdx 80, entrant 80 (0x5c3f567f, no code) entered 6 ETH, pool counter 3.4384 ETH, balance 3.4384 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000. One other address runs this code: 0xc8c7b130 (`other-copy`).
- Source: Sourcify's copy of the verified source.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only take collectedFees and change the owner.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-23: #4338: `copies` is 2: 0xc8c7b130 runs the same code, and the family has a list.
- 2026-12-24: #5097: at 26,690,000, 29 accounts are owed or hold value; at 26,699,774, 1 has code or an EIP-7702 delegation: 0x88169e3fe20a018286257143a67790304bd333b9 (contract).
