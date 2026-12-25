---
id: contract-566ac89e-stipend-locked-payout
format: 2
title: 'Ticket lottery pays its winner only by a send another player triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'The last ticket''s buyer triggers the prize by unchecked send; a coded winner gets nothing and the draw is cleared.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x566ac89e90c4b55961371dce118308ebf5e6fcaf"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x566ac89e90c4b55961371dce118308ebf5e6fcaf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1499
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Buy tickets only from an account free of code that can''t take 2,300 gas; nothing can pay the prize again.'
evidence_level: bytecode
checks:
- id: fn-buyticket
  selector: '0x566ac89e90c4b55961371dce118308ebf5e6fcaf'
  fn: buyTicket(uint256)
  says: 'the code has buyTicket(uint256), which also draws'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7386e1daaef619159d7a95757fd28b284ee0a29dc431611fe0527f67dd74ca00000000000000000000000000000000000000000000000000000000610000527f0000000000000000000000000000000000000000000000000000000000000000610020525f5f6100245f7f00000000000000000000000000000000000000000000000000005af3107a400073566ac89e90c4b55961371dce118308ebf5e6fcaf5af161200052611fe0517386e1daaef619159d7a95757fd28b284ee0a29dc43103612020526040612000f3'
    '0x566ac89e90c4b55961371dce118308ebf5e6fcaf':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000000000000000000000000000000000000000000005'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000005'
        '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ace': '0x00000000000000000000000086e1daaef619159d7a95757fd28b284ee0a29dc4'
        '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5acf': '0x00000000000000000000000086e1daaef619159d7a95757fd28b284ee0a29dc4'
        '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ad0': '0x00000000000000000000000086e1daaef619159d7a95757fd28b284ee0a29dc4'
        '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ad1': '0x00000000000000000000000086e1daaef619159d7a95757fd28b284ee0a29dc4'
        '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ad2': '0x00000000000000000000000086e1daaef619159d7a95757fd28b284ee0a29dc4'
        '0x89327f9267325cac9c0e7a559cf12cc0c75a736eeacfaf3600b0d13c9bb56400': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000001c6bf52634000'
  says: 'with five tickets of one player in the draw, a third party''s sixth ticket pays that player 0.0005 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7386e1daaef619159d7a95757fd28b284ee0a29dc431611fe0527f67dd74ca00000000000000000000000000000000000000000000000000000000610000527f0000000000000000000000000000000000000000000000000000000000000000610020525f5f6100245f7f00000000000000000000000000000000000000000000000000005af3107a400073566ac89e90c4b55961371dce118308ebf5e6fcaf5af161200052611fe0517386e1daaef619159d7a95757fd28b284ee0a29dc43103612020526040612000f3'
    '0x566ac89e90c4b55961371dce118308ebf5e6fcaf':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000000000000000000000000000000000000000000005'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000005'
        '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ace': '0x00000000000000000000000086e1daaef619159d7a95757fd28b284ee0a29dc4'
        '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5acf': '0x00000000000000000000000086e1daaef619159d7a95757fd28b284ee0a29dc4'
        '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ad0': '0x00000000000000000000000086e1daaef619159d7a95757fd28b284ee0a29dc4'
        '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ad1': '0x00000000000000000000000086e1daaef619159d7a95757fd28b284ee0a29dc4'
        '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ad2': '0x00000000000000000000000086e1daaef619159d7a95757fd28b284ee0a29dc4'
        '0x89327f9267325cac9c0e7a559cf12cc0c75a736eeacfaf3600b0d13c9bb56400': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x86e1daaef619159d7a95757fd28b284ee0a29dc4':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: limit
  storage: '0x566ac89e90c4b55961371dce118308ebf5e6fcaf'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000006'
  says: 'a draw runs at six tickets'
  for: [what, evidence-2, notes]
- id: count
  storage: '0x566ac89e90c4b55961371dce118308ebf5e6fcaf'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'no ticket is waiting'
  for: [evidence-2, notes]
- id: senders
  storage: '0x566ac89e90c4b55961371dce118308ebf5e6fcaf'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the list of players is empty'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x566ac89e90c4b55961371dce118308ebf5e6fcaf']
  is: 1000000000000000000
  says: 'the contract holds 1 ETH'
  for: [evidence-2, whose, notes]
- id: send
  bytecode: '0x566ac89e90c4b55961371dce118308ebf5e6fcaf'
  has: '60a060020a031691906601c6bf526340009082818181858883f15050'
  says: 'at 0x269 the winner drawn from the slot-2 list gets 0.0005 ETH by a CALL with gas 0 (the stipend only); the result is popped'
  for: [what, evidence-1, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the sixth ticket's call pays the drawn winner by a stipend-only CALL at 0x269, result popped; runs: paid without code, nothing with code; no ticket waits, sales open"
  claims: "353deaaf23c09fc7a99e548f14aca837718f26801b559d7fe8641cc9f729bbcd"
related: []
---

## What happens

This lottery sells tickets for 0.0001 ETH and draws at the sixth one: the last buyer's own call pays the winner with send and clears the draw. A winner whose account has code that can't take the 2,300-gas stipend gets nothing, and the prize stays in the contract. No ticket is waiting now.

## Evidence

- [buyTicket](https://etherscan.io/address/0x566ac89e90c4b55961371dce118308ebf5e6fcaf#code) draws at the sixth ticket and pays the winner with an unchecked send in the last buyer's transaction, then clears the draw.
- [The contract](https://etherscan.io/address/0x566ac89e90c4b55961371dce118308ebf5e6fcaf#code) holds 1 ETH, a reserve it never pays out. No ticket is waiting now; sales are open, and six tickets bring the next payout.

## Reviewer notes

### Mechanism

buyTicket(uint256) takes tickets of 0.0001 ETH and stores the buyer in the array at slot 2. At six tickets it picks a winner from the buyers' numbers and sends it 0.0005 ETH with a CALL at offset 0x269 that carries only the 2,300-gas stipend, then a share to the house 0x21799872, and in some draws the balance above 1 ETH to the same winner. No result is checked and the draw is cleared.

What brings the next payout: six tickets, which anyone can buy; there is no switch to close it.

At the block: no ticket, balance 1 ETH, which is the reserve and no player's.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. The offsets are of the runtime code, read from its disassembly.
- Executed as a read-only call with five tickets written into storage: the winner is paid without code, and gets nothing with code that writes storage.
- Ruled out: another exit for a player: none; the contract has no owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4422 (second reader): confirmed; the send at 0x269 checked in the runtime code.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
