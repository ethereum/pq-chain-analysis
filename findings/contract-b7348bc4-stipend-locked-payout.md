---
id: contract-b7348bc4-stipend-locked-payout
format: 2
title: 'Sale contract pays sellers only by a transfer its operator sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the operator pays a seller, by transfer; a coded seller''s payment reverts and the ETH stays here.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb7348bc41e0079313d3bcfb1c6f8f3ed6b144ccf"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb7348bc41e0079313d3bcfb1c6f8f3ed6b144ccf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2857c3aa17fd7f3c4d52090c790110499db655e4"
value:
  usd: 180
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or let the seller claim; a seller should keep its account free of code that can''t take 2,300 gas until it is paid.'
evidence_level: bytecode
checks:
- id: fn-b3d05678
  bytecode: '0xb7348bc41e0079313d3bcfb1c6f8f3ed6b144ccf'
  has: '0x63b3d05678'
  says: 'the operator''s sendTo(uint256,address)'
  for: [what, evidence-1, justification]
- id: fn-fa8588fd
  bytecode: '0xb7348bc41e0079313d3bcfb1c6f8f3ed6b144ccf'
  has: '0x63fa8588fd'
  says: 'the buying function 0xfa8588fd'
  for: [what]
- id: fn-withdraw
  selector: '0xb7348bc41e0079313d3bcfb1c6f8f3ed6b144ccf'
  fn: withdraw()
  says: 'the owner''s withdraw()'
  for: [notes]
- id: real
  tx: '0xbd0dc920c0c7f605b1acdec71a0a83b2694dfef58b887db394cb72a247fa40bb'
  to: '0xb7348bc41e0079313d3bcfb1c6f8f3ed6b144ccf'
  ok: true
  says: 'the real payout, in block 7,164,362'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x5081d4888860ad79cc5bb69fedf6aa650c88a02d'
  data: '0x00000000'
  from: '0x5081d4888860ad79cc5bb69fedf6aa650c88a02d'
  at: 7164361
  override:
    '0x5081d4888860ad79cc5bb69fedf6aa650c88a02d':
      code: '0x3415600657005b7305973cf7afb677d24003edb67d32a223389bb76e31611fe0527fb3d056780000000000000000000000000000000000000000000000005a2bc447610000527fa940000000000000000000000000000005973cf7afb677d24003edb67d32a223610020527f389bb76e00000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073b7348bc41e0079313d3bcfb1c6f8f3ed6b144ccf5af161200052611fe0517305973cf7afb677d24003edb67d32a223389bb76e3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000428bf8fe72f4000'
  says: 'the operator''s sendTo pays the stored seller 0.2997 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x5081d4888860ad79cc5bb69fedf6aa650c88a02d'
  data: '0x00000000'
  from: '0x5081d4888860ad79cc5bb69fedf6aa650c88a02d'
  at: 7164361
  override:
    '0x5081d4888860ad79cc5bb69fedf6aa650c88a02d':
      code: '0x3415600657005b7305973cf7afb677d24003edb67d32a223389bb76e31611fe0527fb3d056780000000000000000000000000000000000000000000000005a2bc447610000527fa940000000000000000000000000000005973cf7afb677d24003edb67d32a223610020527f389bb76e00000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073b7348bc41e0079313d3bcfb1c6f8f3ed6b144ccf5af161200052611fe0517305973cf7afb677d24003edb67d32a223389bb76e3103612020526040612000f3'
    '0x05973cf7afb677d24003edb67d32a223389bb76e':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: operator
  storage: '0xb7348bc41e0079313d3bcfb1c6f8f3ed6b144ccf'
  slot: '0x1'
  is: '0x0000000000000000000000005081d4888860ad79cc5bb69fedf6aa650c88a02d'
  says: 'the operator is 0x5081d488'
  for: [evidence-1, evidence-2, justification, notes]
- id: owner
  storage: '0xb7348bc41e0079313d3bcfb1c6f8f3ed6b144ccf'
  slot: '0x0'
  is: '0x0000000000000000000000002857c3aa17fd7f3c4d52090c790110499db655e4'
  says: 'the owner is 0x2857c3aa'
  for: [notes]
- id: fees
  storage: '0xb7348bc41e0079313d3bcfb1c6f8f3ed6b144ccf'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the counted fees the owner can withdraw are 0'
  for: [evidence-2, whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb7348bc41e0079313d3bcfb1c6f8f3ed6b144ccf']
  is: 120000000000000000
  says: 'the contract holds 0.12 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: sendTo is operator-only and pays the stored seller by transfer; push pays 0.2997 ETH and coded seller reverts; slot 2 fees are 0, so the 0.12 ETH belongs to users."
  claims: "a7ac0c06d5ce421bab4fb232db40013b11474017dee3688ed7652daad3e01454"
related: []
---

## What happens

Buyers pay ETH into this contract for numbered items, and its operator's sendTo call passes each payment on to the seller stored with it, with transfer. If the seller's account has code that can't take the 2,300-gas stipend, the payment reverts and stays here; the seller can't claim it.

## Evidence

- [sendTo](https://etherscan.io/address/0xb7348bc41e0079313d3bcfb1c6f8f3ed6b144ccf#code) is for the operator alone; it pays the seller stored for that item, with transfer, so a refusal reverts it.
- [The contract](https://etherscan.io/address/0xb7348bc41e0079313d3bcfb1c6f8f3ed6b144ccf#code) holds 0.12 ETH. Nobody but the operator, 0x5081d488, can pass a payment on.

## Reviewer notes

### Mechanism

0xfa8588fd(id, seller, price) takes a buyer's ETH and stores it under the item's number with the seller. sendTo(id, to), only for the operator, requires that `to` is the stored seller, sends it the payment less the fee with a CALL that carries the 2,300-gas stipend, and marks the item as sent; a failure reverts all of it. The owner's withdraw() sends the owner the counted fees in slot 2.

At the block: balance 0.12 ETH, operator 0x5081d488, owner 0x2857c3aa; slot 2, the fees the owner can withdraw, is 0, so the 0.12 ETH is not the owner's fees. The replayed payment was in block 7,164,362 (February 2019). Dormant: a new purchase and the operator's call bring the next payment.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 7,164,362), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the seller can make: none.
- Ruled out: an owner rescue by hand: withdraw takes the counted fees alone.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
