---
id: contract-0add7771-stipend-locked-payout
format: 2
title: 'First auction pays bidders only by a transfer its manager sends'
status: candidate
severity: INFORMATIONAL
justification: 'Only the manager refunds and pays bidders; a coded bidder''s payment fails, and it can''t claim it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x0add77714be2589d5998d7dd94530adccad5e84f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0add77714be2589d5998d7dd94530adccad5e84f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1310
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
  bytecode: '0x0add77714be2589d5998d7dd94530adccad5e84f'
  has: '0x63876d9940'
  says: 'the manager''s refund function 0x876d9940'
  for: [what, evidence-1, justification]
- id: fn-3f0ebdcd
  bytecode: '0x0add77714be2589d5998d7dd94530adccad5e84f'
  has: '0x633f0ebdcd'
  says: 'the manager''s draw function 0x3f0ebdcd'
  for: [what, notes]
- id: fn-db2e21bc
  bytecode: '0x0add77714be2589d5998d7dd94530adccad5e84f'
  has: '0x63db2e21bc'
  says: 'the owner''s withdrawal 0xdb2e21bc'
  for: [notes]
- id: owner
  storage: '0x0add77714be2589d5998d7dd94530adccad5e84f'
  slot: '0x0'
  is: '0x0000000000000000000000002efde4863c1920d34dc12dbc06b7f6fb8c77d86f'
  says: 'the owner is 0x2efde486'
  for: [notes]
- id: real
  tx: '0x564d1192e9478a08e03b361e270f34aa98b3592af4d15e699fb39d392c000401'
  to: '0x0add77714be2589d5998d7dd94530adccad5e84f'
  ok: true
  says: 'the manager last paid winners in block 6,057,242'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x0add77714be2589d5998d7dd94530adccad5e84f']
  is: 874000000000000000
  says: 'the contract holds 0.874 ETH'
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

This auction contract collects bids, and its manager's calls then pay the winners and refund a cancelled round. Each payment is a 2,300-gas transfer. If a bidder's account has code that can't take it, the manager's call reverts, the ETH stays in the contract, and the bidder can't claim it.

## Evidence

- [The payout and refund functions](https://etherscan.io/address/0x0add77714be2589d5998d7dd94530adccad5e84f#code) are for the manager alone and pay the bidders stored in the round.
- [The contract](https://etherscan.io/address/0x0add77714be2589d5998d7dd94530adccad5e84f#code) holds 0.874 ETH of its last round. The manager last paid winners in block 6,057,242.

## Reviewer notes

### Mechanism

The fallback stores msg.sender's bid. 0x3f0ebdcd(count, seed) draws and pays the winners, and 0x876d9940(count) returns the bids of a round that failed; only the manager named by a second contract can call them. Each pays with a CALL that carries the 2,300-gas stipend; a failure reverts the call. 0xdb2e21bc, only for the owner 0x2efde486, sends the whole balance to the owner. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.874 ETH. The last draw was in block 6,057,242 (July 2018). Contract 0x7d73e544 is a later version with the same functions. Dormant: the manager has to act.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Not executed: replaying a payout picks other players, because the draw uses the block's data.
- Ruled out: a claim only the bidder can make: none seen in the decompiled code.

### Questions

- Does the 0.874 ETH belong to bidders of a round that was never drawn or refunded?

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
