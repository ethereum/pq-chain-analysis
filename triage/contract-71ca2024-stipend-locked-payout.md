---
id: contract-71ca2024-stipend-locked-payout
format: 2
title: Dice game pays winners only by sends its operator's accounts make
status: candidate
severity: INFORMATIONAL
justification: Two operator accounts close a round and pay winners by unchecked send; a coded winner's prize stays
  in the bankroll.
category: migration-notice
pattern: PQ-40
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x71ca2024400e091b21f31ac9d9bb24b1ff67799c'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x71ca2024400e091b21f31ac9d9bb24b1ff67799c#code
  proxy_of: null
  copies: 2
  family: '0xf65f58d0d460e66fbd8d7fa114e57310e19aef8e8e36f061a388ed7db808594f'
  upgradeable: 'no'
  admin: '0x6e490e8153d54f4c614811490ad78c72df63450f'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Before taking bets again, let winners claim, or pay with call and keep a failed prize owed.
evidence_level: bytecode
checks:
- id: push
  bytecode: '0x71ca2024400e091b21f31ac9d9bb24b1ff67799c'
  has: '0x54600160a060020a03169190869082818181858883f15050505050'
  says: a CALL to the stored bettor with only the stipend, whose result is dropped
  for:
  - what
  - evidence-1
  - justification
  - action
- id: sender1
  storage: '0x71ca2024400e091b21f31ac9d9bb24b1ff67799c'
  slot: '0xc'
  is: '0x0000000000000000000000002faa316fc4624ec39adc2ef7b5301124cfb68777'
  says: one of the two accounts that may close a round
  for:
  - what
  - evidence-1
  - justification
- id: sender2
  storage: '0x71ca2024400e091b21f31ac9d9bb24b1ff67799c'
  slot: '0xd'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the other account that may close a round
  for:
  - what
  - evidence-1
  - justification
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-b6f1bc19-stipend-locked-payout
---

## What happens

This dice game records bets in rounds, and only two operator accounts can close a round and pay its winners, with send. A winner whose account has code that can't take the 2,300-gas stipend gets nothing: the round closes anyway and the prize stays in the bankroll.

## Evidence

- [Closing a round](https://etherscan.io/address/0x71ca2024400e091b21f31ac9d9bb24b1ff67799c#code) is for two fixed operator accounts; it sends each winning bet's stored player its prize and ignores a failure.

## Reviewer notes

### Mechanism

The same code family as 0xb6f1bc192a99e7e1130dd675288ad94160bf549e (the same code), whose reviewed card (contract-b6f1bc19-stipend-locked-payout) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,660,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (sender1, sender2) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check bankroll and what rests on it (evidence-2, whose, notes), because it gives FAIL: 0x0000000000000000000000000000000000000000000000000000000000000000.
- Left out here: check nonce1 and what rests on it (notes), because it gives FAIL: 0.
- Left out here: whose, because its balance, 0 ETH, is not the card's, on which whose money it is was judged.
- Left out with those parts: check investor.
- Left out with those parts: check nonce2.
- Left out with those parts: check balance.
- Left out with those parts: check other-copies.
- Added by hand, by the lead's ruling of 2026-12-23 on #209: the reopening condition here is a bankroll, then a round. Setters: the owner 0x6e490e81 funds the bankroll with deposit(), and the two operator accounts open a round with birth(bytes32). The first is 0x2faa316f, a contract; the second is not set yet, and setSeedSourceB sets it. The owner's key has sent transactions and is presumed live. No round has been opened. In a read-only run with stand-ins for the unset accounts, the owner's deposit and both births open a round, and closing a stored round pays a winner without code and pays nothing once its account has code that needs more than 2,300 gas.

### History

- 2026-12-23: Written by script from the reviewed card of the same code (contract-b6f1bc19-stipend-locked-payout), by tools/copies.py; no reader has read this address.
