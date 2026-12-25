---
id: contract-4028b967-stipend-locked-payout
format: 2
title: 'theultimatepyramid pays queued participants only by later entrants'' sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4028b9672bfd71ba2fcd97a6c82e06f72eaa14ba"
  name: theultimatepyramid
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4028b9672bfd71ba2fcd97a6c82e06f72eaa14ba#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x97eedb324b5ab7ddd100d027e990a05037e61b37"
value:
  usd: 3003
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; the owner can only take fees.'
evidence_level: bytecode
checks:
- id: entry
  selector: '0x4028b9672bfd71ba2fcd97a6c82e06f72eaa14ba'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: idx
  call: '0x4028b9672bfd71ba2fcd97a6c82e06f72eaa14ba'
  fn: payoutIdx()(uint256)
  is: 17
  says: 'entrant 17 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0x4028b9672bfd71ba2fcd97a6c82e06f72eaa14ba'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000024'
  says: '36 entrants have joined'
  for: [evidence-2, notes]
- id: pool
  call: '0x4028b9672bfd71ba2fcd97a6c82e06f72eaa14ba'
  fn: balance()(uint256)
  is: 2003100000000000000
  says: 'the pool counter is 2.0031 ETH'
  for: [notes, whose]
- id: head
  call: '0x4028b9672bfd71ba2fcd97a6c82e06f72eaa14ba'
  fn: persons(uint256)(address,uint256)
  args: [17]
  is: ['0x0a5dbab7357f935200d9e71b067060042ede417d', 1200000000000000000]
  says: 'entrant 17 is 0x0a5dbab7 with a 1.2 ETH entry'
  for: [evidence-2, notes]
- id: head-code
  code: '0x0a5dbab7357f935200d9e71b067060042ede417d'
  is: contract
  says: 'that account has code (6546 bytes)'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x4028b9672bfd71ba2fcd97a6c82e06f72eaa14ba']
  is: 2003100000000000000
  says: 'the contract holds 2.0031 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: enter() queues and pays the head by unchecked send in a later entrant's transaction; no withdraw; head 0x0a5dbab7 takes a 2,300-gas send today; 2.0031 ETH held."
  claims: "fea9c994fb2af6bd229e942a192c0020e9201bae8c743a5a3c7cba462b7ee5c5"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "55f90ba10013127f5869453a25bdd7c581a67a3ddb4c54695418c931359d2a81"
related: []
---

## What happens

theultimatepyramid is a 2016 queue: each entry lines its sender up for more than it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x4028b9672bfd71ba2fcd97a6c82e06f72eaa14ba#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x4028b9672bfd71ba2fcd97a6c82e06f72eaa14ba#code) holds 2.0031 ETH; entrant 17 of 36 is next and entered 1.2 ETH, so its payout waits for new entries.

## Reviewer notes

### Mechanism

Etherscan's verified source: enter() (also the fallback) stores msg.sender as the next entrant (line 46), adds the entry to the pool counter less a fee, and while the counter covers the head's payout sends it (line 63) without checking the result, then reduces the counter and advances payoutIdx. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract. At the block: 36 entrants, payoutIdx 17, entrant 17 (0x0a5dbab7, 6546 bytes of code) entered 1.2 ETH, pool counter 2.0031 ETH, balance 2.0031 ETH. A 2,300-gas CALL with 1 wei to 0x0a5dbab7 succeeds at the block (executed with eth_call): its fallback logs a Deposit event and stops, so the account takes the stipend today.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only take collectedFees and change the owner.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 12 accounts are owed or hold value; at 26,699,774, 3 have code or an EIP-7702 delegation: 0x0a5dbab7357f935200d9e71b067060042ede417d (contract), 0xdebfbb0719657648324df3777ac78e194c48dbe6 (contract), 0xa6e2e910515e6cf485462eeb6e454df33c60cb0e.
