---
id: contract-a7481af3-stipend-locked-payout
format: 2
title: 'This contract pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa7481af3bbc9d902c02f58204c5683052de53330"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa7481af3bbc9d902c02f58204c5683052de53330#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3a5625c02051f7d2af4573029b231bd0e926bdb9"
value:
  usd: 2624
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
  selector: '0xa7481af3bbc9d902c02f58204c5683052de53330'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x733a5625c02051f7d2af4573029b231bd0e926bdb931611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000008ac7230489e8000073a7481af3bbc9d902c02f58204c5683052de533305af161200052611fe051733a5625c02051f7d2af4573029b231bd0e926bdb93103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000029367ba8e95783de'
  says: 'a third party''s 10 ETH entry pays 0x3a5625c0 2.9697 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x733a5625c02051f7d2af4573029b231bd0e926bdb931611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000008ac7230489e8000073a7481af3bbc9d902c02f58204c5683052de533305af161200052611fe051733a5625c02051f7d2af4573029b231bd0e926bdb93103612020526040612000f3'
    '0x3a5625c02051f7d2af4573029b231bd0e926bdb9':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: count
  storage: '0xa7481af3bbc9d902c02f58204c5683052de53330'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: '3 participants have entered'
  for: [evidence-2, notes]
- id: idx
  storage: '0xa7481af3bbc9d902c02f58204c5683052de53330'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'participant 0, counted from 0, is next in line'
  for: [evidence-2, notes]
- id: fees
  storage: '0xa7481af3bbc9d902c02f58204c5683052de53330'
  slot: '0x2'
  is: '0x000000000000000000000000000000000000000000000000007c585087238000'
  says: 'the owner''s fee counter is 0.035 ETH'
  for: [whose, notes]
- id: pot
  storage: '0xa7481af3bbc9d902c02f58204c5683052de53330'
  slot: '0x3'
  is: '0x00000000000000000000000000000000000000000000000018493fba64ef0000'
  says: 'the payout counter is 1.75 ETH'
  for: [evidence-2, whose, notes]
- id: head
  storage: '0xa7481af3bbc9d902c02f58204c5683052de53330'
  slot: '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563'
  is: '0x0000000000000000000000003a5625c02051f7d2af4573029b231bd0e926bdb9'
  says: 'participant 0 is 0x3a5625c0'
  for: [evidence-2, notes]
- id: head-paid
  storage: '0xa7481af3bbc9d902c02f58204c5683052de53330'
  slot: '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564'
  is: '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: 'it entered 1 ETH'
  for: [evidence-2, notes]
- id: head-code
  code: '0x3a5625c02051f7d2af4573029b231bd0e926bdb9'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xa7481af3bbc9d902c02f58204c5683052de53330']
  is: 1750000000000000000
  says: 'the contract holds 1.75 ETH'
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
  claims: "2046b67eee3f8fadf48d5189037befccc4ec4a1448bab614abd7b8830bebe77f"
related: []
---

## What happens

This contract is a 2016 queue: each entry lines its sender up for 2.97 times what it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xa7481af3bbc9d902c02f58204c5683052de53330#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xa7481af3bbc9d902c02f58204c5683052de53330#code) holds 1.75 ETH; 3 of 3 participants still wait, and the next one entered 1 ETH.

## Reviewer notes

### Mechanism

enter() (also the fallback) stores the caller and the amount in the array at slot 0. While the payout counter (slot 3) covers 2.97 times the head's entry it sends the head 2.97 times its entry: a CALL at offset 0x404 with only the 2,300-gas stipend, whose result is popped. The counter is lowered and payoutIdx (slot 1) advances either way. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the head is passed over for good with its ETH left in the contract.

At the block: 3 participants, payoutIdx 0, participant 0 (0x3a5625c0, no code) entered 1 ETH, payout counter 1.75 ETH, fee counter 0.035 ETH, balance 1.75 ETH. Entry is open to anyone and nothing closes it.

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
- 2026-12-24: #5097: at 26,690,000, 3 accounts are owed or hold value; no refused account is established at 26,699,774.
