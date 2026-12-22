---
id: contract-3ae8b3ae-stipend-locked-payout
format: 2
title: 'Doubler pays queued participants only by sends the next entrant triggers'
status: candidate
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xbdee88814d925fa25e70c8f06093033701dd1e45"
value:
  usd: 5848
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; the owner can only take fees.'
evidence_level: bytecode
checks:
- id: enter
  selector: '0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e'
  fn: payoutIdx()(uint256)
  is: 4
  says: 'participant 4 is next in line'
  for: [evidence-2, notes]
- id: head
  call: '0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e'
  fn: participants(uint256)(address,uint256)
  args: [4]
  is: ['0xbc3cddc867a4e0bd357ceaebfb272620b1777070', 1000000000000000000]
  says: 'participant 4 deposited 1 ETH, so it is paid once the pool passes 2 ETH'
  for: [evidence-2, notes]
- id: pool
  call: '0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e'
  fn: balance()(uint256)
  is: 100000000000000000
  says: 'the pool counter is 0.1 ETH'
  for: [evidence-2, whose, notes]
- id: fees-now
  call: '0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e'
  fn: collectedFees()(uint256)
  is: 1810000000000000000
  says: '1.81 ETH of fees wait for the owner'
  for: [whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e']
  is: 3900000000000000000
  says: 'the contract holds 3.9 ETH'
  for: [evidence-2, whose, notes]
- id: head-code
  code: '0xbc3cddc867a4e0bd357ceaebfb272620b1777070'
  is: delegation
  says: 'participant 4''s account has an EIP-7702 delegation at the block'
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-fd2487cc-stipend-locked-payout
---

## What happens

Doubler is a 2016 queue: each entry of 1 ETH or more lines its sender up for 1.8 times its deposit, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x3ae8b3ae07cb09f4ca2b6250eec03d016017755e#code) holds 3.9 ETH; participant 4 is next and deposited 1 ETH, so about 1.9 ETH of new entries must come first.

## Reviewer notes

### Mechanism

The same runtime code as 0xfd2487cc0e5dce97f08be1bc8ef1dce8d5988b4d, whose card is confirmed. Etherscan's verified source: enter (lines 29-60), also reached by the fallback, queues msg.sender with its deposit (lines 36-39), and when balance exceeds twice the head's deposit (line 53) sends the head 1.8 times its deposit (line 55) without checking the result, then reduces balance and advances payoutIdx (lines 57-58). A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. The owner's collectFees (lines 62-67) pays only collectedFees.

At the block: payoutIdx 4 of 9 participants, pool counter 0.1 ETH, 1.81 ETH of fees for the owner. The other 1.99 ETH held is in no counter, so the balance is mixed. Participant 4 (0xbc3cddc8) deposited 1 ETH and already has an EIP-7702 delegation; a simulated transfer with 2,300 gas to it succeeds.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: collectFees and setOwner are the only owner functions.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40: it runs the code of contract-fd2487cc.
