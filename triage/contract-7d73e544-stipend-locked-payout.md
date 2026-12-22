---
id: contract-7d73e544-stipend-locked-payout
format: 2
title: 'Auction refunds bidders only by a send its manager makes'
status: candidate
severity: INFORMATIONAL
justification: 'Only the manager refunds and pays bidders; a coded bidder''s payment fails, and it can''t claim it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 989
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a bidder''s account free of code that can''t take 2,300 gas until it is refunded; no function lets it claim.'
evidence_level: bytecode
checks:
- id: fn-876d9940
  bytecode: '0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb'
  has: '0x63876d9940'
  says: 'the manager''s refund function 0x876d9940'
  for: [what, evidence-1, justification]
- id: fn-3f0ebdcd
  bytecode: '0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb'
  has: '0x633f0ebdcd'
  says: 'the manager''s draw function 0x3f0ebdcd'
  for: [what, notes]
- id: fn-db2e21bc
  bytecode: '0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb'
  has: '0x63db2e21bc'
  says: 'the owner''s withdrawal 0xdb2e21bc'
  for: [notes]
- id: real
  tx: '0x5516f2597475654c756ea44edf7ed24c0d9b11cbdac6be3dc03c38880241a8d2'
  to: '0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb'
  ok: true
  says: 'the real payout, in block 6,467,452'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xb5288ce67780cb667b67dbf84af9e66bebb8ddd4'
  data: '0x00000000'
  from: '0xb5288ce67780cb667b67dbf84af9e66bebb8ddd4'
  at: 6467451
  override:
    '0xb5288ce67780cb667b67dbf84af9e66bebb8ddd4':
      code: '0x3415600657005b7350e6682a9195774b60b23262875068e69b967e4831611fe0527f876d994000000000000000000000000000000000000000000000000000000000610000527f0000000a00000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000000000000000000000737d73e5441ea998a83d2f09aeebd6ab11f7ca66bb5af161200052611fe0517350e6682a9195774b60b23262875068e69b967e483103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000002c68af0bb140000'
  says: 'the manager''s refund pays a stored bidder 0.2 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xb5288ce67780cb667b67dbf84af9e66bebb8ddd4'
  data: '0x00000000'
  from: '0xb5288ce67780cb667b67dbf84af9e66bebb8ddd4'
  at: 6467451
  override:
    '0xb5288ce67780cb667b67dbf84af9e66bebb8ddd4':
      code: '0x3415600657005b7350e6682a9195774b60b23262875068e69b967e4831611fe0527f876d994000000000000000000000000000000000000000000000000000000000610000527f0000000a00000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000000000000000000000737d73e5441ea998a83d2f09aeebd6ab11f7ca66bb5af161200052611fe0517350e6682a9195774b60b23262875068e69b967e483103612020526040612000f3'
    '0x50e6682a9195774b60b23262875068e69b967e48':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  storage: '0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb'
  slot: '0x0'
  is: '0x0000000000000000000000002efde4863c1920d34dc12dbc06b7f6fb8c77d86f'
  says: 'the owner is 0x2efde486'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb']
  is: 659800000000000000
  says: 'the contract holds 0.6598 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This auction contract collects bids, and its manager's calls then pay the winners and refund a cancelled round. Each payment is a 2,300-gas transfer. If a bidder's account has code that can't take it, the refund is skipped, the ETH stays in the contract, and the bidder can't claim it.

## Evidence

- [The payout and refund functions](https://etherscan.io/address/0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb#code) are for the manager alone and pay the bidders stored in the round.
- [The contract](https://etherscan.io/address/0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb#code) holds 0.6598 ETH. Its manager last refunded a round in block 6,467,452.

## Reviewer notes

### Mechanism

The fallback stores msg.sender's bid. 0x3f0ebdcd(count, seed) draws and pays the winners, and 0x876d9940(count) returns the bids of a round that failed; only the manager named by a second contract can call them. Each pays with a CALL that carries the 2,300-gas stipend, and the refund goes on when one fails. 0xdb2e21bc, only for the owner 0x2efde486, sends the whole balance to the owner. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.6598 ETH. The last refund was in block 6,467,452 (October 2018); draws went on until 2020. Dormant: the manager has to act.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 6,467,452), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the bidder can make: none seen in the decompiled code.

### Questions

- Which bids does the 0.6598 ETH belong to?

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
