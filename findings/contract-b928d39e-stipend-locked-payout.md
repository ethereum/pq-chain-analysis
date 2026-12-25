---
id: contract-b928d39e-stipend-locked-payout
format: 2
title: 'Service escrow pays sellers only by transfers others send'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the buyer or the admin releases a payment, by transfer; a coded seller blocks it and can''t claim.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb928d39eca9d3eeb98858dc027278b6be697d996"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb928d39eca9d3eeb98858dc027278b6be697d996#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x5e6da06422bb35a08507e005166a37a2e4abd5e7"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Finish open deals before the seller''s account takes code that can''t take 2,300 gas; a seller can''t claim its payment.'
evidence_level: bytecode
checks:
- id: fn-4d68282f
  bytecode: '0xb928d39eca9d3eeb98858dc027278b6be697d996'
  has: '0x634d68282f'
  says: 'the buyer''s releaseFunds(uint256)'
  for: [what, evidence-1, justification]
- id: fn-31dd328d
  bytecode: '0xb928d39eca9d3eeb98858dc027278b6be697d996'
  has: '0x6331dd328d'
  says: 'the admin''s settlement function 0x31dd328d'
  for: [what, evidence-1, notes]
- id: fn-f6a8419e
  bytecode: '0xb928d39eca9d3eeb98858dc027278b6be697d996'
  has: '0x63f6a8419e'
  says: 'createEscrow(address)'
  for: [what, notes]
- id: real
  tx: '0x5e89d9d651aeef993b42855233a179b785aa2c8e1078e3f153a8cce31d22a3e3'
  to: '0xb928d39eca9d3eeb98858dc027278b6be697d996'
  ok: true
  says: 'the real payout, in block 26,227,894'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x5e6da06422bb35a08507e005166a37a2e4abd5e7'
  data: '0x00000000'
  from: '0x5e6da06422bb35a08507e005166a37a2e4abd5e7'
  at: 26227893
  override:
    '0x5e6da06422bb35a08507e005166a37a2e4abd5e7':
      code: '0x36600557005b733165cd928b08d15876d9caa7a2cd441124945f8b31611fe0527f31dd328d00000000000000000000000000000000000000000000000000000000610000527f000000030000000000000000000000003165cd928b08d15876d9caa7a2cd4411610020527f24945f8b00000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073b928d39eca9d3eeb98858dc027278b6be697d9965af161200052611fe051733165cd928b08d15876d9caa7a2cd441124945f8b3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000071afd498d0000'
  says: 'the admin''s settlement pays the chosen party 0.002 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x5e6da06422bb35a08507e005166a37a2e4abd5e7'
  data: '0x00000000'
  from: '0x5e6da06422bb35a08507e005166a37a2e4abd5e7'
  at: 26227893
  override:
    '0x5e6da06422bb35a08507e005166a37a2e4abd5e7':
      code: '0x36600557005b733165cd928b08d15876d9caa7a2cd441124945f8b31611fe0527f31dd328d00000000000000000000000000000000000000000000000000000000610000527f000000030000000000000000000000003165cd928b08d15876d9caa7a2cd4411610020527f24945f8b00000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073b928d39eca9d3eeb98858dc027278b6be697d9965af161200052611fe051733165cd928b08d15876d9caa7a2cd441124945f8b3103612020526040612000f3'
    '0x3165cd928b08d15876d9caa7a2cd441124945f8b':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0x3165cd928b08d15876d9caa7a2cd441124945f8b'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb928d39eca9d3eeb98858dc027278b6be697d996']
  is: 0
  says: 'the contract holds 0 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: only two CALLs, both 0x08fc stipend with revert: releaseFunds (status 2, buyer) and 0x31dd328d (slot-0 admin); no other function pays; push runs back it"
  claims: "682ba11b92d4474aa57e4ba9c6e6d1d2c64f154abf33f3398e8fda88d2dab5b3"
related: []
---

## What happens

Buyers pay for services into this escrow. Once the seller has delivered, only the buyer can release the payment, or the admin after a dispute, with transfer. If the account to be paid has code that can't take the 2,300-gas stipend, the call reverts, and that party can't take the ETH out itself.

## Evidence

- [The release and dispute functions](https://etherscan.io/address/0xb928d39eca9d3eeb98858dc027278b6be697d996#code) are for the buyer and the admin; each pays with transfer, so a refusal reverts it.
- [The contract](https://etherscan.io/address/0xb928d39eca9d3eeb98858dc027278b6be697d996#code) holds 0 ETH: no deal is open. The admin last settled one, for 0.002 ETH, in block 26,227,894.

## Reviewer notes

### Mechanism

createEscrow(seller) stores the buyer, the seller and the payment. The seller marks the service as rendered (0x0a4373a5); then releaseFunds(id) (0x4d68282f), only for the buyer, pays the seller, or a disputed deal is settled by 0x31dd328d(id, payee), only for the admin. Both pay with a CALL that carries the 2,300-gas stipend, and a failure reverts. The admin names the payee, so it could send a coded seller's payment to another account; nothing obliges it.

At the block: balance 0 ETH; the replayed settlement was in block 26,227,894. Dormant until a new deal is opened, which is open to anyone.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 26,227,894), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim by the seller or the buyer: none in the decompiled code.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes in the 90 days to the block and hold less than 0.1 ETH.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
