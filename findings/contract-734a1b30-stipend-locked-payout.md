---
id: contract-734a1b30-stipend-locked-payout
format: 2
title: 'Third spot game pays commissions only by a transfer its owner sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner pays commissions, by transfer; a coded participant can''t be paid, and nothing obliges the owner to.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x734a1b3098cb0e5a4576a1ee0596f8d619475b36"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x734a1b3098cb0e5a4576a1ee0596f8d619475b36#code
  proxy_of:
  copies: 3
  family: '0x12d08bd609d0cef725357d5afef6d143da01e883aa4b45ae106340530e2e726a'
  upgradeable:
  admin: "0x2c4c97388c10667d904a012539ca5759dd2b6ef2"
value:
  usd: 150
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or keep a failed commission owed; until then the owner can withdraw and pay a participant by hand.'
evidence_level: bytecode
checks:
- id: fn-buyspot
  selector: '0x734a1b3098cb0e5a4576a1ee0596f8d619475b36'
  fn: buySpot()
  says: 'the code has buySpot()'
  for: [what]
- id: fn-d37c5755
  bytecode: '0x734a1b3098cb0e5a4576a1ee0596f8d619475b36'
  has: '0x63d37c5755'
  says: 'the owner''s processing function 0xd37c5755'
  for: [what, evidence-1, justification]
- id: fn-withdraw
  selector: '0x734a1b3098cb0e5a4576a1ee0596f8d619475b36'
  fn: withdraw(address)
  says: 'the owner''s withdraw(address)'
  for: [evidence-2, action, notes]
- id: real
  tx: '0x2b2841a5e5672942436d8760f44098e28b5d26ae7a49e725de47ccdc57f7257b'
  to: '0x734a1b3098cb0e5a4576a1ee0596f8d619475b36'
  ok: true
  says: 'the real payout, in block 5,373,808'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x2c4c97388c10667d904a012539ca5759dd2b6ef2'
  data: '0x00000000'
  from: '0x2c4c97388c10667d904a012539ca5759dd2b6ef2'
  at: 5373807
  override:
    '0x2c4c97388c10667d904a012539ca5759dd2b6ef2':
      code: '0x36600557005b73699d53cd35d253faee82985019f54bc259860eae31611fe0527fd37c575500000000000000000000000000000000000000000000000000000000610000527f00000001000000000000000000000000753f65e3019092f7810de5cd402aa6e3610020527f546ce3e400000000000000000000000000000000000000000000000000000000610040527f00000000000000000000000000000000699d53cd35d253faee82985019f54bc2610060527f59860eae00000000000000000000000000000000000000000000000000000000610080527f00000000000000000000000000000000000000000000000000000000000000006100a0527f00000001000000000000000000000000000000000000000000000000000000006100c0527f00000001000000000000000000000000000000000000000000000000000000006100e052600060006100e460007f000000000000000000000000000000000000000000000000000000000000000073734a1b3098cb0e5a4576a1ee0596f8d619475b365af161200052611fe05173699d53cd35d253faee82985019f54bc259860eae3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000e35fa931a0000'
  says: 'the owner''s processing call pays a stored participant 0.004 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x2c4c97388c10667d904a012539ca5759dd2b6ef2'
  data: '0x00000000'
  from: '0x2c4c97388c10667d904a012539ca5759dd2b6ef2'
  at: 5373807
  override:
    '0x2c4c97388c10667d904a012539ca5759dd2b6ef2':
      code: '0x36600557005b73699d53cd35d253faee82985019f54bc259860eae31611fe0527fd37c575500000000000000000000000000000000000000000000000000000000610000527f00000001000000000000000000000000753f65e3019092f7810de5cd402aa6e3610020527f546ce3e400000000000000000000000000000000000000000000000000000000610040527f00000000000000000000000000000000699d53cd35d253faee82985019f54bc2610060527f59860eae00000000000000000000000000000000000000000000000000000000610080527f00000000000000000000000000000000000000000000000000000000000000006100a0527f00000001000000000000000000000000000000000000000000000000000000006100c0527f00000001000000000000000000000000000000000000000000000000000000006100e052600060006100e460007f000000000000000000000000000000000000000000000000000000000000000073734a1b3098cb0e5a4576a1ee0596f8d619475b365af161200052611fe05173699d53cd35d253faee82985019f54bc259860eae3103612020526040612000f3'
    '0x699d53cd35d253faee82985019f54bc259860eae':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  call: '0x734a1b3098cb0e5a4576a1ee0596f8d619475b36'
  fn: owner()(address)
  is: '0x2c4c97388c10667d904a012539ca5759dd2b6ef2'
  says: 'the owner is 0x2c4c9738'
  for: [evidence-2, notes]
