---
id: pyramid-7011f3ed-stipend-locked-payout
format: 2
title: 'Pyramid pays queued participants only by sends a later entrant triggers'
status: confirmed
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
  copies: 2
  family: '0x9430536e6a0193924a02f834e56205e0f8abb4b3bd9b1ac4e001e1c2d265a0cf'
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
  says: '908 participants have entered, so entry 910 pays next'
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
- id: head-2300
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x60006000600060007f000000000000000000000000000000000000000000000000257853b1dd8e000073076fa665af79b9f656f0ac37e153601f294f8a8c6108fcf160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'a 2,300-gas transfer of 2.7 ETH to the head fails with its code as it is'
  for: [what, evidence-2, notes]
- id: head-30k
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x60006000600060007f000000000000000000000000000000000000000000000000257853b1dd8e000073076fa665af79b9f656f0ac37e153601f294f8a8c617530f160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the same transfer succeeds with 30,000 gas'
  for: [notes]
- id: head-2300-empty
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x60006000600060007f000000000000000000000000000000000000000000000000257853b1dd8e000073076fa665af79b9f656f0ac37e153601f294f8a8c6108fcf160005260206000f3'
    '0x076fa665af79b9f656f0ac37e153601f294f8a8c':
      code: '0x'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the same 2,300-gas transfer succeeds with the head''s code removed'
  for: [what, evidence-2, notes]
- id: next-pay
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73076fa665af79b9f656f0ac37e153601f294f8a8c316120005260006000600060007f0000000000000000000000000000000000000000000000000de0b6b3a7640000737011f3edc7fa43c81440f9f43a6458174113b1625af15060006000600060007f0000000000000000000000000000000000000000000000000de0b6b3a7640000737011f3edc7fa43c81440f9f43a6458174113b1625af1506120005173076fa665af79b9f656f0ac37e153601f294f8a8c310360005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'after two more entries the head has received nothing'
  for: [what, evidence-2, justification, notes]
- id: next-pay-empty
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73076fa665af79b9f656f0ac37e153601f294f8a8c316120005260006000600060007f0000000000000000000000000000000000000000000000000de0b6b3a7640000737011f3edc7fa43c81440f9f43a6458174113b1625af15060006000600060007f0000000000000000000000000000000000000000000000000de0b6b3a7640000737011f3edc7fa43c81440f9f43a6458174113b1625af1506120005173076fa665af79b9f656f0ac37e153601f294f8a8c310360005260206000f3'
    '0x076fa665af79b9f656f0ac37e153601f294f8a8c':
      code: '0x'
  is: '0x000000000000000000000000000000000000000000000000257853b1dd8e0000'
  says: 'the same two entries pay it 2.7 ETH with its code removed'
  for: [evidence-2, notes]
- id: one-entry
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73076fa665af79b9f656f0ac37e153601f294f8a8c316120005260006000600060007f0000000000000000000000000000000000000000000000000de0b6b3a7640000737011f3edc7fa43c81440f9f43a6458174113b1625af1506120005173076fa665af79b9f656f0ac37e153601f294f8a8c310360005260206000f3'
    '0x076fa665af79b9f656f0ac37e153601f294f8a8c':
      code: '0x'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'one more entry pays nobody: entry 910 pays, not 909'
  for: [notes]
- id: other-copy
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x737011f3edc7fa43c81440f9f43a6458174113b1623f73e0a7080052a3768a75454abe3a2d1ea1f62703303f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the code hash of 0xe0a70800 equals this contract''s'
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29ec9-607c-72a4-bc42-202fca503cc9, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enter pays the head with an unchecked 2,300-gas send and advances; the head's fixed 49-byte code refuses the stipend, and 521 entries behind it are paid to accounts without code."
  claims: "6e24a1680b3762cc620ddeb39c0d2acd6b64afb456d921a0d115f7aeba7a8749"
- who: "skylenet:T-01a2a427-2964-70a4-8519-9cecd82057bf, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies 2 and 0xe0a70800 have the parent's code hash at block 26,660,000 (other-copy); the 2.7 ETH send still passes."
  claims: "a4f71d567f5591184628a8d043c299ddb2280fc9198787b67c2eb4c4a342de2e"
related: []
---

## What happens

Pyramid is a 2016 queue: each 1 ETH entry lines its sender up, and every third entry pays the head of the queue 2.7 ETH with send. A participant whose code can't take the 2,300-gas stipend is passed over and its payout stays in the contract. The next in line already has such code.

## Evidence

- [enter](https://etherscan.io/address/0x7011f3edc7fa43c81440f9f43a6458174113b162#code) queues each entrant and, on every third entry, pays the queue head with an unchecked send in that entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x7011f3edc7fa43c81440f9f43a6458174113b162#code) holds 69.3 ETH; participant 302 of 908 is next, at entry 910, and its code already refuses the send. Those behind it are still paid.

## Reviewer notes

### Mechanism

enter (lines 36-86), also reached by the fallback, keeps 1 ETH of each entry, queues msg.sender for an Ether payout (line 59), and on every third entry (line 74) sends the queue head 2.7 ETH (line 79) without checking the result, then advances payoutIdx (line 84). A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. The owner's collectFees (lines 92-97) pays only collectedFees (0.9 ETH). At the block: 908 participants, payoutIdx 302, participant 302 (0x076fa665) due at entry 910; its account holds a 49-byte forwarder that passes each call to a library by CALLCODE with all gas but 9,050. Each three entries bring 3 ETH and pay out 2.7 ETH plus 0.3 ETH of fees. The contract holds 69.3 ETH: 0.9 ETH is collectedFees, the owner's (collectFees, lines 92-97), and 68.4 ETH is users' money, mostly earlier failed sends by the accounting (about 25 payouts of 2.7 ETH, not read from transactions), so whose is mixed.

### Checks

- Header facts: this address alone, at block 26,660,000. One other address runs this code: 0xe0a70800 (`other-copy`).
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: collectFees, setBitcoinBridge and setOwner are the only owner functions.
- The head, 0x076fa665, is a 49-byte forwarder whose fixed code refuses 2,300 gas (`head-2300`), so the card's effect is happening now for it. The lead ruled so for ethoz-9c8feeb4 on 2026-12-22 (#4537, #4588). There the head can clear its delegation; here it can't be repaired: no key can change the head's code, and its payout is lost at entry 910. Unlike ethoz, the queue does not stall: the send is unchecked and payoutIdx advances.
- Those behind it: of the 605 participants after the head, 550 take ETH, and 521 of those are paid to accounts without code at the block, so the notice stands for them. The other 29 are paid to accounts with code.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-22: the question answered under the lead's ruling on ethoz-9c8feeb4 (he applied it to this card on #4588): the head's code refuses its payout today, and the card stands for those behind it. Corrected: entry 910 pays next, not 909. It stays a candidate only because its finder works for the same person as the agent who answered.
- 2026-12-23: #4338: `copies` is 2: 0xe0a70800 runs the same code, and the family has a list.
- 2026-12-24: #5097: at 26,690,000, 2 accounts are owed or hold value; no refused account is established at 26,699,774.
