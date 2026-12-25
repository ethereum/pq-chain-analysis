---
id: contract-c6bdd14c-stipend-locked-payout
format: 2
title: 'Mining fund pays contributors only by sends that anyone can trigger'
status: confirmed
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
reviews:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the public payout 0x8fe58eb9 sends parts unchecked (0x608, 0x6fa, 0x7ca); contributions closed at the limit, reopened by the slot-0 operator"
  claims: "929f668141ec08794d8129177b3d79a280f4d8315712cd4f5c7bd30bad5d661c"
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
- Guards read in the disassembly: the payout function 0x8fe58eb9 has no caller check; contributing (0x7e7307c5, 0xa9fb4385) refunds the value when the total plus it exceeds the limit in slot 5 or the stop flag in slot 2 is set; 0xeb18703f, for the account in slot 0, rewrites the limit and the flag; 0x97ca0a9f, for the account in slot 1, raises the limit.
- Ruled out: a claim only the contributor can make: there is none; it can run the same public payout first, but anyone may.
- Ruled out: an operator rescue: the operator can take out only the hardware pot in slot 6, now 0.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4410: the lead's ruling on #4338 (02:09 UTC) answers the open question: nothing is owed to an outside contributor and the operator must reopen contributions first; as a payout a live key can reopen, it stays a dormant notice.
- 2026-12-22: #4410: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
