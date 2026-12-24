---
id: contract-b73a9964-stipend-locked-payout
format: 2
title: 'Operator''s transfer payout fails once a beneficiary''s account has code'
status: candidate
severity: INFORMATIONAL
justification: 'A stored beneficiary is paid only by an operator''s transfer; code at its account that refuses the stipend reverts it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb73a996487265b33c9a4104c38b04e5015a55c72"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb73a996487265b33c9a4104c38b04e5015a55c72#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb62f784b34c3a2dc2c5807e51228e68da4423080"
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay beneficiaries with call, or let them claim; a beneficiary should keep its account free of code that can''t take 2,300 gas.'
evidence_level: bytecode
checks:
- id: fn-pay
  bytecode: '0xb73a996487265b33c9a4104c38b04e5015a55c72'
  has: '0x63b6c6c700'
  says: 'the operator''s payout b6c6c700'
  for: [what, evidence-1, justification]
- id: fn-funds
  bytecode: '0xb73a996487265b33c9a4104c38b04e5015a55c72'
  has: '0x6324600fc3'
  says: 'the operator''s withdrawFunds 0x24600fc3'
  for: [notes]
- id: fn-record
  bytecode: '0xb73a996487265b33c9a4104c38b04e5015a55c72'
  has: '0x638f76ed0b'
  says: 'the record view 0x8f76ed0b'
  for: [notes]
- id: real
  tx: '0xa1e1009bbbb2a3d62997992fa07d51d63ded649d60e186e19b3cbcb6e7c2d58b'
  to: '0xb73a996487265b33c9a4104c38b04e5015a55c72'
  ok: true
  says: 'the real payout, in block 26,527,026'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xb62f784b34c3a2dc2c5807e51228e68da4423080'
  data: '0x00000000'
  from: '0xb62f784b34c3a2dc2c5807e51228e68da4423080'
  at: 26527025
  override:
    '0xb62f784b34c3a2dc2c5807e51228e68da4423080':
      code: '0x7377adb5f9926842737bd4694dc41f3c651fc48f8531611fe0527fb6c6c700000000000000000000000000000000000000000000000000000000006000527f0000000a000000000000000000000000f01d6fd08fdb4675dce89eb21ceece3b6020526379dfc75d60e01b6040526000600060446000600073b73a996487265b33c9a4104c38b04e5015a55c725af161200052611fe0517377adb5f9926842737bd4694dc41f3c651fc48f853103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000005af3107a4000'
  says: 'the operator''s payout sends the stored payee 0.0001 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xb62f784b34c3a2dc2c5807e51228e68da4423080'
  data: '0x00000000'
  from: '0xb62f784b34c3a2dc2c5807e51228e68da4423080'
  at: 26527025
  override:
    '0xb62f784b34c3a2dc2c5807e51228e68da4423080':
      code: '0x7377adb5f9926842737bd4694dc41f3c651fc48f8531611fe0527fb6c6c700000000000000000000000000000000000000000000000000000000006000527f0000000a000000000000000000000000f01d6fd08fdb4675dce89eb21ceece3b6020526379dfc75d60e01b6040526000600060446000600073b73a996487265b33c9a4104c38b04e5015a55c725af161200052611fe0517377adb5f9926842737bd4694dc41f3c651fc48f853103612020526040612000f3'
    '0x77adb5f9926842737bd4694dc41f3c651fc48f85':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at the payee that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: record
  call: '0xb73a996487265b33c9a4104c38b04e5015a55c72'
  data: '0x8f76ed0b000000000000000000000000000000000000000000000000000000000000000a'
  is: '0x00000000000000000000000077adb5f9926842737bd4694dc41f3c651fc48f8500000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b4fbb6881e4f9efcd97321fe6968839c4c0e97970000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006cee6cdf0000000000000000000000000000000000000000000000000000000000000000'
  says: 'record 10 names 0x77adb5f9 as payee for 0.0001 ETH'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb73a996487265b33c9a4104c38b04e5015a55c72']
  is: 1504000000000000
  says: 'the contract holds 0.0015 ETH'
  for: [evidence-2, notes]
- id: operator
  storage: '0xb73a996487265b33c9a4104c38b04e5015a55c72'
  slot: '0x0'
  is: '0x000000000000000000000000b62f784b34c3a2dc2c5807e51228e68da4423080'
  says: 'the operator is 0xb62f784b…'
  for: [admin, notes]
- id: records
  storage: '0xb73a996487265b33c9a4104c38b04e5015a55c72'
  slot: '0x6'
  is: '0x000000000000000000000000000000000000000000000000000000000000000b'
  says: 'eleven records are stored'
  for: [notes]
