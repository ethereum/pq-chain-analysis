---
id: contract-ab7689c7-stipend-locked-payout
format: 2
title: 'This queue pays its participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xab7689c7be6d9b5428d6bf4c536dc699fc919260"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xab7689c7be6d9b5428d6bf4c536dc699fc919260#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa5561b7cab0a24b7085b8b3e5ad5b58048065023"
value:
  usd: 4648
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
  selector: '0xab7689c7be6d9b5428d6bf4c536dc699fc919260'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7397f1b8d5e9e69c7c95a2d7f116061ce5fc85d68031611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000008ac7230489e8000073ab7689c7be6d9b5428d6bf4c536dc699fc9192605af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000008ac7230489e8000073ab7689c7be6d9b5428d6bf4c536dc699fc9192605af161200052611fe0517397f1b8d5e9e69c7c95a2d7f116061ce5fc85d6803103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000b893178898b20000'
  says: 'the second of two 10 ETH entries by a third party pays 0x97f1b8d5 13.3 ETH'
  for: [evidence-1, evidence-2, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7397f1b8d5e9e69c7c95a2d7f116061ce5fc85d68031611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000008ac7230489e8000073ab7689c7be6d9b5428d6bf4c536dc699fc9192605af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000008ac7230489e8000073ab7689c7be6d9b5428d6bf4c536dc699fc9192605af161200052611fe0517397f1b8d5e9e69c7c95a2d7f116061ce5fc85d6803103612020526040612000f3'
    '0x97f1b8d5e9e69c7c95a2d7f116061ce5fc85d680':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, evidence-2, justification, what, action]
- id: count
  storage: '0xab7689c7be6d9b5428d6bf4c536dc699fc919260'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: '3 participants have entered'
  for: [evidence-2, notes]
- id: idx
  storage: '0xab7689c7be6d9b5428d6bf4c536dc699fc919260'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: 'participant 2, counted from 0, is next in line'
  for: [evidence-2, notes]
- id: fees
  storage: '0xab7689c7be6d9b5428d6bf4c536dc699fc919260'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the owner''s fee counter is 0'
  for: [whose, notes]
- id: pot
  storage: '0xab7689c7be6d9b5428d6bf4c536dc699fc919260'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000002b05699353b60000'
  says: 'the payout counter is 3.1 ETH'
  for: [evidence-2, whose, notes]
- id: head
  storage: '0xab7689c7be6d9b5428d6bf4c536dc699fc919260'
  slot: '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e565'
  is: '0x00000000000000000000000097f1b8d5e9e69c7c95a2d7f116061ce5fc85d680'
  says: 'participant 2 is 0x97f1b8d5'
  for: [evidence-2, notes]
- id: head-code
  code: '0x97f1b8d5e9e69c7c95a2d7f116061ce5fc85d680'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xab7689c7be6d9b5428d6bf4c536dc699fc919260']
  is: 3100000000000000000
  says: 'the contract holds 3.1 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enter pays the queue head by an unchecked stipend-only send in a later entrant's call; push runs pay a plain head and nothing once it has storage-writing code; no withdraw or owner rescue"
  claims: "6201896a72e8acf59a9fe1a06fbbefc3fec58403653b4d4f07629fa31bc513b1"
related: []
---

## What happens

This 2016 queue takes entries of 10 ETH and lines each sender up for 13.3 ETH, which later entries pay with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xab7689c7be6d9b5428d6bf4c536dc699fc919260#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xab7689c7be6d9b5428d6bf4c536dc699fc919260#code) holds 3.1 ETH; one participant of 3 still waits, and two more entries bring its 13.3 ETH payout.

## Reviewer notes

### Mechanism

enter() (also the fallback) stores the caller in the array at slot 0. Once the payout counter (slot 3) covers 13.3 ETH it sends that to the head: a CALL at offset 0x33a with only the 2,300-gas stipend, whose result is popped. The counter is lowered and payoutIdx (slot 1) advances either way. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract.

At the block: 3 participants, payoutIdx 2, participant 2 (0x97f1b8d5, no code), payout counter and balance 3.1 ETH, no fees owed. Entry is open to anyone and nothing closes it.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. The offsets are of the runtime code, read from its disassembly.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: the owner can only take collected fees and change the owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4410: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
