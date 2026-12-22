---
id: contract-be8eb254-stipend-locked-payout
format: 2
title: 'LastIsMe pays a round''s winner only by a send the next buyer triggers'
status: candidate
severity: INFORMATIONAL
justification: 'The next ticket buyer pays the winner by unchecked send; a coded winner''s jackpot rolls into the next round.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xbe8eb2544083691c76f113ed36bc45e3ffe969f5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbe8eb2544083691c76f113ed36bc45e3ffe969f5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7ac328ebda09d27098e2c40d18bb9c39cb95bc34"
value:
  usd: 75
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a winning account free of code that can''t take 2,300 gas until its jackpot is paid; nothing else pays it.'
evidence_level: bytecode
checks:
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b73c7e56a369f1e778501fd748df1ca2f3f86965abb31611fe0527fa5f8cdbb000000000000000000000000742d35cc6634c0532925a3b844bc454e610000527f4438f44e00000000000000000000000000000000000000000000000000000000610020526000600061002460007f00000000000000000000000000000000000000000000000000b1a2bc2ec5000073be8eb2544083691c76f113ed36bc45e3ffe969f55af161200052611fe05173c7e56a369f1e778501fd748df1ca2f3f86965abb3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000b1a2bc2ec50000'
  says: 'another account''s ticket pays the stored winner 0.05 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b73c7e56a369f1e778501fd748df1ca2f3f86965abb31611fe0527fa5f8cdbb000000000000000000000000742d35cc6634c0532925a3b844bc454e610000527f4438f44e00000000000000000000000000000000000000000000000000000000610020526000600061002460007f00000000000000000000000000000000000000000000000000b1a2bc2ec5000073be8eb2544083691c76f113ed36bc45e3ffe969f55af161200052611fe05173c7e56a369f1e778501fd748df1ca2f3f86965abb3103612020526040612000f3'
    '0xc7e56a369f1e778501fd748df1ca2f3f86965abb':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: entry
  selector: '0xbe8eb2544083691c76f113ed36bc45e3ffe969f5'
  fn: buyTicket(address)
  says: 'the code has buyTicket(address), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: winner
  call: '0xbe8eb2544083691c76f113ed36bc45e3ffe969f5'
  fn: lastPlayer()(address)
  is: '0xc7e56a369f1e778501fd748df1ca2f3f86965abb'
  says: 'the last player, who won the round, is 0xc7e56a36'
  for: [evidence-2, notes]
- id: jackpot
  call: '0xbe8eb2544083691c76f113ed36bc45e3ffe969f5'
  fn: jackpot()(uint256)
  is: 50000000000000000
  says: 'the jackpot is 0.05 ETH'
  for: [evidence-2, whose, notes]
- id: over
  call: '0xbe8eb2544083691c76f113ed36bc45e3ffe969f5'
  fn: remaining()(uint256)
  is: 0
  says: 'no blocks remain in the round: it is won'
  for: [evidence-2, notes]
- id: winner-code
  code: '0xc7e56a369f1e778501fd748df1ca2f3f86965abb'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xbe8eb2544083691c76f113ed36bc45e3ffe969f5']
  is: 50000000000000000
  says: 'the contract holds 0.05 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

LastIsMe is a 2016 lottery: the last buyer before a round runs out wins, and the next ticket buyer's transaction pays that winner the jackpot with send. If the winner's account has code that can't take the 2,300-gas stipend, the jackpot rolls into the next round instead.

## Evidence

- [buyTicket](https://etherscan.io/address/0xbe8eb2544083691c76f113ed36bc45e3ffe969f5#code) pays the stored winner with an unchecked send in the next buyer's transaction, then hands the jackpot to the next round.
- [The contract](https://etherscan.io/address/0xbe8eb2544083691c76f113ed36bc45e3ffe969f5#code) holds 0.05 ETH; its round is won and the winner, 0xc7e56a36, is paid only when someone buys the next ticket.

## Reviewer notes

### Mechanism

Etherscan's verified source: buyTicket (lines 70-112): when the round's blocks have run out, the next buyer's call sends the jackpot to lastPlayer (line 80) without checking the result, then makes the buyer lastPlayer and sets the jackpot to the whole balance (lines 83-85), so an unpaid jackpot rolls into the next round. A send to an account whose code needs more than 2,300 gas fails, the buyer's transaction succeeds, and the winner loses the jackpot. At the block: lastPlayer 0xc7e56a36 (no code), jackpot 0.05 ETH, remaining 0, balance 0.05 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only set fees and lottery addresses.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40; the contract runs the same code as one already carded.
