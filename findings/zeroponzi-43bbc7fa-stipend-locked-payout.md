---
id: zeroponzi-43bbc7fa-stipend-locked-payout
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
  address: "0x43bbc7fafb860d974037b8f7dd06b6f6fe799b3e"
  name: "ZeroPonzi"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x43bbc7fafb860d974037b8f7dd06b6f6fe799b3e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 910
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
  source: '0x43bbc7fafb860d974037b8f7dd06b6f6fe799b3e'
  file: ZeroPonzi.sol
  line: 40
  has: 'payouts[entryIndex].addr = msg.sender;'
  says: 'each entrant is stored as msg.sender'
  for: [what, evidence-1, whose]
- id: push
  source: '0x43bbc7fafb860d974037b8f7dd06b6f6fe799b3e'
  file: ZeroPonzi.sol
  line: 46
  has: 'payouts[payoutIndex].addr.send(payouts[payoutIndex].yield);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73710f731792578ef785f92603d551f2abbd147e5231611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af161200052611fe05173710f731792578ef785f92603d551f2abbd147e523103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ad78ebc5ac620000'
  says: '12 entries of 1 ETH by a third party pay the next in line 12.5 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73710f731792578ef785f92603d551f2abbd147e5231611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de0b6b3a76400007343bbc7fafb860d974037b8f7dd06b6f6fe799b3e5af161200052611fe05173710f731792578ef785f92603d551f2abbd147e523103612020526040612000f3'
    '0x710f731792578ef785f92603d551f2abbd147e52':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: idx
  call: '0x43bbc7fafb860d974037b8f7dd06b6f6fe799b3e'
  fn: payoutIndex()(uint256)
  is: 499
  says: 'entry 499, counted from 0, is next in line'
  for: [evidence-2, notes]
- id: head-code
  code: '0x710f731792578ef785f92603d551f2abbd147e52'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x43bbc7fafb860d974037b8f7dd06b6f6fe799b3e']
  is: 606680044918164007
  says: 'the contract holds 0.6067 ETH'
  for: [evidence-2, whose, notes]
- id: count
  storage: '0x43bbc7fafb860d974037b8f7dd06b6f6fe799b3e'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000272'
  says: '626 entries have been made'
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
  note: "tools/verify_card.py, another model, from --prepare: the fallback pays the queue head by unchecked send and advances either way; checks pass at block 26,660,000."
  claims: "413147d9bf9d152dfe8ac5d09a1b7b52f4439550f04c732ed6671a816cd031f7"
related: []
---

## What happens

ZeroPonzi is a queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0x43bbc7fafb860d974037b8f7dd06b6f6fe799b3e#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x43bbc7fafb860d974037b8f7dd06b6f6fe799b3e#code) holds 0.6067 ETH; 127 of 626 entries still wait, and the next one is owed 12.5 ETH, so new entries must come first.

## Reviewer notes

### Mechanism

The fallback stores msg.sender (line 40) and pays the head of the queue once the pot covers its payout (line 46). A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract.

At the block: 626 entries, 499 of them passed or paid; the next is 0x710f7317 (no code) owed 12.5 ETH, balance 0.6067 ETH. Entry is open to anyone: 12 entries of 1 ETH would pay it 12.5 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: the contract has no owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 36 accounts are owed or hold value; no refused account is established at 26,699,774.
