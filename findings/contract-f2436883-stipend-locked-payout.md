---
id: contract-f2436883-stipend-locked-payout
format: 2
title: 'Send1Get2 pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf243688304fa4f6c6efadc22b9c1dd009aa76650"
  name: Send1Get2
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf243688304fa4f6c6efadc22b9c1dd009aa76650#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x97eedb324b5ab7ddd100d027e990a05037e61b37"
value:
  usd: 150
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves its ETH.'
evidence_level: bytecode
checks:
- id: entry
  selector: '0xf243688304fa4f6c6efadc22b9c1dd009aa76650'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73a6e2e910515e6cf485462eeb6e454df33c60cb0e31611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073f243688304fa4f6c6efadc22b9c1dd009aa766505af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073f243688304fa4f6c6efadc22b9c1dd009aa766505af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073f243688304fa4f6c6efadc22b9c1dd009aa766505af161200052611fe05173a6e2e910515e6cf485462eeb6e454df33c60cb0e3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000001bc16d674ec80000'
  says: '3 entries of 1 ETH by a third party pay the next in line 2 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73a6e2e910515e6cf485462eeb6e454df33c60cb0e31611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073f243688304fa4f6c6efadc22b9c1dd009aa766505af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073f243688304fa4f6c6efadc22b9c1dd009aa766505af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073f243688304fa4f6c6efadc22b9c1dd009aa766505af161200052611fe05173a6e2e910515e6cf485462eeb6e454df33c60cb0e3103612020526040612000f3'
    '0xa6e2e910515e6cf485462eeb6e454df33c60cb0e':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: idx
  call: '0xf243688304fa4f6c6efadc22b9c1dd009aa76650'
  fn: payoutIdx()(uint256)
  is: 9
  says: 'entry 9, counted from 0, is next in line'
  for: [evidence-2, notes]
- id: head-code
  code: '0xa6e2e910515e6cf485462eeb6e454df33c60cb0e'
  is: delegation
  says: 'that account has an EIP-7702 delegation at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf243688304fa4f6c6efadc22b9c1dd009aa76650']
  is: 100000000000000000
  says: 'the contract holds 0.1 ETH'
  for: [evidence-2, whose, notes]
- id: count
  storage: '0xf243688304fa4f6c6efadc22b9c1dd009aa76650'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000014'
  says: '20 entries have been made'
  for: [evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: enter() pays the queue head by unchecked send; head 0xa6e2e910 has an EIP-7702 delegation and is paid; checks pass at block 26,660,000."
  claims: "469f1330d3c5e606d5be8a3c72662bad90257806d79ad3d7ff6ab611cb1234e2"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "731e082582b4556a2cb920a5870bb27ccb963616c59276390678f87eb9022c48"
related: []
---

## What happens

Send1Get2 is a queue: each entry lines its sender up for twice what it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xf243688304fa4f6c6efadc22b9c1dd009aa76650#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xf243688304fa4f6c6efadc22b9c1dd009aa76650#code) holds 0.1 ETH; 11 of 20 entries still wait, and the next one put in 1 ETH, so new entries must come first.

## Reviewer notes

### Mechanism

Etherscan's verified source: enter() stores msg.sender (line 46) and pays the head of the queue once the pot covers its payout (line 63). A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract.

At the block: 20 entries, 9 of them passed or paid; the next is 0xa6e2e910 (an EIP-7702 delegation) with 1 ETH, balance 0.1 ETH. Entry is open to anyone: 3 entries of 1 ETH would pay it 2 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify has none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: the owner has no function that pays a participant.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 5 accounts are owed or hold value; at 26,699,774, 1 has an EIP-7702 delegation: 0xa6e2e910515e6cf485462eeb6e454df33c60cb0e.
