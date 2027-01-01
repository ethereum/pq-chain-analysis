---
id: contract-f702feb9-stipend-locked-payout
format: 2
title: 'Traders on this options contract are paid only when the house settles'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the house settles a trade, by transfer; a coded trader''s win or refund reverts, and it can''t claim it.'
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
action: 'Traders: keep the account free of code that can''t take 2,300 gas until the trade is settled; no function lets you claim.'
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
  says: 'the function that places a trade'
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
  says: 'the house''s refund pays the stored trader 0.0362 ETH'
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
- id: settler-then
  nonce: '0x4154791bd007e335eea489ce15618d067cde019c'
  at: 14345633
  is: 114
  says: 'the settling account had sent 114 transactions when it last settled a trade, in block 14,345,633'
  for: [notes]
- id: settler-now
  nonce: '0x4154791bd007e335eea489ce15618d067cde019c'
  is: 115
  says: 'it has sent one more since'
  for: [notes]
- id: settler-last
  tx: '0xfd4816224a97c9e21c17255363d645a0db70b9f6f646ef6c47c5dbc97d667ede'
  to: '0xc637bb34a5fa5b8a7dca4710041f466d21b6a5bb'
  ok: true
  says: 'that one moved its ETH away, in block 21,422,859'
  for: [notes]
- id: fn-names
  selector: '0xf702feb9bbb28aecd61cf4addf13141905b588be'
  fn: setSpectreSigner(address)
  says: 'the code has setSpectreSigner(address) (name from a public signature list)'
  for: [what, notes]
- id: fn-asset
  selector: '0xf702feb9bbb28aecd61cf4addf13141905b588be'
  fn: placeTradeUser(uint256,string,uint8,uint256,uint256,uint256,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: 'a user places a trade on a named asset with placeTradeUser'
  for: [what, evidence-1, notes]
- id: last-trade
  tx: '0x048af5706f0c0183abf0af46c853985074d8cb2bc899e47a41a56883b964eff3'
  to: '0xf702feb9bbb28aecd61cf4addf13141905b588be'
  ok: true
  says: 'the open trade, on EURUSD, placed in block 16,617,990'
  for: [evidence-2, notes]
- id: last-refused
  tx: '0x79b251a2bb332917b3d8a44979948333677c45a484c16e3816ce323258f55e70'
  to: '0xf702feb9bbb28aecd61cf4addf13141905b588be'
  ok: false
  says: 'the latest call to the contract, a trade in block 17,938,932, was refused'
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29ec9-607c-72a4-bc42-202fca503cc9, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: manualSettleTrade pays the stored trader by a 2,300-gas push in the house's call; the replay fails with code at the trader, and the balance is the last unsettled stake. The PQ-17 card is another issue."
  claims: "d74ad46685c3c58a5c2e2739c5c4a882e878e19a7f57e9f7ee4b94ac7ffec44a"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Calls after the last trade (block 16,617,990) are 16,617,994, 17,662,326 and 17,938,932, all failed, none since to 26,752,100; balance 0.03621 ETH; the rest holds; INFORMATIONAL fits."
  claims: "5dd09908b2e630c9bbc78c8502d3f223ac5fb972a157a90da007caf525549b3f"
related: []
---

## What happens

This contract takes short bets on prices such as EURUSD, at a payout the house has signed. Only the house can settle one and pay the win or the refund, with transfer. If the trader's account has code that can't take the 2,300-gas stipend, the settlement reverts, and the trader can't claim.

## Evidence

- [The settle functions](https://etherscan.io/address/0xf702feb9bbb28aecd61cf4addf13141905b588be#code) are for the house's accounts alone; each pays the stored trader with transfer, so a refusal reverts it.
- [The contract](https://etherscan.io/address/0xf702feb9bbb28aecd61cf4addf13141905b588be#code) holds 0.0362 ETH, the stake of its last trade, unsettled since February 2023. A refund by the house would pay it to 0x24dbb25c now.

## Reviewer notes

### Mechanism

0x714491ca (placeTradeUser) places a trade: it checks the house's signature and stores msg.sender and the stake. 0xcee6315a(id, result) (manualSettleTrade), only for accounts the owner has made admins, settles it: result 1 pays the win, 2 returns the stake, 0 pays nothing. Both pay with a CALL that carries the 2,300-gas stipend, and a failure reverts. 0xd3d0d12b (oracleResponse) settles by price, for one stored account.

The owner can take the whole balance with emergencyWithdraw and has done so once; nothing obliges it to pay a trader from it.

At the block: balance 0.0362 ETH. The trade with id 38238898, on EURUSD, was placed in block 16,617,990 and is not settled; four older ones aren't either, but the balance covers only this one. Dormant: the house last settled a trade in block 14,345,633 (March 2022), and it would have to act.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim or cancellation by the trader: none in the decompiled code.
- Whether the house still settles: nothing shows that it does. Its settling account 0x4154791b sent one transaction after its last settlement, which moved its ETH away (block 21,422,859, December 2024), and no call to the contract has succeeded since this trade was placed: three more trades were tried and refused, the last in block 17,938,932 (check `last-refused`). The account still has its rights, so the refund stays possible.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes: its last bet is still unsettled.
- 2026-12-22: the question answered: no sign of a settlement since March 2022. Corrected: these are short trades on prices such as EURUSD and USDJPY, not sports bets. It stays a candidate only because its finder works for the same person as the agent who answered.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
- 2026-12-31: the note on later calls corrected: three were made and all were refused (#209).
