---
id: doubler-c1824278-stipend-locked-payout
format: 2
title: 'Doubler pays queued participants only by sends the next entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc1824278b767d9efb304c63128b1a92babc3fa4b"
  name: "Doubler"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc1824278b767d9efb304c63128b1a92babc3fa4b#code
  proxy_of:
  copies: 4
  family: "0x6a418f2ae93295f3126c2fd64166397b9b33bf2512e62e092849cd055128544d"
  upgradeable: "no"
  admin: "0x4f691fb14282fd40517511b47d33fed39dbd6a69"
value:
  usd: 41983
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; the owner can only take fees.'
evidence_level: source
checks:
- id: queue
  source: '0xc1824278b767d9efb304c63128b1a92babc3fa4b'
  file: Doubler.sol
  line: 34
  has: 'participants[idx].etherAddress = msg.sender;'
  says: 'each entry of 1 ETH or more queues its sender'
  for: [what, evidence-1, whose]
- id: due
  source: '0xc1824278b767d9efb304c63128b1a92babc3fa4b'
  file: Doubler.sol
  line: 45
  has: 'if (balance > participants[payoutIdx].amount * 2) {'
  says: 'an entry pays the queue head once the pool covers twice its deposit'
  for: [what, evidence-1, evidence-2]
- id: push
  source: '0xc1824278b767d9efb304c63128b1a92babc3fa4b'
  file: Doubler.sol
  line: 47
  has: 'participants[payoutIdx].etherAddress.send(transactionAmount);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: advance
  source: '0xc1824278b767d9efb304c63128b1a92babc3fa4b'
  file: Doubler.sol
  lines: [49, 50]
  has: 'balance -= participants[payoutIdx].amount * 2;'
  says: 'the pool and the queue move on either way'
  for: [what, justification]
- id: fees
  source: '0xc1824278b767d9efb304c63128b1a92babc3fa4b'
  file: Doubler.sol
  lines: [54, 59]
  has: 'function collectFees() onlyowner {'
  says: 'the owner can take only collectedFees'
  for: [action, notes]
- id: idx
  call: '0xc1824278b767d9efb304c63128b1a92babc3fa4b'
  fn: payoutIdx()(uint256)
  is: 3
  says: 'participant 3 is next in line'
  for: [evidence-2, notes]
- id: pool
  call: '0xc1824278b767d9efb304c63128b1a92babc3fa4b'
  fn: balance()(uint256)
  is: 31000000000000000000
  says: 'the pool counter is 31 ETH, above twice the head''s deposit'
  for: [evidence-2, notes]
- id: head
  call: '0xc1824278b767d9efb304c63128b1a92babc3fa4b'
  fn: participants(uint256)(address,uint256)
  args: [3]
  is: ['0x87ccf5f3ffc82577560d8746c8fc29d858d8586b', 1000000000000000000]
  says: 'participant 3 is 0x87ccf5f3 with a 1 ETH deposit'
  for: [evidence-2, notes]
- id: next
  call: '0xc1824278b767d9efb304c63128b1a92babc3fa4b'
  fn: participants(uint256)(address,uint256)
  args: [4]
  is: ['0x4ce0d80d863854b8b6a97afed83b7979a7a37aae', 30000000000000000000]
  says: 'participant 4 deposited 30 ETH'
  for: [whose, notes]
- id: head-code
  code: '0x87ccf5f3ffc82577560d8746c8fc29d858d8586b'
  is: empty
  says: 'participant 3''s account has no code at the block'
  for: [notes]
- id: fees-now
  call: '0xc1824278b767d9efb304c63128b1a92babc3fa4b'
  fn: collectedFees()(uint256)
  is: 0
  says: 'no fees are left for the owner'
  for: [whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc1824278b767d9efb304c63128b1a92babc3fa4b']
  is: 28000000000000000000
  says: 'the contract holds 28 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: enter() queues the sender and pays the head by unchecked send in the next entrant's transaction; no withdraw, collectedFees 0; head 0x87ccf5f3 no code; 28 ETH held."
  claims: "dd18b7676a2e97ddcceee3288bc382f17236b20c99f71f6ddb3c6a7c88774e0e"
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies set to the in-use list (accounts on this code holding ETH or called in the 90 days to block 26,660,000); the other claims are unchanged and all checks pass."
  claims: "61a738d73eb6c3c7a25789a5dbffcae5a4a67d59dfcd9e628eb41ccc5610c526"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "c1afad051be5564f5a2b265e6b6b87df98fe1a62050b72251d2bc497fd6d22bc"
related: []
---

## What happens

Doubler is a 2016 queue: each entry of 1 ETH or more lines its sender up for 1.8 times its deposit, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xc1824278b767d9efb304c63128b1a92babc3fa4b#code) queues each entrant and pays the queue head with an unchecked send in the next entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xc1824278b767d9efb304c63128b1a92babc3fa4b#code) holds 28 ETH; participant 3 is next and its payout is already covered, so the next entry of 1 ETH pays it.

## Reviewer notes

### Mechanism

enter (lines 26-52), also reached by the fallback, queues msg.sender with its deposit (line 34), adds the entry to balance less a 10% fee, and when balance exceeds twice the head's deposit (line 45) sends the head 1.8 times its deposit (line 47) without checking the result, then reduces balance and advances payoutIdx (lines 49-50). A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. The owner's collectFees (lines 54-59) pays only collectedFees, which is 0. At the block: payoutIdx 3, pool counter 31 ETH, participant 3 (0x87ccf5f3, no code) is owed 1.8 ETH, participant 4 deposited 30 ETH; the 28 ETH held is the waiting participants' deposits.

### Checks

- Header facts: this address alone, at block 26,660,000; 3 addresses run this code.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: collectFees and setOwner are the only owner functions.
- Copies (#4356): 3 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 1, was the card's own address.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-22: copies 1 -> 3, the in-use accounts, with their list (#4356, skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43).
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