- id: total
  call: '0x734a1b3098cb0e5a4576a1ee0596f8d619475b36'
  fn: totalBalance()(uint256)
  is: 100000000000000000
  says: 'totalBalance equals the balance'
  for: [evidence-2, whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x734a1b3098cb0e5a4576a1ee0596f8d619475b36']
  is: 100000000000000000
  says: 'the contract holds 0.1 ETH'
  for: [evidence-2, whose, notes]
- id: same-size
  code: '0x734a1b3098cb0e5a4576a1ee0596f8d619475b36'
  is: contract
  bytes: 5608
  says: 'the runtime code is 5,608 bytes'
  for: [notes]
- id: twin-size
  code: '0x1f772db718238d8413bad9b309950a9c5286fd71'
  is: contract
  bytes: 5608
  says: 'the carded twin 0x1f772db7''s runtime code is also 5,608 bytes'
  for: [notes]
- id: twin-run
  bytecode: '0x1f772db718238d8413bad9b309950a9c5286fd71'
  has: '60002060020160006101000a81548173ffffffffffffffffffffffffffffffff'
  says: 'the twin''s code has this contract''s 32 bytes at offset 2,804'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: same code as confirmed 0x1f772db7 (size and run checks, hashes match); only the owner's 0xd37c5755 pays, by stipend CALL that reverts; push runs back it"
  claims: "f9ec4b7dc21d500c9e791e800304bc3bfd5a69809d5b156ed6047666436d349a"
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies set to 3 to match its copies list; checks pass at block 26,660,000."
  claims: "bf210c94de5a6aa096f3a26da84826aae373874c05572cde31c6c658518dabff"
related: []
---

## What happens

Participants buy spots in this contract, and its owner then processes each purchase and pays commissions to earlier participants with transfer. If such a participant's account has code that can't take the 2,300-gas stipend, the payment reverts and the ETH stays. Participants can't claim.

## Evidence

- [The processing function](https://etherscan.io/address/0x734a1b3098cb0e5a4576a1ee0596f8d619475b36#code) is for the owner alone and pays a stored participant with transfer; a refusal reverts the whole call.
- [The contract](https://etherscan.io/address/0x734a1b3098cb0e5a4576a1ee0596f8d619475b36#code) holds 0.1 ETH. Its owner, 0x2c4c9738, can also withdraw all of it to any address, but nothing obliges it to pay.

## Reviewer notes

### Mechanism

buySpot() (also the fallback) takes a participant's ETH. 0xd37c5755 is owner-only: it records the purchase, takes a commission off totalBalance and pays it to the participant stored for the spot it is given, with a CALL that carries the 2,300-gas stipend. A failure reverts. No function lets a participant take ETH. Contract 0x1f772db7 runs the same code and has a card of its own.

The owner's path: withdraw(address), only the owner 0x2c4c9738, sends totalBalance to any address. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance and totalBalance 0.1 ETH. The last commission was paid in block 5,373,808 (April 2018), and the owner withdrew once after it. Dormant: only the owner's call pays.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Same code as 0x1f772db7, already carded: both runtimes are 5,608 bytes and share the 32 bytes at offset 2,804; the full code hashes match at the block.
- Executed as a read-only call on the state before a real payout (block 5,373,808), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Not established: which part of the balance is owed as commissions. The code keeps no per-user debt.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40; the contract runs the same code as one already carded.
- 2026-12-22: #4529: same-code claim backed by checks: both runtimes' sizes and a 32-byte run of this code in the carded twin's; the full code hashes match at the block.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
