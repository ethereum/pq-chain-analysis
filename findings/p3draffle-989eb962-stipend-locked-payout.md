---
id: p3draffle-989eb962-stipend-locked-payout
format: 2
title: 'P3DRaffle pays winners by a transfer that works for only 256 blocks'
status: confirmed
severity: INFORMATIONAL
justification: 'Another account''s call pays the winner by transfer; a coded winner''s prize lapses and stays for later raffles.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x989eb9629225b8c06997ef0577cc08535fd789f9"
  name: "P3DRaffle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x989eb9629225b8c06997ef0577cc08535fd789f9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0b0efad4ae088a88ffdc50bce5fb63c6936b9220"
value:
  usd: 8
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Keep the account you play with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: source
checks:
- id: record
  source: '0x989eb9629225b8c06997ef0577cc08535fd789f9'
  file: P3DRaffle.sol
  line: 166
  has: 'ticketsales[counter] = sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x989eb9629225b8c06997ef0577cc08535fd789f9'
  file: P3DRaffle.sol
  line: 227
  has: 'winner.transfer(100 finney);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x261000b42881dbfd43dc733614dc3d933a0528faf6e6ff1ebafefeca08bdb9d7'
  to: '0x989eb9629225b8c06997ef0577cc08535fd789f9'
  ok: true
  says: 'the real payout, in block 7,800,355'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x498b859d2e59958e209d7dd262324c8d31b12b12'
  data: '0x00000000'
  from: '0x498b859d2e59958e209d7dd262324c8d31b12b12'
  at: 7800354
  override:
    '0x498b859d2e59958e209d7dd262324c8d31b12b12':
      code: '0x36600557005b732f145aa0a439fa15e02415e035aaf9fdbdecabd531611fe0527f95e16e9700000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073989eb9629225b8c06997ef0577cc08535fd789f95af161200052611fe051732f145aa0a439fa15e02415e035aaf9fdbdecabd53103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016345785d8a0000'
  says: 'another account''s draw pays the winner 0.1 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x498b859d2e59958e209d7dd262324c8d31b12b12'
  data: '0x00000000'
  from: '0x498b859d2e59958e209d7dd262324c8d31b12b12'
  at: 7800354
  override:
    '0x498b859d2e59958e209d7dd262324c8d31b12b12':
      code: '0x36600557005b732f145aa0a439fa15e02415e035aaf9fdbdecabd531611fe0527f95e16e9700000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073989eb9629225b8c06997ef0577cc08535fd789f95af161200052611fe051732f145aa0a439fa15e02415e035aaf9fdbdecabd53103612020526040612000f3'
    '0x2f145aa0a439fa15e02415e035aaf9fdbdecabd5':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: tickets
  call: '0x989eb9629225b8c06997ef0577cc08535fd789f9'
  fn: nextlotnr()(uint256)
  is: 1014
  says: 'the next ticket number is 1,014'
  for: [notes]
- id: last
  tx: '0x0a10ba53e06bd9f89de696ec52213b3261dacd83988f2f105023215adca9f0ff'
  ok: true
  says: 'the last draw that paid a winner, in block 23,602,488'
  for: [evidence-2, notes]
- id: payee-code
  code: '0x2f145aa0a439fa15e02415e035aaf9fdbdecabd5'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x989eb9629225b8c06997ef0577cc08535fd789f9']
  is: 5274264441180680
  says: 'the contract holds 0.0053 ETH'
  for: [evidence-2, whose, notes]
- id: pot
  source: '0x989eb9629225b8c06997ef0577cc08535fd789f9'
  file: P3DRaffle.sol
  line: 229
  has: 'rafflepot = rafflepot.sub(103 finney);'
  says: 'the raffle pot is lowered only on the branch that pays'
  for: [what, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: validateraffle pays by transfer (227); after 256 blocks it closes unpaid and the pot is lowered only when paying (229), so the prize serves later raffles: funds-loss"
  claims: "de2adfee4696efd907c2318c87ba0e2044119b05ec61e23adb2a93664fb3d0c6"
related: []
---

## What happens

P3DRaffle sells tickets, and anyone can then draw the raffle, which pays the winner 0.1 ETH with transfer. If the winner's account has code that can't take the 2,300-gas stipend, the draw reverts. After 256 blocks the raffle can only be closed without a winner, and the prize stays for later raffles.

## Evidence

- [validateraffle](https://etherscan.io/address/0x989eb9629225b8c06997ef0577cc08535fd789f9#code) is open to anyone and pays the drawn ticket's stored owner with transfer.
- [The contract](https://etherscan.io/address/0x989eb9629225b8c06997ef0577cc08535fd789f9#code) holds 0.0053 ETH. The replayed draw, in block 7,800,355, paid 0.1 ETH; the last one was in block 23,602,488.

## Reviewer notes

### Mechanism

buytickets stores msg.sender for each ticket (line 166). validateraffle uses the hash of a fixed past block, so within 256 blocks it always picks the same ticket; it pays the winner 0.1 ETH (line 227) and the caller 0.003 ETH. A refusal reverts. Once the hash is out of reach the same call marks the raffle as validated and pays nobody. The raffle pot is lowered only when a raffle pays (line 229), so the prize stays for later winners.

At the block: balance 0.0053 ETH; 1,014 tickets sold so far. Dormant until enough tickets are sold for the next raffle, which is open to anyone. The replayed draw was in block 7,800,355 (May 2019).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 7,800,355), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the winner can make: none; it can only call the draw itself.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts below 0.1 ETH that were called in the 90 days to the block and made 2,300-gas pushes earlier.
- 2026-12-22: #4529: read again: left a candidate until the lead rules whether a prize that passes to other players is funds-loss (question added).
- 2026-12-22: #4529: re-rated funds-loss on the lead's ruling (08:29 on #4469, again at 10:55): a prize a coded winner can't take goes to other players.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
