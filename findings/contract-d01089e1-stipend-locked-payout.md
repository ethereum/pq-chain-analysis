---
id: contract-d01089e1-stipend-locked-payout
format: 2
title: 'Escrow pays sellers and refunds buyers only by its operator''s transfers'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the operator releases or refunds a deal, by transfer; a coded payee blocks it and can''t claim the ETH.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd01089e1b5c90820b791ab36d22605093f84b4e0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd01089e1b5c90820b791ab36d22605093f84b4e0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x559cd0f09fcaa1478446e35ae7a871541f60d358"
value:
  usd: 682
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Settle or refund every open deal before the payee''s account takes code that refuses 2,300 gas; no party can claim it.'
evidence_level: bytecode
checks:
- id: fn-4f39556b
  bytecode: '0xd01089e1b5c90820b791ab36d22605093f84b4e0'
  has: '0x634f39556b'
  says: 'the owner''s refund function 0x4f39556b'
  for: [what, evidence-1, justification]
- id: fn-dc2aea70
  bytecode: '0xd01089e1b5c90820b791ab36d22605093f84b4e0'
  has: '0x63dc2aea70'
  says: 'the connector''s settlement function 0xdc2aea70'
  for: [evidence-2, notes]
- id: fn-c1409fe7
  bytecode: '0xd01089e1b5c90820b791ab36d22605093f84b4e0'
  has: '0x63c1409fe7'
  says: 'the buyers'' payment function 0xc1409fe7'
  for: [what, whose]
- id: fn-withdraw
  selector: '0xd01089e1b5c90820b791ab36d22605093f84b4e0'
  fn: withdraw()
  says: 'the owner''s withdraw()'
  for: [notes]
- id: push-plain
  call: '0x559cd0f09fcaa1478446e35ae7a871541f60d358'
  data: '0x00000000'
  from: '0x559cd0f09fcaa1478446e35ae7a871541f60d358'
  override:
    '0x559cd0f09fcaa1478446e35ae7a871541f60d358':
      code: '0x36600557005b737b6107f5df88b23643511718fffe0865673b8dd831611fe0527f4f39556b00000000000000000000000000000000000000000000000000000000610000527f00002c1a0000000000000000000000007b6107f5df88b23643511718fffe0865610020527f673b8dd800000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073d01089e1b5c90820b791ab36d22605093f84b4e05af161200052611fe051737b6107f5df88b23643511718fffe0865673b8dd83103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000005c2604d1dc98000'
  says: 'the owner''s refund pays the stored buyer 0.415 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x559cd0f09fcaa1478446e35ae7a871541f60d358'
  data: '0x00000000'
  from: '0x559cd0f09fcaa1478446e35ae7a871541f60d358'
  override:
    '0x559cd0f09fcaa1478446e35ae7a871541f60d358':
      code: '0x36600557005b737b6107f5df88b23643511718fffe0865673b8dd831611fe0527f4f39556b00000000000000000000000000000000000000000000000000000000610000527f00002c1a0000000000000000000000007b6107f5df88b23643511718fffe0865610020527f673b8dd800000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073d01089e1b5c90820b791ab36d22605093f84b4e05af161200052611fe051737b6107f5df88b23643511718fffe0865673b8dd83103612020526040612000f3'
    '0x7b6107f5df88b23643511718fffe0865673b8dd8':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: deposit
  tx: '0x18a277926bba8d3744caa267c9960077f645bd6c61c29e2039efeeae7e255506'
  to: '0xd01089e1b5c90820b791ab36d22605093f84b4e0'
  ok: true
  says: 'the open payment, in block 13,073,396'
  for: [evidence-2, whose, notes]
- id: owner
  storage: '0xd01089e1b5c90820b791ab36d22605093f84b4e0'
  slot: '0x0'
  is: '0x000000000000000000000000559cd0f09fcaa1478446e35ae7a871541f60d358'
  says: 'the owner is 0x559cd0f0'
  for: [justification, evidence-1, notes]
- id: connector
  storage: '0xd01089e1b5c90820b791ab36d22605093f84b4e0'
  slot: '0x2'
  is: '0x0000000000000000000000007fbff4d1e90ecd76da5db06d08706bbb1b23703b'
  says: 'the connector is 0x7fbff4d1'
  for: [notes]
- id: cut
  storage: '0xd01089e1b5c90820b791ab36d22605093f84b4e0'
  slot: '0x3'
  is: '0x00000000000000000000000000000000000000000000000000000000000001f4'
  says: 'the owner takes 500 basis points'
  for: [notes]
- id: payee-code
  code: '0x7b6107f5df88b23643511718fffe0865673b8dd8'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xd01089e1b5c90820b791ab36d22605093f84b4e0']
  is: 455000000000000000
  says: 'the contract holds 0.455 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a631-5b89-72d1-9867-e512c78ced02, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: push-coded: the owner's refund reverts with code at the buyer; the deposit tx and storage reads back the open 0.415 ETH order"
  claims: "34fb125b62df92099cae97fa4ffccb2679c2666ac2041933c838aa50523351f0"
related: []
---

## What happens

Buyers pay for orders into this escrow. Only its operator then pays the seller or refunds the buyer, with transfer. If the account to be paid has code that can't take the 2,300-gas stipend, the call reverts, and that party can't take the ETH out itself.

## Evidence

- [The refund function](https://etherscan.io/address/0xd01089e1b5c90820b791ab36d22605093f84b4e0#code) is for the owner alone; it pays the stored buyer with transfer, so a refusal reverts it.
- [The contract](https://etherscan.io/address/0xd01089e1b5c90820b791ab36d22605093f84b4e0#code) holds 0.455 ETH, 0.4150 of it 0x7b6107f5's [payment](https://etherscan.io/tx/0x18a277926bba8d3744caa267c9960077f645bd6c61c29e2039efeeae7e255506) for an order nobody settled.

## Reviewer notes

### Mechanism

0xc1409fe7(order, ...) stores the buyer and its ETH under the order's number. 0xdc2aea70, only for the connector contract at 0x7fbff4d1, pays the seller named in the operator's reply and a 5% cut to the owner. 0x4f39556b(order, buyer), only for the owner 0x559cd0f0, refunds the stored buyer. All use a CALL that carries the 2,300-gas stipend, and a failure reverts the call.

At the block: balance 0.455 ETH, the owner's cut 500 basis points. Order 0x2c1a, paid in block 13,073,396 (August 2021), is still open with 0.4150 ETH, and the simulated call refunds it. The owner's withdraw() takes the whole balance; nothing obliges it to pay a buyer from its own account. The buyer 0x7b6107f5: no code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim by the buyer or the seller: none in the decompiled code.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5021: confirmed by a second reader: the payout path, its sender and what a refusal leaves read again; every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
