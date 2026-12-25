---
id: distribution-4a26a7b6-stipend-locked-payout
format: 2
title: 'Queue pays depositors only by a transfer its distributor sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the distributor pays the queue, by transfer; a coded depositor can''t be paid and blocks everyone behind it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4a26a7b68f0c86f0918d73cba8cedecdd63c4563"
  name: "distribution"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4a26a7b68f0c86f0918d73cba8cedecdd63c4563#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xaf9c025ce6322a23ac00301c714f4f42895c9818"
value:
  usd: 1468
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued depositor''s account free of code that can''t take 2,300 gas until it is paid; no other function pays it.'
evidence_level: source
checks:
- id: record
  source: '0x4a26a7b68f0c86f0918d73cba8cedecdd63c4563'
  file: distribution.sol
  line: 215
  has: 'Deposite memory newDeposite = Deposite(msg.sender, msg.value, now, 0);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x4a26a7b68f0c86f0918d73cba8cedecdd63c4563'
  file: distribution.sol
  line: 237
  has: 'deposites[currentPaymentIndex].depositor.transfer(toSend);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x4a26a7b68f0c86f0918d73cba8cedecdd63c4563'
  data: '0x91c05b0b0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xaf9c025ce6322a23ac00301c714f4f42895c9818'
  override:
    '0x4a26a7b68f0c86f0918d73cba8cedecdd63c4563':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000000050'
  is: '0x'
  says: 'with the payout percentage at 80, so that the balance covers it, the distributor can pay the next in line'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x4a26a7b68f0c86f0918d73cba8cedecdd63c4563'
  data: '0x91c05b0b0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xaf9c025ce6322a23ac00301c714f4f42895c9818'
  override:
    '0x4a26a7b68f0c86f0918d73cba8cedecdd63c4563':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000000050'
    '0x1a837264ea7e871e30199bee339ce682c9132efa':
      code: '0x5f545f555f5ff3'
  reverts: true
  says: 'the same call reverts once that account has code that needs more than 2,300 gas'
  for: [evidence-1, justification, what, action]
- id: next
  call: '0x4a26a7b68f0c86f0918d73cba8cedecdd63c4563'
  fn: currentPaymentIndex()(uint256)
  is: 1
  says: 'deposit 1, counted from 0, is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0x4a26a7b68f0c86f0918d73cba8cedecdd63c4563'
  slot: '0xd'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: '4 deposits have been made'
  for: [evidence-2, notes]
- id: head
  call: '0x4a26a7b68f0c86f0918d73cba8cedecdd63c4563'
  fn: deposites(uint256)(address,uint256,uint256,uint256)
  args: [1]
  is: ['0x1a837264ea7e871e30199bee339ce682c9132efa', 1000000000000000000, 1540670225, 0]
  says: 'it put in 1 ETH and is unpaid'
  for: [evidence-2, notes]
- id: percent
  call: '0x4a26a7b68f0c86f0918d73cba8cedecdd63c4563'
  fn: percent()(uint256)
  is: 110
  says: 'a deposit is paid 110%'
  for: [evidence-2, notes]
- id: distributor
  storage: '0x4a26a7b68f0c86f0918d73cba8cedecdd63c4563'
  slot: '0x8'
  is: '0x000000000000000000000000af9c025ce6322a23ac00301c714f4f42895c9818'
  says: 'the distributor is 0xaf9c025c'
  for: [justification, evidence-1, notes]
- id: head-code
  code: '0x1a837264ea7e871e30199bee339ce682c9132efa'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x4a26a7b68f0c86f0918d73cba8cedecdd63c4563']
  is: 979000000000000000
  says: 'the contract holds 0.979 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: only the distributor's distribute pays the queue by transfer, so a coded depositor's refusal reverts the whole call; checks pass at block 26,660,000."
  claims: "332377ac613608a6b613c1e6570c4ee3b5ce579aa0335ca66fe3e92665708776"
related: []
---

## What happens

This queue lines each deposit up for 1.1 times what it paid, and only the operator's distribute call pays it, in order, with transfer. If the next depositor's account has code that can't take the 2,300-gas stipend, distribute fails and nobody in the queue can be paid.

## Evidence

- [distribute](https://etherscan.io/address/0x4a26a7b68f0c86f0918d73cba8cedecdd63c4563#code) is for the distributor alone and pays the queue in order with transfer; a refusal reverts the whole call.
- [The contract](https://etherscan.io/address/0x4a26a7b68f0c86f0918d73cba8cedecdd63c4563#code) holds 0.979 ETH; 3 of 4 deposits still wait, and the next is owed 1.1 ETH, so a small deposit must come first.

## Reviewer notes

### Mechanism

The fallback stores msg.sender and the amount (line 215). distribute(numIterations), only for distributorWallet, pays the wallets their fees and then, while the balance exceeds the next payout, pays deposits in order by transfer (line 237). If the depositor's code needs more than 2,300 gas the call reverts and currentPaymentIndex stays, so nobody behind it is paid either. The owner can change the wallets and limits, not the queue.

At the block: 4 deposits, currentPaymentIndex 1; the next is 0x1a837264 (no code), 1 ETH in, 1.1 ETH owed; balance 0.979 ETH. Dormant: a deposit of about 0.13 ETH, open to any account, lets the distributor pay it. The distributor and owner is 0xaf9c025c.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block by the distributor, with the payout percentage in storage lowered from 110 to 80 so that the balance covers the payout: it succeeds while the depositor has no code, and reverts once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: no function withdraws the ETH or skips a deposit.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
