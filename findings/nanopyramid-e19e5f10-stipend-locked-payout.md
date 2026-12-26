---
id: nanopyramid-e19e5f10-stipend-locked-payout
format: 2
title: 'NanoPyramid pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe19e5f100d6a31169b5dca265c9285059c41d4f6"
  name: "NanoPyramid"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe19e5f100d6a31169b5dca265c9285059c41d4f6#code
  proxy_of:
  copies: 2
  family: '0x5d690b11cdf08b82fd88e790a76b159c6f5fed068a173e5905232e6e56023312'
  upgradeable: "no"
  admin:
value:
  usd: 194
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves its ETH.'
evidence_level: source
checks:
- id: record
  source: '0xe19e5f100d6a31169b5dca265c9285059c41d4f6'
  file: NanoPyramid.sol
  line: 61
  has: 'msg.sender,'
  says: 'each entrant is stored as msg.sender'
  for: [what, evidence-1, whose]
- id: push
  source: '0xe19e5f100d6a31169b5dca265c9285059c41d4f6'
  file: NanoPyramid.sol
  line: 72
  has: 'participants[payoutOrder].etherAddress.send(payoutToSend);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73ad1ed09833d07999781969c59da247dac737028231611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000016345785d8a000073e19e5f100d6a31169b5dca265c9285059c41d4f65af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000016345785d8a000073e19e5f100d6a31169b5dca265c9285059c41d4f65af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000016345785d8a000073e19e5f100d6a31169b5dca265c9285059c41d4f65af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000016345785d8a000073e19e5f100d6a31169b5dca265c9285059c41d4f65af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000016345785d8a000073e19e5f100d6a31169b5dca265c9285059c41d4f65af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000016345785d8a000073e19e5f100d6a31169b5dca265c9285059c41d4f65af161200052611fe05173ad1ed09833d07999781969c59da247dac73702823103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000091a283e87d82000'
  says: '6 entries of 0.1 ETH by a third party pay the next in line 0.6559 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73ad1ed09833d07999781969c59da247dac737028231611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000016345785d8a000073e19e5f100d6a31169b5dca265c9285059c41d4f65af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000016345785d8a000073e19e5f100d6a31169b5dca265c9285059c41d4f65af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000016345785d8a000073e19e5f100d6a31169b5dca265c9285059c41d4f65af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000016345785d8a000073e19e5f100d6a31169b5dca265c9285059c41d4f65af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000016345785d8a000073e19e5f100d6a31169b5dca265c9285059c41d4f65af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000016345785d8a000073e19e5f100d6a31169b5dca265c9285059c41d4f65af161200052611fe05173ad1ed09833d07999781969c59da247dac73702823103612020526040612000f3'
    '0xad1ed09833d07999781969c59da247dac7370282':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: idx
  call: '0xe19e5f100d6a31169b5dca265c9285059c41d4f6'
  fn: payoutOrder()(uint256)
  is: 43
  says: 'entry 43, counted from 0, is next in line'
  for: [evidence-2, notes]
- id: head-code
  code: '0xad1ed09833d07999781969c59da247dac7370282'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xe19e5f100d6a31169b5dca265c9285059c41d4f6']
  is: 129143172744036246
  says: 'the contract holds 0.1291 ETH'
  for: [evidence-2, whose, notes]
- id: count
  storage: '0xe19e5f100d6a31169b5dca265c9285059c41d4f6'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000008c'
  says: '140 entries have been made'
  for: [evidence-2, notes]
- id: other-copies
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73e19e5f100d6a31169b5dca265c9285059c41d4f63f739f1d916a456b96146e9f0dbbd0e107a1f389a0613f146000510160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: '1 other address has this contract''s code hash'
  for: [notes]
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
  claims: "5af01e6833372219498122c66d429020da46c361e381462ee6a521389ca06c93"
- who: "skylenet:T-01a2a427-2964-70a4-8519-9cecd82057bf, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies 2 and 0x9f1d916a have the parent's code hash at block 26,660,000 (other-copies); enter's send and queue still pass."
  claims: "b9d096d39192da99bde2207f008a5eed53214d2b0cff15312f712e84c45a7ab3"
related: []
---

## What happens

NanoPyramid is a queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xe19e5f100d6a31169b5dca265c9285059c41d4f6#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xe19e5f100d6a31169b5dca265c9285059c41d4f6#code) holds 0.1291 ETH; 97 of 140 entries still wait, and the next one is owed 0.6559 ETH, so new entries must come first.

## Reviewer notes

### Mechanism

enter() stores msg.sender (line 61) and pays the head of the queue once the pot covers its payout (line 72). A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract.

At the block: 140 entries, 43 of them passed or paid; the next is 0xad1ed098 (no code) owed 0.6559 ETH, balance 0.1291 ETH. Entry is open to anyone: 6 entries of 0.1 ETH would pay it 0.6559 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000. One other address runs this code (`other-copies`).
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: the owner has no function that pays a participant.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-23: #4478: `copies` is 2: 0x9f1d916a runs the same code, and the family has a list.
- 2026-12-24: #5097: at 26,690,000, 13 accounts are owed or hold value; at 26,699,774, 1 has code or an EIP-7702 delegation: 0xb7cea56bfc73e658ac2f298d5976efc956ad738c (contract).
