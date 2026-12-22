---
id: contract-33a683a7-stipend-locked-payout
format: 2
title: LastIsMe pays a round's winner only by a send the next buyer triggers
status: candidate
severity: INFORMATIONAL
justification: The next ticket buyer pays the winner by unchecked send; a coded winner's jackpot rolls into the
  next round.
category: migration-notice
pattern: PQ-40
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x33a683a7af55942220e4efec514da11b5dc47996'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x33a683a7af55942220e4efec514da11b5dc47996#code
  proxy_of: null
  copies: 8
  family: '0x8c638826bd18c2ca0262dde0e392c0e75d34da466799d3ccb2555306e008a03e'
  upgradeable: 'no'
  admin: '0x7ac328ebda09d27098e2c40d18bb9c39cb95bc34'
value:
  usd: 1492
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep a winning account free of code that can't take 2,300 gas until its jackpot is paid; nothing else pays
  it.
evidence_level: bytecode
checks:
- id: entry
  selector: '0x33a683a7af55942220e4efec514da11b5dc47996'
  fn: buyTicket(address)
  says: the code has buyTicket(address), the function that queues and pays
  for:
  - what
  - evidence-1
  - justification
  - action
- id: winner
  call: '0x33a683a7af55942220e4efec514da11b5dc47996'
  fn: lastPlayer()(address)
  is: '0x5c8646a2543db735e272ade3168a6106dd912e4f'
  says: the last player, who won the round, is 0x5c8646a2
  for:
  - evidence-2
  - notes
- id: jackpot
  call: '0x33a683a7af55942220e4efec514da11b5dc47996'
  fn: jackpot()(uint256)
  is: 995000000000000000
  says: the jackpot is 0.995 ETH
  for:
  - evidence-2
  - notes
- id: over
  call: '0x33a683a7af55942220e4efec514da11b5dc47996'
  fn: remaining()(uint256)
  is: 0
  says: 'no blocks remain in the round: it is won'
  for:
  - evidence-2
  - notes
- id: winner-code
  code: '0x5c8646a2543db735e272ade3168a6106dd912e4f'
  is: empty
  says: that account has no code at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x33a683a7af55942220e4efec514da11b5dc47996'
  is: 995000000000000000
  says: 'ETH held at the block: 0.995 ETH'
  for:
  - evidence-2
  - notes
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-af396dce-stipend-locked-payout
---

## What happens

LastIsMe is a 2016 lottery: the last buyer before a round runs out wins, and the next ticket buyer's transaction pays that winner the jackpot with send. If the winner's account has code that can't take the 2,300-gas stipend, the jackpot rolls into the next round instead.

## Evidence

- [buyTicket](https://etherscan.io/address/0x33a683a7af55942220e4efec514da11b5dc47996#code) pays the stored winner with an unchecked send in the next buyer's transaction, then hands the jackpot to the next round.
- [The contract](https://etherscan.io/address/0x33a683a7af55942220e4efec514da11b5dc47996#code) holds 0.995 ETH; its round is won and the winner, 0x5c8646a2, is paid only when someone buys the next ticket.

## Reviewer notes

### Mechanism

The same code family as 0xaf396dce15cb9e834ff9187f34f589db22c849a8 (the same code), whose reviewed card (contract-af396dce-stipend-locked-payout) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,660,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (winner, balance) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: whose, because its balance, 0.995 ETH, is not the card's, on which whose money it is was judged.

### History

- 2026-12-22: Written by script from the reviewed card of the same code (contract-af396dce-stipend-locked-payout), by tools/copies.py; no reader has read this address.
