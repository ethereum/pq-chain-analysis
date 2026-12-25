---
id: contract-89c2352c-stipend-locked-payout
format: 2
title: 'TwoAndAHalfPonzi pays entrants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x89c2352cb600df56fe4bfb5882caadef3e96213f"
  name: TwoAndAHalfPonzi
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x89c2352cb600df56fe4bfb5882caadef3e96213f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 754
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves its ETH.'
evidence_level: bytecode
checks:
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73ab914e7b04f1b6ed397dbce175eec827563c91bd31611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000000de444324c2a80007389c2352cb600df56fe4bfb5882caadef3e96213f5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de444324c2a80007389c2352cb600df56fe4bfb5882caadef3e96213f5af161200052611fe05173ab914e7b04f1b6ed397dbce175eec827563c91bd3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000022b1c8c1227a0000'
  says: '2 entries of 1.001 ETH by a third party pay the next in line 2.5 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73ab914e7b04f1b6ed397dbce175eec827563c91bd31611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000000de444324c2a80007389c2352cb600df56fe4bfb5882caadef3e96213f5af1612000525f5f6100005f7f0000000000000000000000000000000000000000000000000de444324c2a80007389c2352cb600df56fe4bfb5882caadef3e96213f5af161200052611fe05173ab914e7b04f1b6ed397dbce175eec827563c91bd3103612020526040612000f3'
    '0xab914e7b04f1b6ed397dbce175eec827563c91bd':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: idx
  call: '0x89c2352cb600df56fe4bfb5882caadef3e96213f'
  fn: payoutIndex()(uint256)
  is: 1
  says: 'entry 1, counted from 0, is next in line'
  for: [evidence-2, notes]
- id: head-code
  code: '0xab914e7b04f1b6ed397dbce175eec827563c91bd'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x89c2352cb600df56fe4bfb5882caadef3e96213f']
  is: 503000000000000000
  says: 'the contract holds 0.503 ETH'
  for: [evidence-2, whose, notes]
- id: count
  storage: '0x89c2352cb600df56fe4bfb5882caadef3e96213f'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: '3 entries have been made'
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
  note: "tools/verify_card.py, another model, from --prepare: the fallback queues each entrant and pays the queue head by unchecked send in a later entrant's transaction; checks pass at block 26,660,000."
  claims: "66539c1c47908bd2e16f5fcfbdea93c980c82f385a75daa3721683385b9daa70"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "75efc155ec40661d99b3eb432a9595e19b14b4351e15fbf8436cd948fbe8cc75"
related: []
---

## What happens

TwoAndAHalfPonzi is a queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0x89c2352cb600df56fe4bfb5882caadef3e96213f#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x89c2352cb600df56fe4bfb5882caadef3e96213f#code) holds 0.503 ETH; 2 of 3 entries still wait, and the next one is owed 2.5 ETH, so new entries must come first.

## Reviewer notes

### Mechanism

Etherscan's verified source: The fallback stores msg.sender (line 25) and pays the head of the queue once the pot covers its payout (line 30). A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract.

At the block: 3 entries, 1 of them passed or paid; the next is 0xab914e7b (no code) owed 2.5 ETH, balance 0.503 ETH. Entry is open to anyone: 2 entries of 1.001 ETH would pay it 2.5 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify has none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: the contract has no owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 2 accounts are owed or hold value; at 26,699,774, 1 has code or an EIP-7702 delegation: 0x0a5dbab7357f935200d9e71b067060042ede417d (contract).
