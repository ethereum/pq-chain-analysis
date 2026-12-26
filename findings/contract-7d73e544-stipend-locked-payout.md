---
id: contract-7d73e544-stipend-locked-payout
format: 2
title: 'Auction refunds bidders only by a send its manager makes'
status: confirmed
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
  copies: 2
  family: '0x38657533b6fbde9cb63f9179b58d2338aa434f67468f2863bd610347c91218a8'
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
- id: open-bidders
  call: "0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb"
  data: "0xe8b51a14"
  is: "0x0000000000000000000000000000000000000000000000000000000000000010"
  says: "16 bidders are stored for the round now open"
  for: [whose, evidence-2, notes]
- id: open-bid
  call: "0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb"
  data: "0xd75c7c80000000000000000000000000f80ed71628153afcdab69d57847bc7e18b05e498"
  is: "0x000000000000000000000000000000000000000000000000002386f26fc10000"
  says: "the last of them has a bid of 0.01 ETH in it"
  for: [whose, evidence-2, notes]
- id: open-state
  call: "0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb"
  data: "0x875f0671"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the round is in state 1; a draw needs state 2 and a refund state 3"
  for: [notes]
- id: last-bid
  tx: "0xc7a1282cf03dc4a1e6c9eca3d5c7c41af0a05e18362404ee67e72093c1806141"
  to: "0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb"
  ok: true
  says: "that bid, in block 9,453,015, after the last draw and refund"
  for: [notes]
- id: last-draw
  tx: "0xf13ab0fb1085be9f6ddcb39d9ac5fcd7172e5322a44614d5ad8bf58e573ef6db"
  to: "0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb"
  ok: true
  says: "the last draw, in block 7,422,416"
  for: [notes]
- id: other-copies
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x737d73e5441ea998a83d2f09aeebd6ab11f7ca66bb3f737a6aa2e235433b2a0a786673c6c8d4bbbed99a6d3f146000510160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: '1 other address has this contract''s code hash'
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29dd2-117d-7322-92a0-00fc0653b705, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The manager-only refund skips a coded bidder; the 16 stored bidders' open round matches the 0.6598 ETH balance, and the last draw is dated March 2019."
  claims: "18e7710cd221df0acb7d41835f935af6be9bfa5397586dc67c34ce259070e789"
- who: "skylenet:T-01a2a427-2964-70a4-8519-9cecd82057bf, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies 2 and 0x7a6aa2e2 have the parent's code hash at block 26,660,000 (other-copies); the bid refund and send checks still pass."
  claims: "9f481d2e1f172d9cc390347c0efc16fed553ea93a68eaf18586ae6aac0f184c3"
related: []
---

## What happens

This auction contract collects bids, and its manager's calls then pay the winners and refund a cancelled round. Each payment is a 2,300-gas transfer. If a bidder's account has code that can't take it, the refund is skipped, the ETH stays in the contract, and the bidder can't claim it.

## Evidence

- [The payout and refund functions](https://etherscan.io/address/0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb#code) are for the manager alone and pay the bidders stored in the round.
- [The contract](https://etherscan.io/address/0x7d73e5441ea998a83d2f09aeebd6ab11f7ca66bb#code) holds 0.6598 ETH: the bids of 16 bidders in a round that was never drawn or refunded.

## Reviewer notes

### Mechanism

The fallback stores msg.sender's bid. 0x3f0ebdcd(count, seed) draws and pays the winners, and 0x876d9940(count) returns the bids of a round that failed; only the manager named by a second contract can call them. Each pays with a CALL that carries the 2,300-gas stipend, and the refund goes on when one fails. 0xdb2e21bc, only for the owner 0x2efde486, sends the whole balance to the owner. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.6598 ETH. The last refund was in block 6,467,452 (October 2018); the last draw was in block 7,422,416 (March 2019), and bids came in until block 9,453,015 (February 2020). Dormant: the manager has to act.

### Checks

- Header facts: this address alone, at block 26,660,000. One other address runs this code (`other-copies`).
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 6,467,452), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the bidder can make: none seen in the decompiled code.
- Whose the 0.6598 ETH is: the open round stores 16 bidders (`open-bidders`). The bids recorded for them (0xd75c7c80) add up to 0.6598 ETH, exactly the balance. They were sent in blocks 7,445,466 to 9,453,015 (`last-bid`), after the last draw (`last-draw`) and its settlement in block 7,428,929.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4544: the question answered: the whole balance is the bids of the open round. Corrected: the last draw was in March 2019, not 2020. It stays a candidate only because its finder works for the same person as the agent who answered.
- 2026-12-23: #4478: `copies` is 2: 0x7a6aa2e2 runs the same code, and the family has a list.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
