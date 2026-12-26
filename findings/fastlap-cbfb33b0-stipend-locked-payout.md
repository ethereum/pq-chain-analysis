---
id: fastlap-cbfb33b0-stipend-locked-payout
format: 2
title: 'FastLap pays queued depositors only by sends anyone triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone''s call pays the queue head by unchecked send; a coded depositor is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xcbfb33b01e265b60f46c21f2f9a96cf6276a5395"
  name: "FastLap"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcbfb33b01e265b60f46c21f2f9a96cf6276a5395#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 303
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued depositor''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves its ETH.'
evidence_level: source
checks:
- id: record
  source: '0xcbfb33b01e265b60f46c21f2f9a96cf6276a5395'
  file: FastLap.sol
  line: 160
  has: 'Queue.push(Deposit({depositor:msg.sender, deposit:msg.value, expects:expect, paymentTime:0}));'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xcbfb33b01e265b60f46c21f2f9a96cf6276a5395'
  file: FastLap.sol
  line: 182
  has: 'Queue[num].depositor.send(toSend);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73909a4b7305e300aebfa865f1eadcf587be37c32331611fe0525f5f6100005f7f00000000000000000000000000000000000000000000000006f05b59d3b2000073cbfb33b01e265b60f46c21f2f9a96cf6276a53955af1612000525f5f6100005f7f00000000000000000000000000000000000000000000000006f05b59d3b2000073cbfb33b01e265b60f46c21f2f9a96cf6276a53955af1612000525f5f6100005f7f00000000000000000000000000000000000000000000000006f05b59d3b2000073cbfb33b01e265b60f46c21f2f9a96cf6276a53955af1612000525f5f6100005f7f00000000000000000000000000000000000000000000000006f05b59d3b2000073cbfb33b01e265b60f46c21f2f9a96cf6276a53955af1612000525f5f6100005f7f00000000000000000000000000000000000000000000000006f05b59d3b2000073cbfb33b01e265b60f46c21f2f9a96cf6276a53955af1612000525f5f6100005f7f00000000000000000000000000000000000000000000000006f05b59d3b2000073cbfb33b01e265b60f46c21f2f9a96cf6276a53955af1612000525f5f6100005f7f00000000000000000000000000000000000000000000000006f05b59d3b2000073cbfb33b01e265b60f46c21f2f9a96cf6276a53955af1612000525f5f6100005f7f000000000000000000000000000000000000000000000000000000000000000073cbfb33b01e265b60f46c21f2f9a96cf6276a53955af161200052611fe05173909a4b7305e300aebfa865f1eadcf587be37c3233103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000828fee277ee0000'
  says: 'after seven deposits of 0.5 ETH a third party''s empty call pays the next in line 0.588 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73909a4b7305e300aebfa865f1eadcf587be37c32331611fe0525f5f6100005f7f00000000000000000000000000000000000000000000000006f05b59d3b2000073cbfb33b01e265b60f46c21f2f9a96cf6276a53955af1612000525f5f6100005f7f00000000000000000000000000000000000000000000000006f05b59d3b2000073cbfb33b01e265b60f46c21f2f9a96cf6276a53955af1612000525f5f6100005f7f00000000000000000000000000000000000000000000000006f05b59d3b2000073cbfb33b01e265b60f46c21f2f9a96cf6276a53955af1612000525f5f6100005f7f00000000000000000000000000000000000000000000000006f05b59d3b2000073cbfb33b01e265b60f46c21f2f9a96cf6276a53955af1612000525f5f6100005f7f00000000000000000000000000000000000000000000000006f05b59d3b2000073cbfb33b01e265b60f46c21f2f9a96cf6276a53955af1612000525f5f6100005f7f00000000000000000000000000000000000000000000000006f05b59d3b2000073cbfb33b01e265b60f46c21f2f9a96cf6276a53955af1612000525f5f6100005f7f00000000000000000000000000000000000000000000000006f05b59d3b2000073cbfb33b01e265b60f46c21f2f9a96cf6276a53955af1612000525f5f6100005f7f000000000000000000000000000000000000000000000000000000000000000073cbfb33b01e265b60f46c21f2f9a96cf6276a53955af161200052611fe05173909a4b7305e300aebfa865f1eadcf587be37c3233103612020526040612000f3'
    '0x909a4b7305e300aebfa865f1eadcf587be37c323':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: next
  storage: '0xcbfb33b01e265b60f46c21f2f9a96cf6276a5395'
  slot: '0xb'
  is: '0x000000000000000000000000000000000000000000000000000000000000005d'
  says: 'deposit 93, counted from 0, is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0xcbfb33b01e265b60f46c21f2f9a96cf6276a5395'
  slot: '0x8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000087'
  says: '135 deposits have been made'
  for: [evidence-2, notes]
