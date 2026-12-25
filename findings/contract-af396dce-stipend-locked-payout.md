---
id: contract-af396dce-stipend-locked-payout
format: 2
title: 'LastIsMe pays a round''s winner only by a send the next buyer triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'The next ticket buyer pays the winner by unchecked send; a coded winner''s jackpot rolls into the next round.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xaf396dce15cb9e834ff9187f34f589db22c849a8"
  name: LastIsMe
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaf396dce15cb9e834ff9187f34f589db22c849a8#code
  proxy_of:
  copies: 13
  family: "0x8c638826bd18c2ca0262dde0e392c0e75d34da466799d3ccb2555306e008a03e"
  upgradeable: "no"
  admin: "0x7ac328ebda09d27098e2c40d18bb9c39cb95bc34"
value:
  usd: 1499
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a winning account free of code that can''t take 2,300 gas until its jackpot is paid; nothing else pays it.'
evidence_level: bytecode
checks:
- id: entry
  selector: '0xaf396dce15cb9e834ff9187f34f589db22c849a8'
  fn: buyTicket(address)
  says: 'the code has buyTicket(address), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: winner
  call: '0xaf396dce15cb9e834ff9187f34f589db22c849a8'
  fn: lastPlayer()(address)
  is: '0x6f4250b4c1db1b611e43cbd9a04c4138c7c0af39'
  says: 'the last player, who won the round, is 0x6f4250b4'
  for: [evidence-2, notes]
- id: jackpot
  call: '0xaf396dce15cb9e834ff9187f34f589db22c849a8'
  fn: jackpot()(uint256)
  is: 1000000000000000000
  says: 'the jackpot is 1 ETH'
  for: [evidence-2, whose, notes]
- id: over
  call: '0xaf396dce15cb9e834ff9187f34f589db22c849a8'
  fn: remaining()(uint256)
  is: 0
  says: 'no blocks remain in the round: it is won'
  for: [evidence-2, notes]
- id: winner-code
  code: '0x6f4250b4c1db1b611e43cbd9a04c4138c7c0af39'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xaf396dce15cb9e834ff9187f34f589db22c849a8']
  is: 1000000000000000000
  says: 'the contract holds 1 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyTicket pays the stored winner by unchecked send in the next buyer's transaction and rolls the jackpot on; winner 0x6f4250b4 no code; 1 ETH held."
  claims: "61b5c81abaa63a8ad8a0a85b4de48c360ba188746fe58c23abe27fa064865e39"
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies set to the in-use list (accounts on this code holding ETH or called in the 90 days to block 26,660,000); the other claims are unchanged and all checks pass."
  claims: "c555f26db9952448b9a44bd1b0bcc1612a8e43775138d3db9868aa1371834833"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "5eaaeeed79ffb26f8fd4af88a7d6e452f1e9c402cb45e64e86c5cad13201f3ed"
related: []
---

## What happens

LastIsMe is a 2016 lottery: the last buyer before a round runs out wins, and the next ticket buyer's transaction pays that winner the jackpot with send. If the winner's account has code that can't take the 2,300-gas stipend, the jackpot rolls into the next round instead.

## Evidence

- [buyTicket](https://etherscan.io/address/0xaf396dce15cb9e834ff9187f34f589db22c849a8#code) pays the stored winner with an unchecked send in the next buyer's transaction, then hands the jackpot to the next round.
- [The contract](https://etherscan.io/address/0xaf396dce15cb9e834ff9187f34f589db22c849a8#code) holds 1 ETH; its round is won and the winner, 0x6f4250b4, is paid only when someone buys the next ticket.

## Reviewer notes

### Mechanism

Etherscan's verified source: buyTicket (lines 70-112): when the round's blocks have run out, the next buyer's call sends the jackpot to lastPlayer (line 80) without checking the result, then makes the buyer lastPlayer and sets the jackpot to the whole balance (lines 83-85), so an unpaid jackpot rolls into the next round. A send to an account whose code needs more than 2,300 gas fails, the buyer's transaction succeeds, and the winner loses the jackpot. At the block: lastPlayer 0x6f4250b4 (no code), jackpot 1 ETH, remaining 0, balance 1 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000; 8 addresses run this code.
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only set fees and lottery addresses.
- Copies (#4356): 8 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 1, was the card's own address.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-22: copies 1 -> 8, the in-use accounts, with their list (#4356, skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43).
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
