---
id: pyramid-b978a5f4-stipend-locked-payout
format: 2
title: 'Pyramid pays members only by a transfer inside a later member''s join'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by transfer; a coded member can''t be paid, and it blocks everyone behind it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb978a5f4854274bc5196bc2a4633863cb3a0a6b7"
  name: "Pyramid"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb978a5f4854274bc5196bc2a4633863cb3a0a6b7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 159
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued member''s account free of code that can''t take 2,300 gas until it is paid; the owner can take all but 0.2 ETH.'
evidence_level: source
checks:
- id: record
  source: '0xb978a5f4854274bc5196bc2a4633863cb3a0a6b7'
  file: Pyramid.sol
  line: 30
  has: 'memberQueue.push(msg.sender);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xb978a5f4854274bc5196bc2a4633863cb3a0a6b7'
  file: Pyramid.sol
  line: 34
  has: 'memberQueue[queueFront-1].transfer(194 finney);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73ab63832f0b9cc215ab7962046846681b53adc63431611fe0527fb688a36300000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000429d069189e000073b978a5f4854274bc5196bc2a4633863cb3a0a6b75af161200052611fe05173ab63832f0b9cc215ab7962046846681b53adc6343103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000002b139f8de6d0000'
  says: 'a third party''s three entries of 0.1 ETH pay the waiting member 0.194 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73ab63832f0b9cc215ab7962046846681b53adc63431611fe0527fb688a36300000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000429d069189e000073b978a5f4854274bc5196bc2a4633863cb3a0a6b75af161200052611fe05173ab63832f0b9cc215ab7962046846681b53adc6343103612020526040612000f3'
    '0xab63832f0b9cc215ab7962046846681b53adc634':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: members
  storage: '0xb978a5f4854274bc5196bc2a4633863cb3a0a6b7'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: 'the queue has 4 entries'
  for: [evidence-2, notes]
- id: front
  storage: '0xb978a5f4854274bc5196bc2a4633863cb3a0a6b7'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'one entry has been paid'
  for: [evidence-2, notes]
- id: waiting
  storage: '0xb978a5f4854274bc5196bc2a4633863cb3a0a6b7'
  slot: '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf8'
  is: '0x000000000000000000000000ab63832f0b9cc215ab7962046846681b53adc634'
  says: 'entry 2, counted from 0, is 0xab63832f'
  for: [evidence-2, notes]
- id: payee-code
  code: '0xab63832f0b9cc215ab7962046846681b53adc634'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb978a5f4854274bc5196bc2a4633863cb3a0a6b7']
  is: 106000000000000000
  says: 'the contract holds 0.106 ETH'
  for: [evidence-2, whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: join() pays the queue head 0.194 ETH by transfer, so a coded member reverts every join that reaches it; checks pass at block 26,660,000."
  claims: "e425661862b85af86def8129c30e1d0d14cda3cd1c5e2b015a29d40d4b1b312f"
related: []
---

## What happens

Pyramid sells entries of 0.1 ETH and pays the head of its queue 0.194 ETH for every second one, with transfer inside the later member's join. A member whose account has code that can't take the 2,300-gas stipend makes each join that reaches it fail, so the queue stops.

## Evidence

- [join](https://etherscan.io/address/0xb978a5f4854274bc5196bc2a4633863cb3a0a6b7#code) queues each member and pays the queue head with transfer in a later member's transaction; a refusal reverts the join.
- [The contract](https://etherscan.io/address/0xb978a5f4854274bc5196bc2a4633863cb3a0a6b7#code) holds 0.106 ETH. One of 4 entries has been paid; the third and fourth are still waiting for new entries.

## Reviewer notes

### Mechanism

join() stores msg.sender (line 30) once per 0.1 ETH and, each time the queue's length becomes odd, advances queueFront and pays that member 0.194 ETH by transfer (line 34). If the member's code needs more than 2,300 gas the transfer reverts, and so does every later join, since the next one reaches the same member again. The master's collectFee() takes what the contract holds above 0.2 ETH; no function pays a member otherwise.

At the block: 4 entries, queueFront 1; entries 0 and 1 are the master's, 2 and 3 are 0xab63832f's (no code). Three more entries of 0.1 ETH pay entry 1 and then entry 2. Joining is open to anyone.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and the join fails once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: collectFee leaves 0.2 ETH and pays the master alone.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 2 accounts are owed or hold value; no refused account is established at 26,699,774.
