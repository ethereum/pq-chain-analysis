---
id: contract-f702feb9-stipend-locked-payout
format: 2
title: 'Sports bets are paid only by a transfer that the house sends'
status: candidate
severity: INFORMATIONAL
justification: 'Only the house settles a bet, by transfer; a coded bettor''s win or refund reverts, and it can''t claim it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf702feb9bbb28aecd61cf4addf13141905b588be"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf702feb9bbb28aecd61cf4addf13141905b588be#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x55d585e5db04eb5d235bc086c3f16bac82d1acd0"
value:
  usd: 54
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Bettors: keep the account free of code that can''t take 2,300 gas until the bet is settled; no function lets you claim.'
evidence_level: bytecode
checks:
- id: fn-cee6315a
  bytecode: '0xf702feb9bbb28aecd61cf4addf13141905b588be'
  has: '0x63cee6315a'
  says: 'the house''s settle function 0xcee6315a'
  for: [what, evidence-1, justification]
- id: fn-714491ca
  bytecode: '0xf702feb9bbb28aecd61cf4addf13141905b588be'
  has: '0x63714491ca'
  says: 'the function that places a bet'
  for: [what, notes]
- id: fn-db2e21bc
  bytecode: '0xf702feb9bbb28aecd61cf4addf13141905b588be'
  has: '0x63db2e21bc'
  says: 'emergencyWithdraw()'
  for: [notes]
- id: push-plain
  call: '0x4154791bd007e335eea489ce15618d067cde019c'
  data: '0x00000000'
  from: '0x4154791bd007e335eea489ce15618d067cde019c'
  override:
    '0x4154791bd007e335eea489ce15618d067cde019c':
      code: '0x36600557005b7324dbb25ce48329bd67cc2ea9f51981e5264dd56b31611fe0527fcee6315a00000000000000000000000000000000000000000000000000000000610000527f02477ab200000000000000000000000000000000000000000000000000000000610020527f0000000200000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073f702feb9bbb28aecd61cf4addf13141905b588be5af161200052611fe0517324dbb25ce48329bd67cc2ea9f51981e5264dd56b3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000080a4cd9b512000'
  says: 'the house''s refund pays the stored bettor 0.0362 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x4154791bd007e335eea489ce15618d067cde019c'
  data: '0x00000000'
  from: '0x4154791bd007e335eea489ce15618d067cde019c'
  override:
    '0x4154791bd007e335eea489ce15618d067cde019c':
      code: '0x36600557005b7324dbb25ce48329bd67cc2ea9f51981e5264dd56b31611fe0527fcee6315a00000000000000000000000000000000000000000000000000000000610000527f02477ab200000000000000000000000000000000000000000000000000000000610020527f0000000200000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073f702feb9bbb28aecd61cf4addf13141905b588be5af161200052611fe0517324dbb25ce48329bd67cc2ea9f51981e5264dd56b3103612020526040612000f3'
    '0x24dbb25ce48329bd67cc2ea9f51981e5264dd56b':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0x24dbb25ce48329bd67cc2ea9f51981e5264dd56b'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf702feb9bbb28aecd61cf4addf13141905b588be']
  is: 36210000000000000
  says: 'the contract holds 0.0362 ETH'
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

This contract takes sports bets at odds the house has signed, and only the house can settle one and pay the win or the refund, with transfer. If the bettor's account has code that can't take the 2,300-gas stipend, the settlement reverts, and the bettor can't take the money out itself.

## Evidence

- [The settle functions](https://etherscan.io/address/0xf702feb9bbb28aecd61cf4addf13141905b588be#code) are for the house's accounts alone; each pays the stored bettor with transfer, so a refusal reverts it.
- [The contract](https://etherscan.io/address/0xf702feb9bbb28aecd61cf4addf13141905b588be#code) holds 0.0362 ETH, the stake of its last bet. A refund by the house would pay it to 0x24dbb25c now.

## Reviewer notes

### Mechanism

0x714491ca places a bet: it checks the house's signature and stores msg.sender and the stake. 0xcee6315a(id, result), only for accounts the owner has made admins, settles it: result 1 pays the win, 2 returns the stake, 0 pays nothing. Both pay with a CALL that carries the 2,300-gas stipend, and a failure reverts. 0xd3d0d12b settles by score, for one stored account.

The owner can take the whole balance with emergencyWithdraw and has done so once; nothing obliges it to pay a bettor from it.

At the block: balance 0.0362 ETH. The bet with id 38238898 was placed in block 16,617,990 and is not settled; four older ones aren't either, but the balance covers only this one. Dormant: the house last settled a bet in March 2022, and it would have to act.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim or cancellation by the bettor: none in the decompiled code.

### Questions

- Does the house still settle bets? Its last settlement was in March 2022, and this bet has waited since February 2023.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes: its last bet is still unsettled.
