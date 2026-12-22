---
id: contract-ac58e710-stipend-locked-payout
format: 2
title: 'Mining fund skips a contributor whose code refuses its payment'
status: candidate
severity: INFORMATIONAL
justification: 'Anyone can trigger the payments; a coded contributor''s send fails, and its share is marked paid all the same.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xac58e7107388c1e9661b8c5a362f739f13a5c70c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xac58e7107388c1e9661b8c5a362f739f13a5c70c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1120
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a contributor''s account free of code that can''t take 2,300 gas until it is paid; a skipped payment isn''t repeated.'
evidence_level: bytecode
checks:
- id: fn-8fe58eb9
  bytecode: '0xac58e7107388c1e9661b8c5a362f739f13a5c70c'
  has: '0x638fe58eb9'
  says: 'the payment function Triger()'
  for: [what, evidence-1, justification]
- id: push-plain
  call: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  data: '0x00000000'
  from: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  override:
    '0x742d35cc6634c0532925a3b844bc454e4438f44e':
      code: '0x36600557005b734739bf40f41989f86afab8d4623c78c9c1fbb28231611fe0526000600061000060007f0000000000000000000000000000000000000000000000000de0b6b3a764000073ac58e7107388c1e9661b8c5a362f739f13a5c70c5af1612000527f8fe58eb900000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073ac58e7107388c1e9661b8c5a362f739f13a5c70c5af161200052611fe051734739bf40f41989f86afab8d4623c78c9c1fbb2823103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000214e8df78140d00'
  says: 'after 1 ETH is added, a third party''s Triger pays a contributor 0.15 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  data: '0x00000000'
  from: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  override:
    '0x742d35cc6634c0532925a3b844bc454e4438f44e':
      code: '0x36600557005b734739bf40f41989f86afab8d4623c78c9c1fbb28231611fe0526000600061000060007f0000000000000000000000000000000000000000000000000de0b6b3a764000073ac58e7107388c1e9661b8c5a362f739f13a5c70c5af1612000527f8fe58eb900000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073ac58e7107388c1e9661b8c5a362f739f13a5c70c5af161200052611fe051734739bf40f41989f86afab8d4623c78c9c1fbb2823103612020526040612000f3'
    '0x4739bf40f41989f86afab8d4623c78c9c1fbb282':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: users
  storage: '0xac58e7107388c1e9661b8c5a362f739f13a5c70c'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000013'
  says: '19 contributors are stored'
  for: [notes]
- id: payee-code
  code: '0x4739bf40f41989f86afab8d4623c78c9c1fbb282'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xac58e7107388c1e9661b8c5a362f739f13a5c70c']
  is: 747260294145721512
  says: 'the contract holds 0.7473 ETH'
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

This 2016 fund took contributions to a mining venture and pays them back when anyone calls Triger, with send. If a contributor's account has code that can't take the 2,300-gas stipend, the send fails, the call goes on, and the share is recorded as paid and stays in the contract.

## Evidence

- [Triger](https://etherscan.io/address/0xac58e7107388c1e9661b8c5a362f739f13a5c70c#code) is open to anyone; it pays each contributor with a send whose failure doesn't stop the call.
- [The contract](https://etherscan.io/address/0xac58e7107388c1e9661b8c5a362f739f13a5c70c#code) holds 0.7473 ETH, less than the next payment. With 1 ETH added, Triger pays 0x4739bf40 0.1500 ETH.

## Reviewer notes

### Mechanism

Triger() (0x8fe58eb9) walks all contributions, works out what is due since the last payment and sends it with a CALL that carries the 2,300-gas stipend, without acting on the result. The later contract 0xa9e2320d of the same creator has verified source that records the share as paid either way; that this one does too is read from the decompiled code.

At the block: balance 0.7473 ETH, 19 contributors. Triger pays nobody now, because the balance is below what the next contributor is due. Anyone can send ETH to it, so the simulated call adds 1 ETH first. The last call was in block 25,783,857 and the last payment in block 2,500,126 (October 2016). The simulated payee is 0x4739bf40 (no code).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the contributor can make: none in the decompiled code.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