- id: payee-code
  code: '0x77adb5f9926842737bd4694dc41f3c651fc48f85'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: deposit-1
  tx: '0xbc86eb1e9b24dd5c7e25b1a6d08c5892ebd6bbd293b5107645ea359943768ba1'
  to: '0xb73a996487265b33c9a4104c38b04e5015a55c72'
  ok: true
  says: '0x74a07611, a payee of the records, put ETH in'
  for: [whose, notes]
- id: deposit-2
  tx: '0xd4db976fc28052cf54ed3b3c54bbdd093f6a2767c51daf74714eb38bf6fda359'
  to: '0xb73a996487265b33c9a4104c38b04e5015a55c72'
  ok: true
  says: '0x77adb5f9, a payee of the records, put ETH in'
  for: [whose, notes]
- id: names-another
  call: '0xb73a996487265b33c9a4104c38b04e5015a55c72'
  data: '0xbf5eeb8b00000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000111111111111111111111111111111111111112200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x62394a62c72dd67adcbd96b2bd3dad17a3cdff98'
  is: '0x'
  says: 'the contract''s proposer can record a new payment of 0.0001 ETH to any account it names'
  for: [notes]
- id: takes-back
  call: '0xb73a996487265b33c9a4104c38b04e5015a55c72'
  data: '0x24600fc3'
  from: '0x62394a62c72dd67adcbd96b2bd3dad17a3cdff98'
  is: '0x'
  says: 'the admin can take the whole balance by a direct call'
  for: [notes]
sources:
- who: "skylenet:T-01a2a021-f3ac-71c7-9abe-86b0b68c8b1a, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract holds ETH recorded for beneficiaries and pays each one only when its operator calls the payout, with a 2,300-gas transfer. If a beneficiary's account has code that can't take the stipend, the call reverts and the beneficiary has no way to claim its share.

## Evidence

- [The payout](https://etherscan.io/tx/0xa1e1009bbbb2a3d62997992fa07d51d63ded649d60e186e19b3cbcb6e7c2d58b) in block 26,527,026 pays the stored payee 0.0001 ETH with a 2,300-gas transfer, sent by the operator.
- [The contract](https://etherscan.io/address/0xb73a996487265b33c9a4104c38b04e5015a55c72#code) holds 0.0015 ETH; its eleven records each name a payee and an amount, paid only by the operator's call.

## Reviewer notes

### Mechanism

Runtime (8,301 bytes, unverified). Function 0xb6c6c700(uint256, address) requires its sender to be the stored operator (0xb62f784b…, slot 0); it reads the record at that index, marks it claimed, pays the stored payee `transfer(amount)` and a stored fee receiver, then moves a token. Solidity's `transfer` reverts the whole call when the payee refuses the 2,300-gas stipend, so one coded beneficiary stops its own payout and the operator's call fails. The view 0x8f76ed0b(uint256) returns the record: payee, amount, flags, another address and a timestamp; eleven records are stored (slot 6). Records 5 to 7 and 9 to 10 name 0x77adb5f9 for 0.0001 ETH each; the others name 0x1b54ade4…, 0x74a07611… and 0xa582b28b…. No function lets a payee claim; 0x24600fc3 withdrawFunds lets the operator take the whole balance, and role setters (0xead2531e, 0x4cf8792f, 0x54cae22e, 0x74040acf, 0x01456728) move the roles.

At the block: balance 0.001504 ETH; the operator called the payout twice in the window (records 9 and 10, blocks 26,527,009 and 26,527,026). The contract was deployed in block 24,419,254.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; names not in the code come from public signature lists.
- Executed as a read-only call on the state before the real payout (block 26,527,025), from the operator with a stand-in at its address: the push pays 0x77adb5f9 0.0001 ETH while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim by a payee: none in the decompiled code.
- Ruled out: a setter for a record's payee: none; records are set by the operator, and none changes an existing payee.

### Questions

- Whether this is the pattern at all. The payee of a record is an account the contract's proposer names; an approver approves the record and the operator sends it. If a payee's account refuses the transfer, the proposer can record the payment again to another account, and the admin can take the balance back; both calls pass at the block. PQ-40 excludes a payout to a recipient the signers name, for that reason. A reader for #4723 thinks the same applies here and the entry is not affected; the lead decides.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4675: filed as a candidate under PQ-40 from the scan of contracts that made 2,300-gas pushes; the operator's payout reverts once the payee refuses the stipend.
- 2026-12-23: read for task #4723. Whose ETH it is, is answered: payees such as 0x74a07611 and 0x77adb5f9 put ETH in by plain transfers and were paid out later. Not confirmed: the payee is named by the contract's proposer, who can name another account. The lead is asked.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
