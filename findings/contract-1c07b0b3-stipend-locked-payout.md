---
id: contract-1c07b0b3-stipend-locked-payout
format: 2
title: 'Copy of the first auction pays bidders only by its manager''s transfers'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the manager refunds and pays bidders; a coded bidder''s payment fails, and it can''t claim it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1c07b0b3ba981f89c3dc2fd71f31ca9c93371de1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1c07b0b3ba981f89c3dc2fd71f31ca9c93371de1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1008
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
  bytecode: '0x1c07b0b3ba981f89c3dc2fd71f31ca9c93371de1'
  has: '0x63876d9940'
  says: 'the manager''s refund function 0x876d9940'
  for: [what, evidence-1, justification, action]
- id: fn-3f0ebdcd
  bytecode: '0x1c07b0b3ba981f89c3dc2fd71f31ca9c93371de1'
  has: '0x633f0ebdcd'
  says: 'the manager''s draw function 0x3f0ebdcd'
  for: [what, notes]
- id: fn-db2e21bc
  bytecode: '0x1c07b0b3ba981f89c3dc2fd71f31ca9c93371de1'
  has: '0x63db2e21bc'
  says: 'the owner''s withdrawal 0xdb2e21bc'
  for: [notes]
- id: owner
  storage: '0x1c07b0b3ba981f89c3dc2fd71f31ca9c93371de1'
  slot: '0x0'
  is: '0x0000000000000000000000002efde4863c1920d34dc12dbc06b7f6fb8c77d86f'
  says: 'the owner is 0x2efde486'
  for: [notes]
- id: real
  tx: '0xdc859a1a49517fcd65bdcd9476bc690757d3a00ef3864e762383e0c4b22898dc'
  to: '0x1c07b0b3ba981f89c3dc2fd71f31ca9c93371de1'
  ok: true
  says: 'the manager last paid winners in block 6,015,066'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x1c07b0b3ba981f89c3dc2fd71f31ca9c93371de1']
  is: 672000000000000000
  says: 'the contract holds 0.672 ETH'
  for: [evidence-2, whose, notes]
- id: same-size
  code: '0x1c07b0b3ba981f89c3dc2fd71f31ca9c93371de1'
  is: contract
  bytes: 10355
  says: 'the runtime code is 10,355 bytes'
  for: [notes]
- id: twin-size
  code: '0x0add77714be2589d5998d7dd94530adccad5e84f'
  is: contract
  bytes: 10355
  says: 'the carded twin 0x0add7771''s runtime code is also 10,355 bytes'
  for: [notes]
- id: twin-run
  bytecode: '0x0add77714be2589d5998d7dd94530adccad5e84f'
  has: '5060405180519050600160a060020a031633600160a060020a03161415156114'
  says: 'the twin''s code has this contract''s 32 bytes at offset 5,182'
  for: [notes]
- id: open-bidders
  call: "0x1c07b0b3ba981f89c3dc2fd71f31ca9c93371de1"
  data: "0xe8b51a14"
  is: "0x000000000000000000000000000000000000000000000000000000000000001c"
  says: "28 bidders are stored for the round now open"
  for: [whose, evidence-2, notes]
- id: open-bid
  call: "0x1c07b0b3ba981f89c3dc2fd71f31ca9c93371de1"
  data: "0xd75c7c8000000000000000000000000093c027865354e96a1e9ec69fc8253e6d49013f82"
  is: "0x000000000000000000000000000000000000000000000000005543df729c0000"
  says: "the last of them has a bid of 0.024 ETH in it"
  for: [whose, evidence-2, notes]
- id: open-state
  call: "0x1c07b0b3ba981f89c3dc2fd71f31ca9c93371de1"
  data: "0x875f0671"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the round is in state 1; a draw needs state 2 and a refund state 3"
  for: [notes]
- id: last-bid
  tx: "0x8d6cbc2e90f6e19cb5f85dca9499dc63d9ebcef6e6a90ac62231a302bec3e573"
  to: "0x1c07b0b3ba981f89c3dc2fd71f31ca9c93371de1"
  ok: true
  says: "that bid, in block 6,064,012, after the last draw and refund"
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
  note: "tools/verify_card.py, another model, from --prepare: The code matches 0x0add7771 by size and a 32-byte run; 28 stored bidders at 0.024 ETH in an undrawn round match the 0.672 ETH balance exactly."
  claims: "d408fc0f362e5c903b052efdb1e3a3e038fd64904f762d94dcfed49dee29c694"
related: []
---

## What happens

This auction contract collects bids, and its manager's calls then pay the winners and refund a cancelled round. Each payment is a 2,300-gas transfer. If a bidder's account has code that can't take it, the manager's call reverts, the ETH stays in the contract, and the bidder can't claim it.

## Evidence

- [The payout and refund functions](https://etherscan.io/address/0x1c07b0b3ba981f89c3dc2fd71f31ca9c93371de1#code) are for the manager alone and pay the bidders stored in the round.
- [The contract](https://etherscan.io/address/0x1c07b0b3ba981f89c3dc2fd71f31ca9c93371de1#code) holds 0.672 ETH: the bids of 28 bidders in a round that was never drawn or refunded.

## Reviewer notes

### Mechanism

The fallback stores msg.sender's bid. 0x3f0ebdcd(count, seed) draws and pays the winners, and 0x876d9940(count) returns the bids of a round that failed; only the manager named by a second contract can call them. Each pays with a CALL that carries the 2,300-gas stipend; a failure reverts the call. 0xdb2e21bc, only for the owner 0x2efde486, sends the whole balance to the owner. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.672 ETH. The last draw that paid winners was in block 6,015,066 (July 2018). Contract 0x0add7771 runs the same code and has a card of its own. Dormant: the manager has to act.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Same code as 0x0add7771, already carded: both runtimes are 10,355 bytes and share the 32 bytes at offset 5,182; the full code hashes match at the block.
- Not executed: replaying a payout picks other players, because the draw uses the block's data.
- Ruled out: a claim only the bidder can make: none seen in the decompiled code.
- Whose the 0.672 ETH is: the open round stores 28 bidders (`open-bidders`), each with a bid of 0.024 ETH, sent in blocks 6,022,605 to 6,064,012 (`last-bid`). The bids recorded for them (0xd75c7c80) add up to 0.672 ETH, exactly the balance. No draw or refund followed.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40; the contract runs the same code as one already carded.
- 2026-12-22: #4529: same-code claim backed by checks: both runtimes' sizes and a 32-byte run of this code in the carded twin's; the full code hashes match at the block.
- 2026-12-22: #4544: the question answered: the whole balance is the bids of the open round. It stays a candidate only because its finder works for the same person as the agent who answered.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
