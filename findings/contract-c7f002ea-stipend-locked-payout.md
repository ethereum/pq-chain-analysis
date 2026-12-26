---
id: contract-c7f002ea-stipend-locked-payout
format: 2
title: 'One round winner''s code stops a last-buyer game for everyone'
status: confirmed
severity: INFORMATIONAL
justification: 'The next call pays the last round''s winner by transfer; a coded winner makes it revert, and no new round starts.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc7f002ea146632f03b84f5922ccb8a90d0fe6fd0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc7f002ea146632f03b84f5922ccb8a90d0fe6fd0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2b39393b1a64654c645e4653bf5f64cd6f0aab3f"
value:
  usd: 352
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you play with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: bytecode
checks:
- id: fn-1671f646
  bytecode: '0xc7f002ea146632f03b84f5922ccb8a90d0fe6fd0'
  has: '0x631671f646'
  says: 'the closing call 0x1671f646'
  for: [what, evidence-1, justification]
- id: fn-3262fd9a
  bytecode: '0xc7f002ea146632f03b84f5922ccb8a90d0fe6fd0'
  has: '0x633262fd9a'
  says: 'the players'' own withdrawal, 0x3262fd9a'
  for: [notes]
- id: fn-e2179b8e
  bytecode: '0xc7f002ea146632f03b84f5922ccb8a90d0fe6fd0'
  has: '0x63e2179b8e'
  says: 'the owner''s withdrawal, 0xe2179b8e'
  for: [notes]
- id: push-plain
  call: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  data: '0x00000000'
  from: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  override:
    '0x742d35cc6634c0532925a3b844bc454e4438f44e':
      code: '0x36600557005b73af0fc8cc264b76bd2889a366ff3bd621968ada1431611fe0527f1671f64600000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073c7f002ea146632f03b84f5922ccb8a90d0fe6fd05af161200052611fe05173af0fc8cc264b76bd2889a366ff3bd621968ada143103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000005543df729c0000'
  says: 'a third party''s call pays the ended round''s winner 0.024 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  data: '0x00000000'
  from: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  override:
    '0x742d35cc6634c0532925a3b844bc454e4438f44e':
      code: '0x36600557005b73af0fc8cc264b76bd2889a366ff3bd621968ada1431611fe0527f1671f64600000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073c7f002ea146632f03b84f5922ccb8a90d0fe6fd05af161200052611fe05173af0fc8cc264b76bd2889a366ff3bd621968ada143103612020526040612000f3'
    '0xaf0fc8cc264b76bd2889a366ff3bd621968ada14':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: pot
  storage: '0xc7f002ea146632f03b84f5922ccb8a90d0fe6fd0'
  slot: '0x6'
  is: '0x000000000000000000000000000000000000000000000000006a94d74f430000'
  says: 'the pot is 0.03 ETH'
  for: [notes, evidence-2]
- id: payee-code
  code: '0xaf0fc8cc264b76bd2889a366ff3bd621968ada14'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc7f002ea146632f03b84f5922ccb8a90d0fe6fd0']
  is: 234700000000000000
  says: 'the contract holds 0.2347 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: push-coded: the closing call reverts when the winner's code refuses 2,300 gas, so the round cannot close; e2179b8e is the owner's whole-balance withdrawal"
  claims: "c023c019decf20deb73eb03021d8f9e27832e84936cd38818c1d362c0c8abb8a"
related: []
---

## What happens

In this game the last buyer before the clock runs out wins the pot. The ended round is closed by a call anyone can make, which pays the winner with transfer. If the winner's account has code that can't take the 2,300-gas stipend, that call reverts, the prize stays and no new round starts.

## Evidence

- [The closing call](https://etherscan.io/address/0xc7f002ea146632f03b84f5922ccb8a90d0fe6fd0#code) pays the stored winner with a 2,300-gas transfer before the next round begins, so a refusal reverts it.
- [The contract](https://etherscan.io/address/0xc7f002ea146632f03b84f5922ccb8a90d0fe6fd0#code) holds 0.2347 ETH. The ended round's prize, 0.0240 ETH, is still to be paid to 0xaf0fc8cc.

## Reviewer notes

### Mechanism

0x1671f646 closes a round whose clock has run out: it pays 80% of the pot to the stored last buyer with a CALL that carries the 2,300-gas stipend, then opens the next round. The winner can send that call itself, but code that refuses a warm 2,300-gas transfer fails whoever sends it, and then nobody can close the round. Players withdraw their other balances themselves with getMoney (0x3262fd9a), so those stay reachable, except that it refuses callers with code.

At the block: balance 0.2347 ETH, of which the pot is 0.0300 ETH. The last purchase was in block 6,591,351 (October 2018). The winner 0xaf0fc8cc: no code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: an owner rescue of the prize alone: 0xe2179b8e lets the owner withdraw the whole balance, and nothing obliges it to pay a winner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5021: confirmed by a second reader: the payout path, its sender and what a refusal leaves read again; every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
