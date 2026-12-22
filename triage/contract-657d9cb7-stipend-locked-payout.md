---
id: contract-657d9cb7-stipend-locked-payout
format: 2
title: 'Betting contract pays winners only by sends its operator makes'
status: candidate
severity: INFORMATIONAL
justification: 'Only the operator pays the winners, by unchecked send; a coded winner is passed over and its win stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x657d9cb70e17785c34c4a831b56b5613fed975fc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x657d9cb70e17785c34c4a831b56b5613fed975fc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x86f09b4a10307102ab8dd3cecdfc4738c92dfcfc"
value:
  usd: 266
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you bet with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: bytecode
checks:
- id: fn-5c9cb1ad
  bytecode: '0x657d9cb70e17785c34c4a831b56b5613fed975fc'
  has: '0x635c9cb1ad'
  says: 'the operator''s settlement function 0x5c9cb1ad'
  for: [what, evidence-1, justification]
- id: fn-44af3758
  bytecode: '0x657d9cb70e17785c34c4a831b56b5613fed975fc'
  has: '0x6344af3758'
  says: 'the betting function 0x44af3758'
  for: [what]
- id: real
  tx: '0x951e551a2855d266aa47f730800c15bd54893f801f2e2d3a3d3b2934172b21ea'
  to: '0x657d9cb70e17785c34c4a831b56b5613fed975fc'
  ok: true
  says: 'the real payout, in block 5,853,625'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x86f09b4a10307102ab8dd3cecdfc4738c92dfcfc'
  data: '0x00000000'
  from: '0x86f09b4a10307102ab8dd3cecdfc4738c92dfcfc'
  at: 5853624
  override:
    '0x86f09b4a10307102ab8dd3cecdfc4738c92dfcfc':
      code: '0x3415600657005b733633d67b8e31957518c365ad5e0f853b74d2fcfd31611fe0527f5c9cb1ad84c3403a1aa88150f7632b7c0af731865c4d5dcc2af9b4a6c8e77f0b610000527f9a6ff93400000000000000000000000000000000000000000000000000000000610020527f0000000200000000000000000000000000000000000000000000000000000000610040527f0000000300000000000000000000000000000000000000000000000000000000610060527f0000000000000000000000000000000000000000000000000000000000000000610080526000600061008460007f000000000000000000000000000000000000000000000000000000000000000073657d9cb70e17785c34c4a831b56b5613fed975fc5af161200052611fe051733633d67b8e31957518c365ad5e0f853b74d2fcfd3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000066517289880000'
  says: 'the operator''s settlement pays a stored winner 0.0288 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x86f09b4a10307102ab8dd3cecdfc4738c92dfcfc'
  data: '0x00000000'
  from: '0x86f09b4a10307102ab8dd3cecdfc4738c92dfcfc'
  at: 5853624
  override:
    '0x86f09b4a10307102ab8dd3cecdfc4738c92dfcfc':
      code: '0x3415600657005b733633d67b8e31957518c365ad5e0f853b74d2fcfd31611fe0527f5c9cb1ad84c3403a1aa88150f7632b7c0af731865c4d5dcc2af9b4a6c8e77f0b610000527f9a6ff93400000000000000000000000000000000000000000000000000000000610020527f0000000200000000000000000000000000000000000000000000000000000000610040527f0000000300000000000000000000000000000000000000000000000000000000610060527f0000000000000000000000000000000000000000000000000000000000000000610080526000600061008460007f000000000000000000000000000000000000000000000000000000000000000073657d9cb70e17785c34c4a831b56b5613fed975fc5af161200052611fe051733633d67b8e31957518c365ad5e0f853b74d2fcfd3103612020526040612000f3'
    '0x3633d67b8e31957518c365ad5e0f853b74d2fcfd':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  storage: '0x657d9cb70e17785c34c4a831b56b5613fed975fc'
  slot: '0x0'
  is: '0x00000000000000000000340086f09b4a10307102ab8dd3cecdfc4738c92dfcfc'
  says: 'slot 0 holds the operator, 0x86f09b4a'
  for: [evidence-2, justification, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x657d9cb70e17785c34c4a831b56b5613fed975fc']
  is: 177680000000000001
  says: 'the contract holds 0.1777 ETH'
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

Users bet on events in this contract, and its operator's settlement call pays all the winners with send. If a winner's account has code that can't take the 2,300-gas stipend, the settlement goes through without it, the win stays in the contract, and the winner can't claim it.

## Evidence

- [The settlement function](https://etherscan.io/address/0x657d9cb70e17785c34c4a831b56b5613fed975fc#code) is for the operator alone; it pays each stored winner and ignores a failed send.
- [The contract](https://etherscan.io/address/0x657d9cb70e17785c34c4a831b56b5613fed975fc#code) holds 0.1777 ETH. Its operator, 0x86f09b4a, settled 37 events; the last payout was in block 5,853,625.

## Reviewer notes

### Mechanism

0x44af3758(event, outcome, outcome) stores a bet for msg.sender. 0x5c9cb1ad(event, results), only for the operator, records the result, takes a tenth as a fee and pays the winners in a loop with CALLs that carry the 2,300-gas stipend; a failed one does not stop it. The remaining functions of the operator continue a long payout, refund an event or destroy the contract.

At the block: balance 0.1777 ETH, operator 0x86f09b4a (packed in slot 0). The last payout was in block 5,853,625 (June 2018). Dormant: the operator has to open and settle the next event.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 5,853,625), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the winner can make: none in the code.

### Questions

- How much of the 0.1777 ETH is fees and how much is missed wins?

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
