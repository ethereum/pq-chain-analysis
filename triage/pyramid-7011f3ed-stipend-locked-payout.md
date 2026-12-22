---
id: pyramid-7011f3ed-stipend-locked-payout
format: 2
title: 'Pyramid pays queued participants only by sends a later entrant triggers'
status: candidate
severity: INFORMATIONAL
justification: 'Every third entry pays the queue head by unchecked send; a coded participant is passed over for good, with no exit.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7011f3edc7fa43c81440f9f43a6458174113b162"
  name: "Pyramid"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7011f3edc7fa43c81440f9f43a6458174113b162#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8fcb39dc03803d0e2b439f36bf51bed10c0a0251"
value:
  usd: 103908
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; the owner can only take fees.'
evidence_level: source
checks:
- id: queue
  source: '0x7011f3edc7fa43c81440f9f43a6458174113b162'
  file: Pyramid.sol
  line: 59
  has: 'participants[idx].etherAddress = msg.sender;'
  says: 'each 1 ETH entry queues its sender for an Ether payout'
  for: [what, evidence-1]
- id: every-third
  source: '0x7011f3edc7fa43c81440f9f43a6458174113b162'
  file: Pyramid.sol
  line: 74
  has: 'if (idx != 0 && idx % 3 == 0) {'
  says: 'every third entry pays the queue head'
  for: [what, evidence-1, evidence-2]
- id: push
  source: '0x7011f3edc7fa43c81440f9f43a6458174113b162'
  file: Pyramid.sol
  line: 79
  has: 'participants[payoutIdx].etherAddress.send(amount);'
  says: 'the 2.7 ETH payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: advance
  source: '0x7011f3edc7fa43c81440f9f43a6458174113b162'
  file: Pyramid.sol
  line: 84
  has: 'payoutIdx += 1;'
  says: 'the queue moves on either way'
  for: [what, justification]
- id: fees
  source: '0x7011f3edc7fa43c81440f9f43a6458174113b162'
  file: Pyramid.sol
  lines: [92, 97]
  has: 'function collectFees(address recipient) onlyowner {'
  says: 'the owner can take only collectedFees'
  for: [action, notes]
- id: idx
  call: '0x7011f3edc7fa43c81440f9f43a6458174113b162'
  fn: payoutIdx()(uint256)
  is: 302
  says: 'participant 302 is next in line'
  for: [evidence-2, notes]
- id: count
  call: '0x7011f3edc7fa43c81440f9f43a6458174113b162'
  fn: getNumberOfParticipants()(uint256)
  is: 908
  says: '908 participants have entered, so entry 909 pays next'
  for: [evidence-2, notes]
- id: head
  call: '0x7011f3edc7fa43c81440f9f43a6458174113b162'
  fn: participants(uint256)(uint8,bytes,address,bytes)
  args: [302]
  is: [0, '0x', '0x076fa665af79b9f656f0ac37e153601f294f8a8c', '0x']
  says: 'participant 302 takes Ether at 0x076fa665'
  for: [evidence-2, notes]
- id: head-code
  code: '0x076fa665af79b9f656f0ac37e153601f294f8a8c'
  is: contract
  says: 'that participant''s account has code: 49 bytes that forward each call by CALLCODE'
  for: [notes]
- id: fees-now
  call: '0x7011f3edc7fa43c81440f9f43a6458174113b162'
  fn: collectedFees()(uint256)
  is: 900000000000000000
  says: '0.9 ETH of fees is the owner''s'
  for: [whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x7011f3edc7fa43c81440f9f43a6458174113b162']
  is: 69300000000000000000
  says: 'the contract holds 69.3 ETH'
  for: [evidence-2, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Pyramid is a 2016 queue: each 1 ETH entry lines its sender up, and every third entry pays the head of the queue 2.7 ETH with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x7011f3edc7fa43c81440f9f43a6458174113b162#code) queues each entrant and, on every third entry, pays the queue head with an unchecked send in that entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x7011f3edc7fa43c81440f9f43a6458174113b162#code) holds 69.3 ETH; 908 participants have entered and participant 302 is next, paid at entry 909.

## Reviewer notes

### Mechanism

enter (lines 36-86), also reached by the fallback, keeps 1 ETH of each entry, queues msg.sender for an Ether payout (line 59), and on every third entry (line 74) sends the queue head 2.7 ETH (line 79) without checking the result, then advances payoutIdx (line 84). A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. The owner's collectFees (lines 92-97) pays only collectedFees (0.9 ETH). At the block: 908 participants, payoutIdx 302, participant 302 (0x076fa665) paid at entry 909; its account holds a 49-byte forwarder that passes each call to a library by CALLCODE with all gas but 9,050. Each three entries bring 3 ETH and pay out 2.7 ETH plus 0.3 ETH of fees. The contract holds 69.3 ETH: 0.9 ETH is collectedFees, the owner's (collectFees, lines 92-97), and 68.4 ETH is users' money, mostly earlier failed sends by the accounting (about 25 payouts of 2.7 ETH, not read from transactions), so whose is mixed.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: collectFees, setBitcoinBridge and setOwner are the only owner functions.

### Questions

- A 2,300-gas send to participant 302 (0x076fa665) fails at the block (executed with eth_call): its 49-byte forwarder CALLCODEs its library with value, which costs more than the stipend. Its payout already fails today with nobody migrating; participants 303 to 907 wait behind it and are paid the same way. Does the card stand for them, or is it not affected because the next recipient's code already refuses the stipend?

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
