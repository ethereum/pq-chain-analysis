---
id: contract-fd2487cc-stipend-locked-payout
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
  address: "0xfd2487cc0e5dce97f08be1bc8ef1dce8d5988b4d"
  name: Doubler
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfd2487cc0e5dce97f08be1bc8ef1dce8d5988b4d#code
  proxy_of:
  copies: 3
  family: '0xbfe1b9a62af4eac520cced50443da2264dc94f7c11641f68eac46f2651d8b4cd'
  upgradeable: "no"
  admin: "0x45ab6108cc41c20f416a98615aa8c349f02a275b"
value:
  usd: 48634
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; the owner can only take fees.'
evidence_level: bytecode
checks:
- id: idx
  call: '0xfd2487cc0e5dce97f08be1bc8ef1dce8d5988b4d'
  fn: payoutIdx()(uint256)
  is: 118
  says: 'participant 118 is next in line'
  for: [evidence-2, notes]
- id: pool
  call: '0xfd2487cc0e5dce97f08be1bc8ef1dce8d5988b4d'
  fn: balance()(uint256)
  is: 27861700000000000000
  says: 'the pool counter is 27.8617 ETH'
  for: [evidence-2, whose, notes]
- id: head
  call: '0xfd2487cc0e5dce97f08be1bc8ef1dce8d5988b4d'
  fn: participants(uint256)(address,uint256)
  args: [118]
  is: ['0xddac6bf4bbdd7d597d9c686d0695593bedccc7fa', 30000000000000000000]
  says: 'participant 118 deposited 30 ETH, so it is paid once the pool passes 60 ETH'
  for: [evidence-2, notes]
- id: head-code
  code: '0xddac6bf4bbdd7d597d9c686d0695593bedccc7fa'
  is: empty
  says: 'that participant''s account has no code at the block'
  for: [notes]
- id: fees-now
  call: '0xfd2487cc0e5dce97f08be1bc8ef1dce8d5988b4d'
  fn: collectedFees()(uint256)
  is: 0
  says: 'no fees are left for the owner'
  for: [whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xfd2487cc0e5dce97f08be1bc8ef1dce8d5988b4d']
  is: 32435530000000000000
  says: 'the contract holds 32.43553 ETH'
  for: [evidence-2, whose, notes]
- id: enter
  selector: '0xfd2487cc0e5dce97f08be1bc8ef1dce8d5988b4d'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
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
  note: "tools/verify_card.py, another model, from --prepare: enter() queues and pays the head by unchecked send in a later entrant's transaction; no withdraw, collectedFees 0; head 0xddac6bf4 no code; 32.44 ETH held."
  claims: "7fa64fcd7649becb6cd46ec1fd8718a3ae691ce343b920786d6760626713b237"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "60b1c74788ba45daa98dfd9b782809f4aa7ea5f1eaf3acf849d0eeb66631d518"
related: []
---

## What happens

Doubler is a 2016 queue: each entry of 1 ETH or more lines its sender up for 1.8 times its deposit, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xfd2487cc0e5dce97f08be1bc8ef1dce8d5988b4d#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xfd2487cc0e5dce97f08be1bc8ef1dce8d5988b4d#code) holds 32.4 ETH; participant 118 is next and deposited 30 ETH, so about 32 ETH of new entries must come first.

## Reviewer notes

### Mechanism

Etherscan's verified source: enter (lines 29-60), also reached by the fallback, queues msg.sender with its deposit (line 38), and when balance exceeds twice the head's deposit (line 53) sends the head 1.8 times its deposit (line 55) without checking the result, then reduces balance and advances payoutIdx (lines 57-58). A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. The owner's collectFees (lines 62-67) pays only collectedFees, which is 0. At the block: payoutIdx 118, pool counter 27.86 ETH, participant 118 (0xddac6bf4, no code) deposited 30 ETH; the 32.44 ETH held is the waiting participants' deposits.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: collectFees and setOwner are the only owner functions.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
