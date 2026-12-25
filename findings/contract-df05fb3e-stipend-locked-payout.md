---
id: contract-df05fb3e-stipend-locked-payout
format: 2
title: 'Doubler queue pays participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xdf05fb3eab68898ec07cadba5849c30fafe9b113"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdf05fb3eab68898ec07cadba5849c30fafe9b113#code
  proxy_of:
  copies: 5
  family: '0x5800ad62daeec286ed87fdc90a35b07a45858efacac29ecff30968b27e5d77d1'
  upgradeable: "no"
  admin: "0x55eaf253f6cbf6b7bcbc18942acc41006a3a0cc3"
value:
  usd: 445
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves its ETH.'
evidence_level: bytecode
checks:
- id: entry
  selector: '0xdf05fb3eab68898ec07cadba5849c30fafe9b113'
  fn: enter()
  says: 'the code has enter(), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7355eaf253f6cbf6b7bcbc18942acc41006a3a0cc331611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073df05fb3eab68898ec07cadba5849c30fafe9b1135af161200052611fe0517355eaf253f6cbf6b7bcbc18942acc41006a3a0cc33103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000c7d713b49da0000'
  says: 'a third party''s 1 ETH entry pays the next in line 0.9 ETH, for this entry and others of its own'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7355eaf253f6cbf6b7bcbc18942acc41006a3a0cc331611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000000de0b6b3a764000073df05fb3eab68898ec07cadba5849c30fafe9b1135af161200052611fe0517355eaf253f6cbf6b7bcbc18942acc41006a3a0cc33103612020526040612000f3'
    '0x55eaf253f6cbf6b7bcbc18942acc41006a3a0cc3':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: count
  storage: '0xdf05fb3eab68898ec07cadba5849c30fafe9b113'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000000a'
  says: '10 entries have been made'
  for: [evidence-2, notes]
- id: idx
  storage: '0xdf05fb3eab68898ec07cadba5849c30fafe9b113'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000006'
  says: 'entry 6, counted from 0, is next in line'
  for: [evidence-2, notes]
- id: pot
  storage: '0xdf05fb3eab68898ec07cadba5849c30fafe9b113'
  slot: '0x3'
  is: '0x000000000000000000000000000000000000000000000000041f27ed2a4a8000'
  says: 'the pot for payouts'
  for: [evidence-2, notes]
- id: head
  call: '0xdf05fb3eab68898ec07cadba5849c30fafe9b113'
  fn: participants(uint256)(address,uint256)
  args: [6]
  is: ['0x55eaf253f6cbf6b7bcbc18942acc41006a3a0cc3', 200000000000000000]
  says: 'entry 6 is 0x55eaf253, 0.2 ETH'
  for: [evidence-2, notes]
- id: head-code
  code: '0x55eaf253f6cbf6b7bcbc18942acc41006a3a0cc3'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xdf05fb3eab68898ec07cadba5849c30fafe9b113']
  is: 297000000000000000
  says: 'the contract holds 0.297 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enter() pays the queue head by a 2,300-gas CALL whose result is popped, lowering the pot and advancing; checks pass at block 26,660,000."
  claims: "0bb0f2b0b8220f127c41204f45cf92d5b2bff4e5d93f0e2c66739b5ef026cd86"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "c6851bc214f4637eb67a83dc6948cca6b286928011890ced39b84059efa56d28"
related: []
---

## What happens

This contract is a queue: each entry lines its sender up for 1.8 times what it paid, and later entries pay the head of the queue with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xdf05fb3eab68898ec07cadba5849c30fafe9b113#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xdf05fb3eab68898ec07cadba5849c30fafe9b113#code) holds 0.297 ETH; 4 of 10 entries still wait, and the next one put in 0.2 ETH, so a new entry must come first.

## Reviewer notes

### Mechanism

Read from the runtime code: enter() (also the fallback) stores the caller and the amount in the array at slot 0 and, once the pot (slot 3) exceeds twice the head's entry, pays the head by a CALL that carries only the 2,300-gas stipend, whose result is popped; the pot is lowered and payoutIdx (slot 1) advances either way. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the payout stays in the contract.

At the block: 10 entries, payoutIdx 6; the next is 0x55eaf253 (no code), 0.2 ETH in; it is also the owner. Pot 0.297 ETH, balance 0.297 ETH. A 1 ETH entry pays this entry and more behind it, 0.9 ETH to the same account. Entry is open to anyone.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. The offsets are of the runtime code, read from its disassembly.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: the owner can only take collected fees and change the owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
