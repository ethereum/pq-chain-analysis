---
id: contract-dc0ca4bc-stipend-locked-payout
format: 2
title: 'Match betting pays winners only by a transfer its operator sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the operator pays the winners, by transfer; one coded winner reverts the run for the others in it as well.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xdc0ca4bcf47e8ed5943b6c54d48a558f8640e2b2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdc0ca4bcf47e8ed5943b6c54d48a558f8640e2b2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8f8f7fa08102eca5054500f40ad335a7b769e8c4"
value:
  usd: 214
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you bet with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: bytecode
checks:
- id: fn-72937c0d
  bytecode: '0xdc0ca4bcf47e8ed5943b6c54d48a558f8640e2b2'
  has: '0x6372937c0d'
  says: 'the operator''s payout function 0x72937c0d'
  for: [what, evidence-1, justification]
- id: fn-cb454e42
  bytecode: '0xdc0ca4bcf47e8ed5943b6c54d48a558f8640e2b2'
  has: '0x63cb454e42'
  says: 'the betting function 0xcb454e42'
  for: [what]
- id: real
  tx: '0xee9984a5c71d13cd0d4ede35d96030f095a80ba409d8fb41381421bf2974384a'
  to: '0xdc0ca4bcf47e8ed5943b6c54d48a558f8640e2b2'
  ok: true
  says: 'the real payout, in block 5,623,967'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x8f8f7fa08102eca5054500f40ad335a7b769e8c4'
  data: '0x00000000'
  from: '0x8f8f7fa08102eca5054500f40ad335a7b769e8c4'
  at: 5623966
  override:
    '0x8f8f7fa08102eca5054500f40ad335a7b769e8c4':
      code: '0x3415600657005b73ebbe32ac06c60165570182fff0079452245412c731611fe0527f72937c0d00000000000000000000000000000000000000000000000000000000610000527f0ac271e500000000000000000000000000000000000000000000000000000000610020527f0000000000000000000000000000000000000000000000000000000000000000610040527f0000000000000000000000000000000000000000000000000000000000000000610060527f0000000000000000000000000000000000000000000000000000000000000000610080526000600061008460007f000000000000000000000000000000000000000000000000000000000000000073dc0ca4bcf47e8ed5943b6c54d48a558f8640e2b25af161200052611fe05173ebbe32ac06c60165570182fff0079452245412c73103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: 'the operator''s payout run pays a stored winner 1 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x8f8f7fa08102eca5054500f40ad335a7b769e8c4'
  data: '0x00000000'
  from: '0x8f8f7fa08102eca5054500f40ad335a7b769e8c4'
  at: 5623966
  override:
    '0x8f8f7fa08102eca5054500f40ad335a7b769e8c4':
      code: '0x3415600657005b73ebbe32ac06c60165570182fff0079452245412c731611fe0527f72937c0d00000000000000000000000000000000000000000000000000000000610000527f0ac271e500000000000000000000000000000000000000000000000000000000610020527f0000000000000000000000000000000000000000000000000000000000000000610040527f0000000000000000000000000000000000000000000000000000000000000000610060527f0000000000000000000000000000000000000000000000000000000000000000610080526000600061008460007f000000000000000000000000000000000000000000000000000000000000000073dc0ca4bcf47e8ed5943b6c54d48a558f8640e2b25af161200052611fe05173ebbe32ac06c60165570182fff0079452245412c73103612020526040612000f3'
    '0xebbe32ac06c60165570182fff0079452245412c7':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: operator
  storage: '0xdc0ca4bcf47e8ed5943b6c54d48a558f8640e2b2'
  slot: '0x1'
  is: '0x0000000000000000000000008f8f7fa08102eca5054500f40ad335a7b769e8c4'
  says: 'the operator is 0x8f8f7fa0'
  for: [evidence-2, justification, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xdc0ca4bcf47e8ed5943b6c54d48a558f8640e2b2']
  is: 142710050000000000
  says: 'the contract holds 0.1427 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: operator-only payout pays stored winners by transfer; push pays 1 ETH and coded winner reverts the run; operator can pay around it; 0.1427 ETH held."
  claims: "a84e4df849991f7816974c89a4537758bb23cfb2b1473fb2b90674a3c8963de7"
related: []
---

## What happens

Users bet on matches in this contract, and its operator's payout call goes through the bets of a match and pays each winner with transfer. If one winner's account has code that can't take the 2,300-gas stipend, the run reverts, and the winner can't claim its win itself.

## Evidence

- [The payout function](https://etherscan.io/address/0xdc0ca4bcf47e8ed5943b6c54d48a558f8640e2b2#code) is for the operator alone; it pays each stored winner with transfer, so one refusal reverts the run.
- [The contract](https://etherscan.io/address/0xdc0ca4bcf47e8ed5943b6c54d48a558f8640e2b2#code) holds 0.1427 ETH. Its operator, 0x8f8f7fa0, created 885 or more matches; the last payout was in block 5,623,967.

## Reviewer notes

### Mechanism

0xcb454e42(match, amounts) stores a bet for msg.sender. 0x72937c0d(match, from, to, outcome), only for the operator, goes through the bets in the range it is given and pays each winner with a CALL that carries the 2,300-gas stipend; a failure reverts the run. The operator can pay the ranges around a coded winner, whose win then stays unpaid.

At the block: balance 0.1427 ETH, owner and operator 0x8f8f7fa0. The last payout was in block 5,623,967 (May 2018). Dormant: the operator has to open and settle the next match.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 5,623,967), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the winner can make: none seen in the decompiled code.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
