---
id: fromresponsibleinvestors-bb4f286f-stipend-locked-payout
format: 2
title: 'FromResponsibleInvestors pays queued depositors only by sends anyone triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone runs distribute and loses nothing if a send fails; a coded depositor is skipped for good, with no owner left.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xbb4f286f88881afff196f8170105ad91b6217e0b"
  name: "FromResponsibleInvestors"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbb4f286f88881afff196f8170105ad91b6217e0b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 22062
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued depositor''s account free of code that can''t take 2,300 gas until it is paid; nobody can rescue a skipped payout.'
evidence_level: source
checks:
- id: queue
  source: '0xbb4f286f88881afff196f8170105ad91b6217e0b'
  file: FromResponsibleInvestors.sol
  line: 218
  has: 'Queue.push(Deposit({depositor:msg.sender, deposit:msg.value, expects:expect, paymentTime:0}));'
  says: 'each deposit queues its sender for 120% of it'
  for: [what, evidence-1, whose]
- id: distribute
  source: '0xbb4f286f88881afff196f8170105ad91b6217e0b'
  file: FromResponsibleInvestors.sol
  line: 232
  has: 'function distribute(uint maxIterations) public {'
  says: 'anyone may run the payouts'
  for: [what, evidence-1, justification]
- id: threshold
  source: '0xbb4f286f88881afff196f8170105ad91b6217e0b'
  file: FromResponsibleInvestors.sol
  line: 235
  has: 'require(money >= minBalanceForDistribution, "Not enough funds to pay");'
  says: 'payouts need the balance to reach minBalanceForDistribution'
  for: [evidence-2, notes]
- id: push-imported
  source: '0xbb4f286f88881afff196f8170105ad91b6217e0b'
  file: FromResponsibleInvestors.sol
  line: 247
  has: 'ImportedQueue[currentImportedReceiverIndex].depositor.send(toSend);'
  says: 'imported depositors are paid by send, result unchecked'
  for: [what, evidence-1, justification, action]
- id: advance-imported
  source: '0xbb4f286f88881afff196f8170105ad91b6217e0b'
  file: FromResponsibleInvestors.sol
  line: 248
  has: 'currentImportedReceiverIndex += 1;'
  says: 'the queue moves on whether or not the send went through'
  for: [what, justification]
- id: push-queue
  source: '0xbb4f286f88881afff196f8170105ad91b6217e0b'
  file: FromResponsibleInvestors.sol
  line: 256
  has: 'Queue[currentReceiverIndex].depositor.send(toSend);'
  says: 'new depositors are paid the same way'
  for: [what, evidence-1, justification]
- id: advance-queue
  source: '0xbb4f286f88881afff196f8170105ad91b6217e0b'
  file: FromResponsibleInvestors.sol
  line: 257
  has: 'currentReceiverIndex += 1;'
  says: 'and skipped the same way'
  for: [what, justification]
- id: renounce
  source: '0xbb4f286f88881afff196f8170105ad91b6217e0b'
  file: FromResponsibleInvestors.sol
  lines: [312, 315]
  has: 'function finishMigration() public onlyOwner {'
  says: 'finishing the migration renounces ownership'
  for: [notes]
- id: owner
  call: '0xbb4f286f88881afff196f8170105ad91b6217e0b'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'nobody owns the contract'
  for: [what, justification, notes]
- id: min
  call: '0xbb4f286f88881afff196f8170105ad91b6217e0b'
  fn: minBalanceForDistribution()(uint256)
  is: 24000000000000000000
  says: 'payouts need 24 ETH'
  for: [evidence-2, notes]
- id: dist-reverts
  call: '0xbb4f286f88881afff196f8170105ad91b6217e0b'
  fn: distribute(uint256)()
  args: [5]
  reverts_with: Not enough funds to pay
  says: 'distribute reverts at the block for lack of funds'
  for: [evidence-2, notes]
- id: imported
  call: '0xbb4f286f88881afff196f8170105ad91b6217e0b'
  fn: getImportedDepositsCount()(uint256)
  is: 664
  says: '664 imported depositors wait'
  for: [evidence-2, notes]
- id: waiting
  call: '0xbb4f286f88881afff196f8170105ad91b6217e0b'
  fn: getDepositsCount()(uint256)
  is: 31
  says: '31 new depositors wait'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xbb4f286f88881afff196f8170105ad91b6217e0b']
  is: 14713735477778097104
  says: 'the contract holds 14.713735477778097104 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: distribute pays queued depositors by unchecked send; ownership renounced, no withdraw; 695 depositors wait; 14.71 ETH held, distribute reopens at 24 ETH."
  claims: "0c36f5b6401a4b9b353d2b6fea4327cf7311975ccb3f3c62555707d309b161ca"
related: []
---

## What happens

FromResponsibleInvestors queues each deposit for 120% back and pays the queue with send when anyone calls distribute. A depositor whose account has code that can't take the 2,300-gas stipend is skipped and its payout stays here; ownership is renounced, so nobody can return it.

## Evidence

- [distribute](https://etherscan.io/address/0xbb4f286f88881afff196f8170105ad91b6217e0b#code) is public and pays the queued depositors with unchecked sends, moving past each one whether or not it was paid.
- [The contract](https://etherscan.io/address/0xbb4f286f88881afff196f8170105ad91b6217e0b#code) holds 14.71 ETH for 695 waiting depositors; distribute reverts until the balance reaches 24 ETH, so new deposits reopen it.

## Reviewer notes

### Mechanism

The fallback (lines 211-228) queues msg.sender with expects = 120% of the deposit (line 218) and sends 8% to the operator's fixed wallets. distribute(maxIterations) (lines 232-262) is public: once the balance reaches minBalanceForDistribution (line 235) it pays the imported queue (line 247) and the new queue (line 256) with send, ignoring the result, and advances each index anyway (lines 248, 257). A send to an account whose code needs more than 2,300 gas fails, the caller's transaction succeeds, the depositor is passed over for good, and its ETH stays with nothing recording it. finishMigration (lines 312-315) renounced ownership; there is no withdraw. At the block: owner is 0x0, minBalanceForDistribution is 24 ETH, the balance is 14.71 ETH, both indices are 0, and 664 imported and 31 new depositors wait. distribute reverts until about 9.3 ETH more arrives.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Ruled out: a holder's own path: there is no withdraw; a depositor can only call distribute itself, which pays the head of the queue, not necessarily itself.
- Ruled out: an owner rescue: ownership is renounced and FromMMM30Reload is closed (migrationFinished).

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 695 accounts are owed or hold value; no refused account is established at 26,699,774.