- id: head
  storage: '0xcbfb33b01e265b60f46c21f2f9a96cf6276a5395'
  slot: '0xf3f7a9fe364faab93b216da50a3214154f22a0a2b415b23a84c8169e8b637057'
  is: '0x000000000000000000000000909a4b7305e300aebfa865f1eadcf587be37c323'
  says: 'deposit 93 is 0x909a4b73'
  for: [evidence-2, notes]
- id: head-owed
  storage: '0xcbfb33b01e265b60f46c21f2f9a96cf6276a5395'
  slot: '0xf3f7a9fe364faab93b216da50a3214154f22a0a2b415b23a84c8169e8b637059'
  is: '0x0000000000000000000000000000000000000000000000000828fee277ee0000'
  says: 'it is owed 0.588 ETH'
  for: [evidence-2, notes]
- id: min
  call: '0xcbfb33b01e265b60f46c21f2f9a96cf6276a5395'
  fn: minBalanceForDistribution()(uint256)
  is: 3000000000000000000
  says: 'nothing is paid below 3 ETH'
  for: [evidence-2, notes]
- id: head-code
  code: '0x909a4b7305e300aebfa865f1eadcf587be37c323'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xcbfb33b01e265b60f46c21f2f9a96cf6276a5395']
  is: 202165004525340750
  says: 'the contract holds 0.2022 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: an empty call at 3 ETH pays the queue by unchecked send, advancing either way; the 3 ETH minimum has no setter; checks pass at block 26,660,000."
  claims: "7d6e98b8e028a3c80822073872ded7197692e4b49804ca1ceab2b299b9b216d1"
related: []
---

## What happens

FastLap is a queue: each deposit lines its sender up for 1.2 times what it paid, and once the contract holds 3 ETH an empty call pays the queue in order with send. A depositor whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0xcbfb33b01e265b60f46c21f2f9a96cf6276a5395#code) queues each deposit; an empty call by anyone pays the queue with an unchecked send and moves on either way.
- [The contract](https://etherscan.io/address/0xcbfb33b01e265b60f46c21f2f9a96cf6276a5395#code) holds 0.2022 ETH; 42 of 135 deposits still wait, the next for 0.588 ETH, and nothing is paid until it holds 3 ETH.

## Reviewer notes

### Mechanism

The fallback takes 0.1 to 0.5 ETH and stores msg.sender with a payout of 1.2 times the deposit (line 160). Called with no ETH, by anyone, it requires a balance of 3 ETH and pays up to 25 deposits in order by send (line 182) without checking the result; paymentTime and currentReceiverIndex are set before the send. A send to an account whose code needs more than 2,300 gas fails, the call succeeds, and the payout stays in the contract.

At the block: 135 deposits, currentReceiverIndex 93; the next is 0x909a4b73 (no code), owed 0.588 ETH; balance 0.2022 ETH. Dormant: new deposits must bring the balance to 3 ETH (minBalanceForDistribution, which has no setter); seven of 0.5 ETH are enough, and depositing is open to anyone. A depositor can make the empty call itself, but anyone else can make it first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: the owner can only give up ownership.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
