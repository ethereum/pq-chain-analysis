---
id: contract-c6bdd14c-stipend-locked-payout
format: 2
title: 'Mining fund pays contributors only by sends that anyone can trigger'
status: candidate
severity: INFORMATIONAL
justification: 'Anyone may run the payout and loses nothing if it fails; a coded contributor''s share is marked paid and stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc6bdd14c8c470ce9b4a314768eb3c1f41dde4787"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc6bdd14c8c470ce9b4a314768eb3c1f41dde4787#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2545
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Before reopening contributions, let contributors claim, or pay with call and keep a failed amount owed.'
evidence_level: bytecode
checks:
- id: triger
  bytecode: '0xc6bdd14c8c470ce9b4a314768eb3c1f41dde4787'
  has: '0x638fe58eb9'
  says: 'the code has the payout function 0x8fe58eb9'
  for: [what, evidence-1, justification]
- id: push
  bytecode: '0xc6bdd14c8c470ce9b4a314768eb3c1f41dde4787'
  has: '0x600160a060020a03169190839082818181858883f1505050506007840180548301905550'
  says: 'a CALL to the stored contributor with only the stipend; its result is dropped and the amount is added to what was paid'
  for: [what, evidence-1, justification, action]
- id: operator
  storage: '0xc6bdd14c8c470ce9b4a314768eb3c1f41dde4787'
  slot: '0x0'
  is: '0x0000000000000000000000005149ebf29b2fc0206dd5a2b4bf8f429abf66f0f1'
  says: 'the operator is 0x5149ebf2'
  for: [evidence-2, notes]
- id: contributor
  storage: '0xc6bdd14c8c470ce9b4a314768eb3c1f41dde4787'
  slot: '0xec8156718a8372b1db44bb411437d0870f3e3790d4a08526d024ce1b0b668f6b'
  is: '0x0000000000000000000000025149ebf29b2fc0206dd5a2b4bf8f429abf66f0f1'
  says: 'the first contributor on record is the operator, with two contributions'
  for: [evidence-2, notes]
- id: counters
  storage: '0xc6bdd14c8c470ce9b4a314768eb3c1f41dde4787'
  slot: '0x2'
  is: '0x00000000000000000472f5015149ebf29b2fc0206dd5a2b4bf8f429abf66f0f1'
  says: 'the word that carries the stop flag'
  for: [notes]
- id: total
  storage: '0xc6bdd14c8c470ce9b4a314768eb3c1f41dde4787'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000001bc16d674ec80000'
  says: '2 ETH was contributed'
  for: [evidence-2, notes]
- id: limit
  storage: '0xc6bdd14c8c470ce9b4a314768eb3c1f41dde4787'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000001bc16d674ec80000'
  says: 'the limit is 2 ETH, so no further contribution fits'
  for: [evidence-2, notes]
- id: operator-nonce
  nonce: '0x5149ebf29b2fc0206dd5a2b4bf8f429abf66f0f1'
  is: 3615
  says: 'the operator has sent 3,615 transactions'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc6bdd14c8c470ce9b4a314768eb3c1f41dde4787']
  is: 1697502980000000060
  says: 'the contract holds 1.6975 ETH'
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

This contract takes contributions to a mining venture and pays them back in 30 daily parts when anyone calls its payout function, with 2,300-gas sends. A contributor whose account has code that can't take that gas gets nothing, yet the part is marked paid.

## Evidence

- [The payout function](https://etherscan.io/address/0xc6bdd14c8c470ce9b4a314768eb3c1f41dde4787#code) has no caller check; it sends each contributor its part, ignores a failure and records the part as paid.
- [The contract](https://etherscan.io/address/0xc6bdd14c8c470ce9b4a314768eb3c1f41dde4787#code) holds 1.6975 ETH; contributions are closed at 2 of 2 ETH, all from the operator, who can reopen them.

## Reviewer notes

### Mechanism

The payout function 0x8fe58eb9 loops over every contributor. It sends the daily part (CALL at offset 0x608), a remainder (0x6fa) and the returned principal (0x7ca) to the address in the mapping at slot 9, each with only the 2,300-gas stipend and with the result popped; the paid counter rises either way. The recipient is the caller of 0x7e7307c5, or the address given to 0xa9fb4385, when the contribution was made. ETH that a failed send leaves behind counts as free balance and goes to the address in slot 1 on a later run (0x543).

At the block the only contributor is the operator itself, both its contributions are fully paid, and nothing is owed to anyone else. Contributions are refused: the total equals the limit and the stop flag is set. The operator (slot 0) resets both with 0xeb18703f; the address in slot 1 can raise the limit with 0x97ca0a9f.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. The offsets are of the runtime code, read from its disassembly.
- Read from the disassembly, not executed: no payment is due at the block.
- Ruled out: a claim only the contributor can make: there is none; it can run the same public payout first, but anyone may.
- Ruled out: an operator rescue: the operator can take out only the hardware pot in slot 6, now 0.

### Questions

- Nothing is owed to an outside contributor and the operator must reopen contributions first. Does that keep this card, as for a setting that can be put back?

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
