---
id: contract-748defc0-stipend-locked-payout
format: 2
title: 'One-ether lottery pays its winner only by a send another player triggers'
status: candidate
severity: INFORMATIONAL
justification: 'The last ticket''s buyer triggers the prize by unchecked send; a coded winner gets nothing and the draw is cleared.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x748defc02aa6221ae4db129bbe7e6a97537a6f45"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x748defc02aa6221ae4db129bbe7e6a97537a6f45#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1500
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
  selector: '0x748defc02aa6221ae4db129bbe7e6a97537a6f45'
  fn: buyTicket(uint256)
  says: 'the code has buyTicket(uint256), which also draws'
  for: [what, evidence-1, justification, action]
- id: prize
  bytecode: '0x748defc02aa6221ae4db129bbe7e6a97537a6f45'
  has: '0x674563918244f40000'
  says: 'the code carries the 5 ETH prize as a constant'
  for: [notes]
- id: limit
  storage: '0x748defc02aa6221ae4db129bbe7e6a97537a6f45'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000006'
  says: 'a draw runs at six tickets'
  for: [what, evidence-2, notes]
- id: count
  storage: '0x748defc02aa6221ae4db129bbe7e6a97537a6f45'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'no ticket is waiting'
  for: [evidence-2, notes]
- id: senders
  storage: '0x748defc02aa6221ae4db129bbe7e6a97537a6f45'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the list of players is empty'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x748defc02aa6221ae4db129bbe7e6a97537a6f45']
  is: 1000100000000000000
  says: 'the contract holds 1.0001 ETH'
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

This lottery sells tickets for 1 ETH and draws at the sixth one: the last buyer's own call pays the winner with send and clears the draw. A winner whose account has code that can't take the 2,300-gas stipend gets nothing, and the prize stays in the contract. No ticket is waiting now.

## Evidence

- [buyTicket](https://etherscan.io/address/0x748defc02aa6221ae4db129bbe7e6a97537a6f45#code) draws at the sixth ticket and pays the winner 5 ETH with an unchecked send in the last buyer's transaction, then clears the draw.
- [The contract](https://etherscan.io/address/0x748defc02aa6221ae4db129bbe7e6a97537a6f45#code) holds 1.0001 ETH, a reserve it never pays out. No ticket is waiting now; sales are open, and six tickets bring the next payout.

## Reviewer notes

### Mechanism

Etherscan's verified source: buyTicket(uint) (lines 20-63) takes tickets of 1 ETH and stores the buyer in senders (line 36). At six tickets (line 39) it picks a winner from the buyers' numbers and sends it 5 ETH (line 54), 0.2 ETH to the house (line 56), and one time in fifty the balance above 1 ETH to the same winner (line 59). No result is checked and line 61 clears the draw.

What brings the next payout: six tickets, which anyone can buy; there is no switch to close it.

At the block: no ticket; the balance is the reserve and no player's.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify has none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Executed once as a read-only call with five tickets and their ETH written into the state: the winner got 5 ETH without code and nothing with code that writes storage. It is not among the checks, which can't set a balance.
- Ruled out: another exit for a player: none; the contract has no owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
