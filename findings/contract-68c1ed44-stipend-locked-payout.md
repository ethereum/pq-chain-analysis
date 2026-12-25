---
id: contract-68c1ed44-stipend-locked-payout
format: 2
title: 'Second team betting game pays winners only by a transfer in a later bet'
status: confirmed
severity: INFORMATIONAL
justification: 'A later bettor''s call pays the last round''s winners, by transfer; one coded winner makes every new bet revert.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x68c1ed443643b13ac010a995083bf84057657c47"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x68c1ed443643b13ac010a995083bf84057657c47#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 300
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you bet with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: bytecode
checks:
- id: fn-7365870b
  bytecode: '0x68c1ed443643b13ac010a995083bf84057657c47'
  has: '0x637365870b'
  says: 'the betting function bet(uint256)'
  for: [what, evidence-1, justification]
- id: fn-6fe3cc32
  bytecode: '0x68c1ed443643b13ac010a995083bf84057657c47'
  has: '0x636fe3cc32'
  says: 'a function that pays the operator, 0x6fe3cc32'
  for: [notes]
- id: real
  tx: '0xc32fc47def8ac235af4ce75f86f8d9be46c0dcfc3a93c86e400dd8d6f014507f'
  to: '0x68c1ed443643b13ac010a995083bf84057657c47'
  ok: true
  says: 'the real payout, in block 6,885,975'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xf7fa30c6069b85e06bc94a52fc2fe45ae2ec4922'
  data: '0x00000000'
  from: '0xf7fa30c6069b85e06bc94a52fc2fe45ae2ec4922'
  at: 6885974
  override:
    '0xf7fa30c6069b85e06bc94a52fc2fe45ae2ec4922':
      code: '0x3415600657005b73f6ce8e385956d775b8a10cb930f27f2cfc44545d31611fe0527f7365870b00000000000000000000000000000000000000000000000000000000610000527f0000001500000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000003a4965bf58a400007368c1ed443643b13ac010a995083bf84057657c475af161200052611fe05173f6ce8e385956d775b8a10cb930f27f2cfc44545d3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000010a741a462780000'
  says: 'a later bet pays a stored winner 1.2 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xf7fa30c6069b85e06bc94a52fc2fe45ae2ec4922'
  data: '0x00000000'
  from: '0xf7fa30c6069b85e06bc94a52fc2fe45ae2ec4922'
  at: 6885974
  override:
    '0xf7fa30c6069b85e06bc94a52fc2fe45ae2ec4922':
      code: '0x3415600657005b73f6ce8e385956d775b8a10cb930f27f2cfc44545d31611fe0527f7365870b00000000000000000000000000000000000000000000000000000000610000527f0000001500000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000003a4965bf58a400007368c1ed443643b13ac010a995083bf84057657c475af161200052611fe05173f6ce8e385956d775b8a10cb930f27f2cfc44545d3103612020526040612000f3'
    '0xf6ce8e385956d775b8a10cb930f27f2cfc44545d':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x68c1ed443643b13ac010a995083bf84057657c47']
  is: 200000000000000000
  says: 'the contract holds 0.2 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: a later bet pays the full round's winners by reverting stipend transfers; push runs back it; dormant until a round fills"
  claims: "a0ef3f60a1f2bd138f22fc82b4b73aba7c1918fe13ca36b2e460b95907007448"
related: []
---

## What happens

Players bet on one of six teams, and once a round is full, a later player's bet draws the winning team and pays its bettors with transfer. If one of those accounts has code that can't take the 2,300-gas stipend, that bet and all later ones revert, and the prizes stay in the contract.

## Evidence

- [bet](https://etherscan.io/address/0x68c1ed443643b13ac010a995083bf84057657c47#code) pays the stored winners of the full round with transfer inside a later bettor's transaction, so a refusal reverts the bet.
- [The contract](https://etherscan.io/address/0x68c1ed443643b13ac010a995083bf84057657c47#code) holds 0.2 ETH. The replayed payout was in block 6,885,975; a new round needs new bets.

## Reviewer notes

### Mechanism

bet(uint256) (0x7365870b) stores msg.sender under its team. When a round's end is reached the call draws a team from the block's data and pays each of its bettors 0.3 ETH and a fixed fee to the operator, each with a CALL that carries the 2,300-gas stipend; a failure reverts all of it. Another function, 0x6fe3cc32, sends an amount to the operator's fixed address.

Contract 0x14190c6f runs an earlier version and has a card of its own. At the block: balance 0.2 ETH. The replayed payout was in block 6,885,975 (December 2018). Dormant: new bets have to fill and end a round.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 6,885,975), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the winner can make: none seen in the decompiled code.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4469: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
