---
id: contract-4e4c2801-stipend-locked-payout
format: 2
title: 'Deposit queue pays only by sends that anyone can trigger'
status: candidate
severity: INFORMATIONAL
justification: 'Anyone may pay the queue and loses nothing if a send fails; a coded depositor''s payout is marked paid.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4e4c2801e5373548725642ae8753f701fbfd31a9"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4e4c2801e5373548725642ae8753f701fbfd31a9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x25434b5eaafb9e16cd80e63d39e3081132ba30df"
value:
  usd: 160
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued depositor''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves its ETH.'
evidence_level: bytecode
checks:
- id: fn-payout
  bytecode: '0x4e4c2801e5373548725642ae8753f701fbfd31a9'
  has: '0x639a76c4b2'
  says: 'the code has the selector 0x9a76c4b2'
  for: [what, notes]
- id: push-plain
  call: '0x28c6c06298d514db089934071355e5743bf21d60'
  data: '0x00000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  override:
    '0x28c6c06298d514db089934071355e5743bf21d60':
      code: '0x3415600657005b73b4e8a1326e19500fdfa48f0be418dcbb111a106531611fe0527f0000000000000000000000000000000000000000000000000000000000000000610000527f0000000000000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000000000000000000000734e4c2801e5373548725642ae8753f701fbfd31a95af161200052611fe05173b4e8a1326e19500fdfa48f0be418dcbb111a10653103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000015181ff25a98000'
  says: 'a third party''s call pays the queued depositor 0.095 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x28c6c06298d514db089934071355e5743bf21d60'
  data: '0x00000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  override:
    '0x28c6c06298d514db089934071355e5743bf21d60':
      code: '0x3415600657005b73b4e8a1326e19500fdfa48f0be418dcbb111a106531611fe0527f0000000000000000000000000000000000000000000000000000000000000000610000527f0000000000000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000000000000000000000734e4c2801e5373548725642ae8753f701fbfd31a95af161200052611fe05173b4e8a1326e19500fdfa48f0be418dcbb111a10653103612020526040612000f3'
    '0xb4e8a1326e19500fdfa48f0be418dcbb111a1065':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: next
  storage: '0x4e4c2801e5373548725642ae8753f701fbfd31a9'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: 'deposit 4, counted from 0, is next'
  for: [evidence-2, notes]
- id: count
  storage: '0x4e4c2801e5373548725642ae8753f701fbfd31a9'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000009'
  says: '9 deposits have been made'
  for: [evidence-2, notes]
- id: head
  storage: '0x4e4c2801e5373548725642ae8753f701fbfd31a9'
  slot: '0xdf6966c971051c3d54ec59162606531493a51404a002842f56009d7e5cf4a8df'
  is: '0x000000000000000000000000b4e8a1326e19500fdfa48f0be418dcbb111a1065'
  says: 'deposit 4 is 0xb4e8a132''s'
  for: [evidence-2, notes]
- id: head-code
  code: '0xb4e8a1326e19500fdfa48f0be418dcbb111a1065'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x4e4c2801e5373548725642ae8753f701fbfd31a9']
  is: 107000000000000000
  says: 'the contract holds 0.107 ETH'
  for: [evidence-2, whose, notes]
- id: addjp
  selector: '0x4e4c2801e5373548725642ae8753f701fbfd31a9'
  fn: addJP(address)
  says: '0x9a76c4b2 is addJP(address), as in x2jpCredit''s source'
  for: [notes]
- id: paydeposits
  selector: '0x4e4c2801e5373548725642ae8753f701fbfd31a9'
  fn: payDeposits(uint256)
  says: 'the code has payDeposits(uint256), as in x2jpCredit''s source'
  for: [notes]
- id: paused
  call: '0x4e4c2801e5373548725642ae8753f701fbfd31a9'
  fn: paused()(bool)
  is: false
  says: 'deposits are open'
  for: [notes]
- id: jackpot
  call: '0x4e4c2801e5373548725642ae8753f701fbfd31a9'
  fn: jackpotAmount()(uint256)
  is: 95000000000000000
  says: 'the jackpot counter is 0.095 ETH, the amount the executed payout sends'
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract lines up deposits for a fixed return, and anyone can call its payout function, which pays the due deposits in order with send. If a depositor's account has code that can't take the 2,300-gas stipend, its payout is marked as paid and stays in the contract.

## Evidence

- [The payout function](https://etherscan.io/address/0x4e4c2801e5373548725642ae8753f701fbfd31a9#code) is open to anyone; it pays the due deposits with an unchecked send and moves on either way.
- [The contract](https://etherscan.io/address/0x4e4c2801e5373548725642ae8753f701fbfd31a9#code) holds 0.107 ETH; 5 of 9 deposits are unpaid, and a call by anyone would pay their owner, 0xb4e8a132, now.

## Reviewer notes

### Mechanism

The code has the functions of x2jpCredit (addJP(address) at 0x9a76c4b2, payDeposits(uint256)); its fallback takes deposits and runs the payout, which takes a number of deposits, marks each due one as paid and sends its payout with a CALL that carries the 2,300-gas stipend. In the executed call a refusal did not stop the queue: the call succeeded and the coded depositor got nothing. So a refusal costs the depositor its own payout and does not block those behind it, unlike the other contracts of the same ruling.

The depositor can make the call itself as long as its account's code takes a 2,300-gas transfer once warm, but anyone else can make it first.

At the block: 9 deposits, 4 paid; the other five are 0xb4e8a132's (no code) and are all due; balance 0.107 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim that pays the depositor alone: none in the code.

### Questions

- The executed payout sends 0xb4e8a132 exactly the jackpot counter (0.095 ETH), so what a third party's call pays now is the jackpot, not a queued deposit. In x2jpCredit's verified source, which has the same functions, the jackpot payout also sends the rest of the balance to the owner and pauses deposits; this address's code was not traced that far. Should What happens and the evidence describe the jackpot payout, and does that sweep take the ETH the unpaid deposits wait on?

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4460: the selector 0x9a76c4b2 is addJP(address), not deposit(address); kept a candidate with the question above.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
