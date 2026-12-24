---
id: russianroulette-0ab2c9e2-stipend-locked-payout
format: 2
title: 'RussianRoulette pays winners only by sends that later players trigger'
status: confirmed
severity: INFORMATIONAL
justification: 'A later player''s call pays winners by unchecked send; a coded winner''s prize joins the jackpot others win.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x0ab2c9e20aa31fd3a3728a86f2526cca06a2b76d"
  name: "RussianRoulette"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0ab2c9e20aa31fd3a3728a86f2526cca06a2b76d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 324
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
  source: '0x0ab2c9e20aa31fd3a3728a86f2526cca06a2b76d'
  file: RussianRoulette.sol
  line: 103
  has: 'c.slots.push(Deposit(depositor, uint64(now)));'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x0ab2c9e20aa31fd3a3728a86f2526cca06a2b76d'
  file: RussianRoulette.sol
  line: 128
  has: 'if(!d.depositor.send(reward)) //If we can not send the money (it may be malicious contract)'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x82d10ce6d8c7efcf76c2121020ba1d699c0dd0913666b0dd7242607724d5fb2e'
  to: '0x031f002a7feb09a6049734c0f158837436d0353e'
  ok: true
  says: 'the real payout, in block 23,603,649'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x9deaab6104cab2f38188d879a78ab0fce2b20f86'
  data: '0x00000000'
  from: '0x9deaab6104cab2f38188d879a78ab0fce2b20f86'
  at: 23603648
  override:
    '0x9deaab6104cab2f38188d879a78ab0fce2b20f86':
      code: '0x3415600657005b738cb25c6c9ffa58e846f2c3218060b876e50b51e931611fe0527fd4fd95420000000000000000000000000ab2c9e20aa31fd3a3728a86f2526cca610000527f06a2b76d00000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073031f002a7feb09a6049734c0f158837436d0353e5af161200052611fe051738cb25c6c9ffa58e846f2c3218060b876e50b51e93103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000058d15e176280000'
  says: 'a later call pays the stored winner 0.4 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x9deaab6104cab2f38188d879a78ab0fce2b20f86'
  data: '0x00000000'
  from: '0x9deaab6104cab2f38188d879a78ab0fce2b20f86'
  at: 23603648
  override:
    '0x9deaab6104cab2f38188d879a78ab0fce2b20f86':
      code: '0x3415600657005b738cb25c6c9ffa58e846f2c3218060b876e50b51e931611fe0527fd4fd95420000000000000000000000000ab2c9e20aa31fd3a3728a86f2526cca610000527f06a2b76d00000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073031f002a7feb09a6049734c0f158837436d0353e5af161200052611fe051738cb25c6c9ffa58e846f2c3218060b876e50b51e93103612020526040612000f3'
    '0x8cb25c6c9ffa58e846f2c3218060b876e50b51e9':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x0ab2c9e20aa31fd3a3728a86f2526cca06a2b76d']
  is: 216000000000000000
  says: 'the contract holds 0.216 ETH'
  for: [evidence-2, whose, notes]
- id: to-jackpot
  source: '0x0ab2c9e20aa31fd3a3728a86f2526cca06a2b76d'
  file: RussianRoulette.sol
  line: 129
  has: 'jackAmount += reward;'
  says: 'a prize that can''t be sent is added to the jackpot'
  for: [what, evidence-1, justification, notes]
- id: jackpot-won
  source: '0x0ab2c9e20aa31fd3a3728a86f2526cca06a2b76d'
  file: RussianRoulette.sol
  line: 136
  has: 'if(win.depositor.send(jackWon))'
  says: 'a round''s unlucky player is sent the jackpot it wins'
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
  note: "tools/verify_card.py, another model, from --prepare: finishGames pays winners by unchecked send (128); a refused prize joins the jackpot (129), which a later unlucky player wins (136): funds-loss per the ruling"
  claims: "ae272703db1a7ba6e295049f316d4936b4cf8a94c973abdde6490296448de885"
related: []
---

## What happens

Five players put equal bets into a round of RussianRoulette, and a later call pays four of them 1.2 times their bet with send. If a winner's account has code that can't take the 2,300-gas stipend, its prize is added to the jackpot, which another player wins, and it can't claim it.

## Evidence

- [finishGames](https://etherscan.io/address/0x0ab2c9e20aa31fd3a3728a86f2526cca06a2b76d#code) runs inside later calls, which anyone can make; it pays each winner by send and moves a failed prize to the jackpot.
- [The contract](https://etherscan.io/address/0x0ab2c9e20aa31fd3a3728a86f2526cca06a2b76d#code) holds 0.216 ETH, and anyone can bet. The last win paid to a player of the kind replayed was in block 23,603,649.

## Reviewer notes

### Mechanism

The fallback stores msg.sender in the open round for the bet's size (line 103). Once five have entered, the next call (a bet, or an empty call by anyone) runs finishGames, which pays the four lucky players by send (line 128). When a send fails, the code adds the prize to the round's jackpot (line 129), on purpose: its comment says the receiver may be a malicious contract. A later round's unlucky player can win that jackpot (line 136), so the prize goes to another player.

A player can take its bet back before its round is full, but not a prize. At the block: balance 0.216 ETH. Entry is open to anyone and there is no owner.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 23,603,649), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the winner can make: it can make the call that finishes the round itself, but anyone else can make it first.
- Ruled out: an owner rescue: the contract has no owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4469: re-rated funds-loss on the lead's ruling (08:29 on #4469): a prize a coded winner can't take goes to other players.
- 2026-12-22: #4469: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
