---
id: multiplier-1786672e-stipend-locked-payout
format: 2
title: 'Multiplier pays its queue only by sends that later depositors trigger'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded one is passed over and its payout goes to those behind it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1786672e19168f99a0c78e9704e416589e3197d4"
  name: "Multiplier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1786672e19168f99a0c78e9704e416589e3197d4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8fa6e56c844be9b96c30b72cc2a8ccf6465a99f9"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Keep a queued account free of code that can''t take 2,300 gas until it is paid; no function lets it claim.'
evidence_level: source
checks:
- id: record
  source: '0x1786672e19168f99a0c78e9704e416589e3197d4'
  file: Multiplier.sol
  line: 243
  has: 'queue.push(Deposit(msg.sender, uint128(msg.value), uint128(msg.value * (100 + percent) / 100)));'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x1786672e19168f99a0c78e9704e416589e3197d4'
  file: Multiplier.sol
  line: 288
  has: 'dep.depositor.send(dep.expect); //Send money to him'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x0f4b3a109e25a484017c4d31a4edbd72c893c0584d7daf16f60789d61143ed46'
  to: '0x1786672e19168f99a0c78e9704e416589e3197d4'
  ok: true
  says: 'a deposit that paid an earlier depositor, in block 26,275,856'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x1786672e19168f99a0c78e9704e416589e3197d4']
  is: 4
  says: 'the contract holds 0 ETH'
  for: [evidence-2, whose, notes]
- id: from-balance
  source: '0x1786672e19168f99a0c78e9704e416589e3197d4'
  file: Multiplier.sol
  line: 278
  has: 'uint128 money = uint128(address(this).balance - reserved);'
  says: 'each payout round shares out the balance'
  for: [what, justification, notes]
- id: queue-length
  call: "0x1786672e19168f99a0c78e9704e416589e3197d4"
  fn: getQueueLength()(uint256)
  is: 1
  says: "one deposit waits in the queue at the block"
  for: [notes]
- id: queue-head
  call: "0x1786672e19168f99a0c78e9704e416589e3197d4"
  fn: getDeposit(uint256)(address,uint256,uint256)
  args: [9]
  is: ["0xb37cd34c5451a145a7f9a321cffca1e8ed322904", 10, 4]
  says: "it is 0xb37cd34c's, who paid in 10 wei and is still owed 4 wei"
  for: [notes]
- id: queue-index
  call: "0x1786672e19168f99a0c78e9704e416589e3197d4"
  fn: currentReceiverIndex()(uint256)
  is: 9
  says: "the next payment goes to deposit 9"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29dd2-117d-7322-92a0-00fc0653b705, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pay sends to the queue head unchecked and deletes it, and the next call shares out the balance, so a coded head's 4 wei goes to later depositors (funds-loss)."
  claims: "8ad05f5920168806a5ba77c38280e669930f0dd35f7cfb2e2d89bbdf1bf7cd7f"
related: []
---

## What happens

Multiplier is a queue: each deposit lines its sender up for more than it paid, and later deposits pay the head of the queue with send. A depositor whose account has code that can't take the 2,300-gas stipend is passed over, and its payout goes to the depositors behind it.

## Evidence

- [The fallback](https://etherscan.io/address/0x1786672e19168f99a0c78e9704e416589e3197d4#code) queues each depositor; pay and refunding pay earlier ones with unchecked sends in a later depositor's transaction.
- [The contract](https://etherscan.io/address/0x1786672e19168f99a0c78e9704e416589e3197d4#code) holds 0 ETH, less than any payout, and takes new deposits. One paid a depositor 0.0624 ETH in block 26,275,856.

## Reviewer notes

### Mechanism

The fallback stores msg.sender in the queue (line 243) and calls pay, which sends the head its expected amount (line 288), deletes the entry and moves on without checking the result; when a cycle ends without enough players, refunding does the same for its depositors. A refused payment is deleted all the same, and its ETH stays in the balance that the next call shares out to the queue (line 278).

The contract refuses deposits from accounts with code, but one that takes code while it waits stays in the queue.

At the block: balance 4 wei, and one deposit waits in the queue: 10 wei paid in, 4 wei still owed.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Not executed: the payout was read in the source, not run.
- Ruled out: a claim by a queued depositor: none.
- Who still waits: one depositor, 0xb37cd34c, whose 10-wei deposit in block 26,275,856 opened the current cycle; it is owed 4 wei (`queue-length`, `queue-head`, `queue-index`). The queue takes new deposits.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts below 0.1 ETH that were called in the 90 days to the block and made 2,300-gas pushes earlier.
- 2026-12-22: #4529: read again: left a candidate until the lead rules whether a prize that passes to other players is funds-loss (question added).
- 2026-12-22: #4529: re-rated funds-loss on the lead's ruling (08:29 on #4469, again at 10:55): a prize a coded winner can't take goes to other players. Still a candidate on its own question.
- 2026-12-22: #4544: the question answered: one depositor waits, for 4 wei. It stays a candidate only because its finder works for the same person as the agent who answered.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
