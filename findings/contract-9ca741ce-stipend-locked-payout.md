---
id: contract-9ca741ce-stipend-locked-payout
format: 2
title: 'A lottery winner whose code refuses the prize loses it to the next draw'
status: confirmed
severity: INFORMATIONAL
justification: 'The oracle''s callback pays the pot by transfer; a coded winner makes it revert, and a new draw can pick another player.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x9ca741ce9386dac5470c6f6691afccce0bd88c1c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9ca741ce9386dac5470c6f6691afccce0bd88c1c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x908488406feb4ae1718d18ce548e3b1897517624"
value:
  usd: 12
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Keep the account you buy tickets with free of code that can''t take 2,300 gas until the draw; no function lets you claim.'
evidence_level: bytecode
checks:
- id: fn-761aef78
  bytecode: '0x9ca741ce9386dac5470c6f6691afccce0bd88c1c'
  has: '0x63761aef78'
  says: 'the ticket sale BuyTicket()'
  for: [what, evidence-1, justification]
- id: fn-1fe543e3
  bytecode: '0x9ca741ce9386dac5470c6f6691afccce0bd88c1c'
  has: '0x631fe543e3'
  says: 'the oracle''s callback, rawFulfillRandomWords'
  for: [what, evidence-1, justification]
- id: push-plain
  call: '0x9ca741ce9386dac5470c6f6691afccce0bd88c1c'
  data: '0x1fe543e30db222dc60a4fcd05d89635e41149df0f7dc5a740f78068bc0ffbc21dc0dc034000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  override:
    '0x9ca741ce9386dac5470c6f6691afccce0bd88c1c':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x000000000000000000000000000000000000000000000000001c6bf526340000'
  is: 0x
  says: 'with the target lowered to 0.008 ETH, the callback pays the drawn buyer'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x9ca741ce9386dac5470c6f6691afccce0bd88c1c'
  data: '0x1fe543e30db222dc60a4fcd05d89635e41149df0f7dc5a740f78068bc0ffbc21dc0dc034000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  override:
    '0x9ca741ce9386dac5470c6f6691afccce0bd88c1c':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x000000000000000000000000000000000000000000000000001c6bf526340000'
    '0xb2bd1102a3a791a60cacb517d6cfec7fcc210c79':
      code: '0x60005460005560006000f3'
  reverts: true
  says: 'the same with code at that account that needs more than 2,300 gas: the callback reverts'
  for: [evidence-1, justification, what, action]
- id: subscription
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  fn: getSubscription(uint64)(uint96,uint64,address,address[])
  args: [840]
  is: [23104529521547316777, 1, '0x908488406feb4ae1718d18ce548e3b1897517624', ['0x9ca741ce9386dac5470c6f6691afccce0bd88c1c']]
  says: 'the subscription holds 23.1045 LINK and serves this contract'
  for: [evidence-2, notes]
- id: target
  storage: '0x9ca741ce9386dac5470c6f6691afccce0bd88c1c'
  slot: '0xe'
  is: '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: 'the target is 1 ETH'
  for: [what, notes]
- id: tickets
  storage: '0x9ca741ce9386dac5470c6f6691afccce0bd88c1c'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: '8 tickets are sold'
  for: [evidence-2, notes]
- id: payee-code
  code: '0xb2bd1102a3a791a60cacb517d6cfec7fcc210c79'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x9ca741ce9386dac5470c6f6691afccce0bd88c1c']
  is: 8000000000000000
  says: 'the contract holds 0.008 ETH'
  for: [evidence-2, whose, notes]
- id: fn-54a27b2d
  bytecode: '0x9ca741ce9386dac5470c6f6691afccce0bd88c1c'
  has: '0x6354a27b2d'
  says: 'the owner''s setter for the pending request flag, 0x54a27b2d'
  for: [notes]
- id: owner-flag
  call: '0x9ca741ce9386dac5470c6f6691afccce0bd88c1c'
  data: '0x54a27b2d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Only owner can set request pending.'
  says: 'only the owner can clear the pending flag'
  for: [justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29e26-699c-76e3-beaf-c64f7d5f23fa, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: push-plain/push-coded show the callback pays the drawn buyer by transfer and reverts once it has code; only the owner can clear the pending flag (0x54a27b2d) for a new draw."
  claims: "8325c30a0a8dd03cbcce23bf84df5f5639bfda7914dc37183fb226871799c785"
related: []
---

## What happens

This lottery sells tickets for 0.001 ETH each. Once it holds 1 ETH, Chainlink's callback pays 99% to a drawn ticket's buyer with transfer. If that account has code that can't take the 2,300-gas stipend, the callback reverts, and a new draw can give the pot to another buyer.

## Evidence

- [The callback](https://etherscan.io/address/0x9ca741ce9386dac5470c6f6691afccce0bd88c1c#code) can be sent only by Chainlink's coordinator and pays the drawn buyer with a 2,300-gas transfer.
- [The contract](https://etherscan.io/address/0x9ca741ce9386dac5470c6f6691afccce0bd88c1c#code) holds 0.008 ETH from 8 tickets, and its Chainlink subscription is funded.

## Reviewer notes

### Mechanism

BuyTicket() (0x761aef78) stores the buyer once per ticket. rawFulfillRandomWords (0x1fe543e3) picks a ticket; when the balance has reached the target it pays 99% to the buyer and 1% to the owner, each with a CALL that carries the 2,300-gas stipend. A refusal reverts the callback, and the coordinator does not repeat it: the tickets stay, and the pending flag the request set stays set. Only the owner can clear that flag (0x54a27b2d); a ticket bought once the balance has reached the target then requests a new draw, which picks a ticket holder again.

At the block: balance 0.008 ETH, target 1 ETH, 8 tickets, subscription 840 funded and used by this contract alone. The VRF v2 coordinator still answers (its last fulfilment was in block 26,428,818). The simulation repeats an earlier request's callback with the target lowered to 0.008 ETH, so that it pays; the drawn buyer is 0xb2bd1102 (no code). Tickets were last bought in December 2025; the sale is open.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call at the block from the coordinator's address, with the target lowered to 0.008 ETH: the callback succeeds while the drawn buyer has no code, and reverts once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim or refund by a buyer in the decompiled code: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4547: filed as a candidate under PQ-40 from a scan of games whose payout runs only in an oracle's callback.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
