---
id: lotto-539f2912-stipend-locked-payout
format: 2
title: 'Lotto pays its winners only by a send any account can trigger'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone may cash a round for its winner and loses nothing if it fails; a coded winner''s prize is marked paid.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x539f2912831125c9b86451420bc0d37b219587f9"
  name: "Lotto"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x539f2912831125c9b86451420bc0d37b219587f9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 150
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you play with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: source
checks:
- id: record
  source: '0x539f2912831125c9b86451420bc0d37b219587f9'
  file: Lotto.sol
  line: 22
  has: 'rounds[roundIndex].buyers[buyersLength] = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x539f2912831125c9b86451420bc0d37b219587f9'
  file: Lotto.sol
  line: 80
  has: 'winner.send(subpot);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x6850581bfb6eb7b82f42fb293df18d52c97099a635ec3b2e4ffdf46aa778de06'
  to: '0x539f2912831125c9b86451420bc0d37b219587f9'
  says: 'the real payout, in block 150,635'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x0028795f5139935918a4176c80b01d32549e2819'
  data: '0x00000000'
  from: '0x0028795f5139935918a4176c80b01d32549e2819'
  at: 150634
  override:
    '0x0028795f5139935918a4176c80b01d32549e2819':
      code: '0x3415600657005b732b86dc4097e168fa73481dfff0ddfb232b4f90ee31611fe0527fce5566c500000000000000000000000000000000000000000000000000000000610000527f0000001500000000000000000000000000000000000000000000000000000000610020527f0000000200000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073539f2912831125c9b86451420bc0d37b219587f9622dc6c0f161200052611fe051732b86dc4097e168fa73481dfff0ddfb232b4f90ee3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000003108ebf23e615555'
  says: 'a third party''s cash call pays the winner 3.5333 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x0028795f5139935918a4176c80b01d32549e2819'
  data: '0x00000000'
  from: '0x0028795f5139935918a4176c80b01d32549e2819'
  at: 150634
  override:
    '0x0028795f5139935918a4176c80b01d32549e2819':
      code: '0x3415600657005b732b86dc4097e168fa73481dfff0ddfb232b4f90ee31611fe0527fce5566c500000000000000000000000000000000000000000000000000000000610000527f0000001500000000000000000000000000000000000000000000000000000000610020527f0000000200000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073539f2912831125c9b86451420bc0d37b219587f9622dc6c0f161200052611fe051732b86dc4097e168fa73481dfff0ddfb232b4f90ee3103612020526040612000f3'
    '0x2b86dc4097e168fa73481dfff0ddfb232b4f90ee':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: current
  call: '0x539f2912831125c9b86451420bc0d37b219587f9'
  fn: getRoundIndex()(uint256)
  is: 3920
  says: 'the current round is 3920'
  for: [evidence-2, notes]
- id: price
  call: '0x539f2912831125c9b86451420bc0d37b219587f9'
  fn: getTicketPrice()(uint256)
  is: 100000000000000000
  says: 'a ticket costs 0.1 ETH'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x539f2912831125c9b86451420bc0d37b219587f9']
  is: 100000000000000001
  says: 'the contract holds 0.1 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cash is open to any account and pays the round winner by unchecked send; push pays and coded winner gets nothing; 0.1 ETH held; no owner."
  claims: "d106f78fd5e58caa51a649682935dcac7142ef4ae2eb0479cbd307de4a979d2b"
related: []
---

## What happens

This 2015 lottery sells tickets for rounds of 6,800 blocks. After a round, any account can call cash, which works out the winner and pays it with send. If the winner's account has code that can't take the 2,300-gas stipend, the prize is marked as cashed and stays in the contract.

## Evidence

- [cash](https://etherscan.io/address/0x539f2912831125c9b86451420bc0d37b219587f9#code) is open to anyone; it pays the winner with an unchecked send and marks the prize as cashed either way.
- [The contract](https://etherscan.io/address/0x539f2912831125c9b86451420bc0d37b219587f9#code) holds 0.1 ETH. Tickets of 0.1 ETH are still on sale for the current round.

## Reviewer notes

### Mechanism

The fallback stores msg.sender as a buyer in the current round (line 22). cash(round, subpot) works out the winner from the hash of a block after the round, sends it the subpot (line 80) and sets isCashed without looking at the result. A second call does nothing.

At the block: balance 0.1 ETH, from an early round whose prize went to no address. Dormant: nothing is known to be owed until someone buys a ticket, which is open to anyone. The replayed payout, in block 150,635, was sent by an account other than the winner.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 150,635), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the winner can make: it can call cash itself, but anyone else can call it first.
- Ruled out: an owner rescue: the contract has no owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
