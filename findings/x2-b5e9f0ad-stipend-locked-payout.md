---
id: x2-b5e9f0ad-stipend-locked-payout
format: 2
title: 'x2 pays queued depositors only by sends a later depositor triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb5e9f0ad611154bf8f135c85683981dd5ac84a94"
  name: "x2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb5e9f0ad611154bf8f135c85683981dd5ac84a94#code
  proxy_of:
  copies: 2
  family: '0x20ca2e5b0a04422eaff9179f2075646d06c13465272caed98d64e60b1295e9ab'
  upgradeable: "no"
  admin: "0xfd7df01283f7658d721bb37706476beeb54bdaf0"
value:
  usd: 1799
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
  source: '0xb5e9f0ad611154bf8f135c85683981dd5ac84a94'
  file: x2.sol
  line: 164
  has: 'Deposit memory newDeposit = Deposit(msg.sender, msg.value, msg.value.mul(percent).div(100), now, 0);'
  says: 'each entrant is stored as msg.sender'
  for: [what, evidence-1, whose]
- id: push
  source: '0xb5e9f0ad611154bf8f135c85683981dd5ac84a94'
  file: x2.sol
  line: 179
  has: 'deposits[currentPaymentIndex].depositor.send(deposits[currentPaymentIndex].payout);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0xb5e9f0ad611154bf8f135c85683981dd5ac84a94'
  fn: currentPaymentIndex()(uint256)
  is: 589
  says: 'deposit 589 is next in line'
  for: [evidence-2, notes]
- id: count
  call: '0xb5e9f0ad611154bf8f135c85683981dd5ac84a94'
  fn: getDepositsCount()(uint256)
  is: 983
  says: '983 deposits have been made'
  for: [evidence-2, notes]
- id: head
  call: '0xb5e9f0ad611154bf8f135c85683981dd5ac84a94'
  fn: getDeposit(uint256)(address,uint256,uint256,uint256,uint256)
  args: [589]
  is: ['0x491bb449745c12b4f73bdc088ec7089f8605db0d', 1000000000000000000, 1500000000000000000, 1559740035, 0]
  says: 'deposit 589 is 0x491bb449''s, owed 1.5 ETH and not yet paid'
  for: [evidence-2, notes]
- id: head-code
  code: '0x491bb449745c12b4f73bdc088ec7089f8605db0d'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb5e9f0ad611154bf8f135c85683981dd5ac84a94']
  is: 1200000000000000000
  says: 'the contract holds 1.2 ETH'
  for: [evidence-2, whose, notes]
- id: other-copy
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73b5e9f0ad611154bf8f135c85683981dd5ac84a943f737b878869b9971e0c94ca66d8e6c1488fa97158ab3f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the code hash of 0x7b878869 equals this contract''s'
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
  note: "tools/verify_card.py, another model, from --prepare: makeDeposit pays the queue head by unchecked send in a later depositor's transaction; no withdraw; deposit 589 0x491bb449 no code; 1.2 ETH held."
  claims: "8bab0aed057ddf04c806f95eaab8418d8473441a3ef66a090a4d0514768e7295"
- who: "skylenet:T-01a2a427-2964-70a4-8519-9cecd82057bf, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies 2 and 0x7b878869 have the parent's code hash at block 26,660,000 (other-copy); makeDeposit's send still passes."
  claims: "4215bac8c4eaeca4a68ec8dd3378eaf5d57aa15c08222870acc3fff2d3c590b1"
related: []
---

## What happens

x2 is a 2019 queue: each 1 ETH deposit lines its sender up for 150% back, and later deposits pay the head of the queue with send. A depositor whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0xb5e9f0ad611154bf8f135c85683981dd5ac84a94#code) queues each depositor and pays the queue head with an unchecked send in a later depositor's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xb5e9f0ad611154bf8f135c85683981dd5ac84a94#code) holds 1.2 ETH; deposit 589 of 983 is next and owed 1.5 ETH.

## Reviewer notes

### Mechanism

The fallback calls makeDeposit (lines 157-183), which takes exactly 1 ETH, queues msg.sender for 150% of it (line 164), pays the owner 10% (line 175), and when the balance covers the head's payout marks it paid and sends it (lines 178-179) without checking the result, then advances currentPaymentIndex (line 181). A send to an account whose code needs more than 2,300 gas fails, the depositor's transaction succeeds, and the head is passed over for good with its ETH left in the contract. At the block: 983 deposits, currentPaymentIndex 589, deposit 589 by 0x491bb449 (no code) owed 1.5 ETH, balance 1.2 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000. One other address runs this code: 0x7b878869 (`other-copy`).
- Source: Sourcify's copy of the verified source.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner only receives 10% of each deposit and can transfer ownership.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-23: #4338: `copies` is 2: 0x7b878869 runs the same code, and the family has a list.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
