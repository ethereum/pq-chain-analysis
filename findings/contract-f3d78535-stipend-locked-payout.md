---
id: contract-f3d78535-stipend-locked-payout
format: 2
title: 'A 2017 queue pays participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay the queue head by unchecked send; a coded participant is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf3d7853501e9029a3793bef374eaba55e9871932"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf3d7853501e9029a3793bef374eaba55e9871932#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x28cd36b7b86b3d6a8d53f0332fc3563489aee858"
value:
  usd: 24
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; the queue can''t be edited.'
evidence_level: bytecode
checks:
- id: fn-e97dcb62
  bytecode: '0xf3d7853501e9029a3793bef374eaba55e9871932'
  has: '0x63e97dcb62'
  says: 'enter()'
  for: [what, evidence-1, justification]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b73d56071c1e932ca4d4171f731d0ed077aab5dfa9f31611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000b1a2bc2ec5000073f3d7853501e9029a3793bef374eaba55e98719325af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000b1a2bc2ec5000073f3d7853501e9029a3793bef374eaba55e98719325af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000b1a2bc2ec5000073f3d7853501e9029a3793bef374eaba55e98719325af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000b1a2bc2ec5000073f3d7853501e9029a3793bef374eaba55e98719325af161200052611fe05173d56071c1e932ca4d4171f731d0ed077aab5dfa9f3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000015181ff25a98000'
  says: 'four new entries pay the second in line 0.095 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b73d56071c1e932ca4d4171f731d0ed077aab5dfa9f31611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000b1a2bc2ec5000073f3d7853501e9029a3793bef374eaba55e98719325af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000b1a2bc2ec5000073f3d7853501e9029a3793bef374eaba55e98719325af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000b1a2bc2ec5000073f3d7853501e9029a3793bef374eaba55e98719325af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000b1a2bc2ec5000073f3d7853501e9029a3793bef374eaba55e98719325af161200052611fe05173d56071c1e932ca4d4171f731d0ed077aab5dfa9f3103612020526040612000f3'
    '0xd56071c1e932ca4d4171f731d0ed077aab5dfa9f':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: head-now
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b7307940d682e51fe3f01b2236d18aae7fae021a7e131611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000b1a2bc2ec5000073f3d7853501e9029a3793bef374eaba55e98719325af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000b1a2bc2ec5000073f3d7853501e9029a3793bef374eaba55e98719325af161200052611fe0517307940d682e51fe3f01b2236d18aae7fae021a7e13103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'two new entries bring the head nothing: its send fails with today''s code'
  for: [notes]
- id: head-clear
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b7307940d682e51fe3f01b2236d18aae7fae021a7e131611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000b1a2bc2ec5000073f3d7853501e9029a3793bef374eaba55e98719325af1612000527fe97dcb6200000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000b1a2bc2ec5000073f3d7853501e9029a3793bef374eaba55e98719325af161200052611fe0517307940d682e51fe3f01b2236d18aae7fae021a7e13103612020526040612000f3'
    '0x07940d682e51fe3f01b2236d18aae7fae021a7e1':
      code: '0x'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000015181ff25a98000'
  says: 'the same two entries pay the head 0.095 ETH if its delegation is removed'
  for: [notes]
- id: head-code
  code: '0x07940d682e51fe3f01b2236d18aae7fae021a7e1'
  is: delegation
  says: 'the head of the queue has an EIP-7702 delegation'
  for: [notes]
- id: payee-code
  code: '0xd56071c1e932ca4d4171f731d0ed077aab5dfa9f'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: count
  storage: '0xf3d7853501e9029a3793bef374eaba55e9871932'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000000b'
  says: 'eleven entries are stored'
  for: [notes]
- id: index
  storage: '0xf3d7853501e9029a3793bef374eaba55e9871932'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000006'
  says: 'entry 6 is next'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf3d7853501e9029a3793bef374eaba55e9871932']
  is: 16000000000000000
  says: 'the contract holds 0.016 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a631-5b89-72d1-9867-e512c78ced02, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: push-coded: a later entry skips the coded head and succeeds; collectFees pays the owner only the fee tally, so a skipped payout stays"
  claims: "9033a5b72d03766384a30108c07ed7c9fbe37d8db7dde66d2615f102b81dfcd9"
related: []
---

## What happens

This 2017 queue lines each entrant up for 1.9 times its entry and pays the head with send when later entries bring the money. A participant whose account has code that can't take the 2,300-gas stipend is passed over, and its payout stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0xf3d7853501e9029a3793bef374eaba55e9871932#code) queues each entrant and pays the queue head with an unchecked send in a later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xf3d7853501e9029a3793bef374eaba55e9871932#code) holds 0.016 ETH and five waiting entries. With four new entries, 0xd56071c1, which has no code, would be paid 0.095 ETH.

## Reviewer notes

### Mechanism

enter() (0xe97dcb62) takes 0.02 to 0.05 ETH, stores msg.sender and the amount and, once the pool covers the head's 1.9-fold payout, pays it with a CALL that carries the 2,300-gas stipend. A failure is ignored: the payout leaves the pool's count and the index moves on.

At the block: balance 0.016 ETH, 11 entries, index 6. Waiting: 0x07940d68, 0xd56071c1 (twice), 0xa24c96d1 and 0xd56071c1 again, 0.05 ETH each. 0x07940d68 has an EIP-7702 delegation. With two new entries of 0.05 ETH its payout fails as the account is today, and arrives when the delegation is removed in the simulation. That one already fails, so the entry rests on the ones behind it: with four new entries, 0xd56071c1 (no code) is paid next.

Dormant since March 2017; entry is open to anyone.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim by the participant: none in the decompiled code.
- Ruled out: an owner rescue: collectFees takes only the collected fees.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes: its queue is still open.
- 2026-12-24: #5021: confirmed by a second reader: the payout path, its sender and what a refusal leaves read again; every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 3 accounts are owed or hold value; at 26,699,774, 1 has an EIP-7702 delegation: 0x07940d682e51fe3f01b2236d18aae7fae021a7e1.
