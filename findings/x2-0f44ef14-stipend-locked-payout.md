---
id: x2-0f44ef14-stipend-locked-payout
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
  address: "0x0f44ef14948994d9cae6a745bd46bf3122e60ac1"
  name: "x2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0f44ef14948994d9cae6a745bd46bf3122e60ac1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfd7df01283f7658d721bb37706476beeb54bdaf0"
value:
  usd: 4498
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
  source: '0x0f44ef14948994d9cae6a745bd46bf3122e60ac1'
  file: x2.sol
  line: 164
  has: 'Deposit memory newDeposit = Deposit(msg.sender, msg.value, msg.value.mul(percent).div(100), now, 0);'
  says: 'each entrant is stored as msg.sender'
  for: [what, evidence-1, whose]
- id: push
  source: '0x0f44ef14948994d9cae6a745bd46bf3122e60ac1'
  file: x2.sol
  line: 179
  has: 'deposits[currentPaymentIndex].depositor.send(deposits[currentPaymentIndex].payout);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0x0f44ef14948994d9cae6a745bd46bf3122e60ac1'
  fn: currentPaymentIndex()(uint256)
  is: 37
  says: 'deposit 37 is next in line'
  for: [evidence-2, notes]
- id: count
  call: '0x0f44ef14948994d9cae6a745bd46bf3122e60ac1'
  fn: getDepositsCount()(uint256)
  is: 62
  says: '62 deposits have been made'
  for: [evidence-2, notes]
- id: head
  call: '0x0f44ef14948994d9cae6a745bd46bf3122e60ac1'
  fn: getDeposit(uint256)(address,uint256,uint256,uint256,uint256)
  args: [37]
  is: ['0x2ebe432bd8d9ab223d664d8a57005c5867c07f9e', 10000000000000000000, 15000000000000000000, 1559739216, 0]
  says: 'deposit 37 is 0x2ebe432b''s, owed 15 ETH and not yet paid'
  for: [evidence-2, notes]
- id: head-code
  code: '0x2ebe432bd8d9ab223d664d8a57005c5867c07f9e'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x0f44ef14948994d9cae6a745bd46bf3122e60ac1']
  is: 3000000000000000000
  says: 'the contract holds 3 ETH'
  for: [evidence-2, whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: makeDeposit pays the queue head by unchecked send in a later depositor's transaction; no withdraw; deposit 37 0x2ebe432b no code; 3 ETH held."
  claims: "aecd7c37c0dbe6f21f2939ff04951146979015558137c747325a39bb71aa2837"
related: []
---

## What happens

x2 is a 2019 queue: each 10 ETH deposit lines its sender up for 150% back, and later deposits pay the head of the queue with send. A depositor whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0x0f44ef14948994d9cae6a745bd46bf3122e60ac1#code) queues each depositor and pays the queue head with an unchecked send in a later depositor's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x0f44ef14948994d9cae6a745bd46bf3122e60ac1#code) holds 3 ETH; deposit 37 of 62 is next and owed 15 ETH.

## Reviewer notes

### Mechanism

The fallback calls makeDeposit (lines 157-183), which takes exactly 10 ETH, queues msg.sender for 150% of it (line 164), pays the owner 10% (line 175), and when the balance covers the head's payout marks it paid and sends it (lines 178-179) without checking the result, then advances currentPaymentIndex (line 181). A send to an account whose code needs more than 2,300 gas fails, the depositor's transaction succeeds, and the head is passed over for good with its ETH left in the contract. At the block: 62 deposits, currentPaymentIndex 37, deposit 37 by 0x2ebe432b (no code) owed 15 ETH, balance 3 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner only receives 10% of each deposit and can transfer ownership.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
