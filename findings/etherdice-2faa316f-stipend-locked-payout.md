---
id: etherdice-2faa316f-stipend-locked-payout
format: 2
title: 'EtherDice pays winners only by sends its operator''s accounts make'
status: confirmed
severity: INFORMATIONAL
justification: 'Two operator accounts close a round and pay winners by unchecked send; a coded winner''s prize stays in the contract.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2faa316fc4624ec39adc2ef7b5301124cfb68777"
  name: "EtherDice"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2faa316fc4624ec39adc2ef7b5301124cfb68777#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc3e44527b935d02d805d8d21dd07ea9d2cd5fc22"
value:
  usd: 15313
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Before taking bets again, let winners claim, or pay with call and keep a failed prize owed.'
evidence_level: source
checks:
- id: store
  source: '0x2faa316fc4624ec39adc2ef7b5301124cfb68777'
  file: EtherDice.sol
  line: 228
  has: 'bets[idx].player = msg.sender;'
  says: 'the bettor is stored when it bets'
  for: [what, evidence-1]
- id: gate
  source: '0x2faa316fc4624ec39adc2ef7b5301124cfb68777'
  file: EtherDice.sol
  line: 83
  has: 'modifier onlyseedsources { if (msg.sender == seedSourceA ||'
  says: 'only two accounts can close a round'
  for: [what, evidence-1, justification]
- id: send
  source: '0x2faa316fc4624ec39adc2ef7b5301124cfb68777'
  file: EtherDice.sol
  line: 327
  has: 'generations[gen].bets[i].player.send(payout);'
  says: 'a winner is paid by a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: emergency
  source: '0x2faa316fc4624ec39adc2ef7b5301124cfb68777'
  file: EtherDice.sol
  line: 445
  has: 'generations[oldestGen].bets[i].player.send(wager);'
  says: 'the emergency path returns only the stake'
  for: [notes]
- id: sender1
  storage: '0x2faa316fc4624ec39adc2ef7b5301124cfb68777'
  slot: '0xc'
  is: '0x00000000000000000000000042abdd654de6aba2d157a1ba39245ea596eb9717'
  says: 'one of the two accounts that may close a round'
  for: [evidence-1, justification, notes]
- id: sender2
  storage: '0x2faa316fc4624ec39adc2ef7b5301124cfb68777'
  slot: '0xd'
  is: '0x000000000000000000000000e422763a8ccb24110f1574e354f07605137c1fa1'
  says: 'the other account'
  for: [evidence-1, justification, notes]
- id: payouts
  call: '0x2faa316fc4624ec39adc2ef7b5301124cfb68777'
  fn: outstandingPayouts()(uint256)
  is: 0
  says: 'no payout is outstanding'
  for: [evidence-2, whose, notes]
- id: bankroll
  call: '0x2faa316fc4624ec39adc2ef7b5301124cfb68777'
  fn: bankroll()(uint256)
  is: 0
  says: 'the owner''s bankroll is 0'
  for: [evidence-2, whose, notes]
- id: next
  call: '0x2faa316fc4624ec39adc2ef7b5301124cfb68777'
  fn: nextGen()(uint256)
  is: 2133
  says: '2,133 rounds were created'
  for: [notes]
- id: oldest
  call: '0x2faa316fc4624ec39adc2ef7b5301124cfb68777'
  fn: oldestGen()(uint256)
  is: 2133
  says: 'all of them are closed'
  for: [evidence-2, notes]
- id: sender1-code
  code: '0x42abdd654de6aba2d157a1ba39245ea596eb9717'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x2faa316fc4624ec39adc2ef7b5301124cfb68777']
  is: 10213000000000000001
  says: 'the contract holds 10.213 ETH'
  for: [evidence-2, whose, notes]
- id: investor-bankroll
  call: '0x2faa316fc4624ec39adc2ef7b5301124cfb68777'
  fn: investorBankroll()(uint256)
  is: 1
  says: 'the investors'' bankroll is 1 wei'
  for: [evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: funeral is for the two seed accounts and pays winners by unchecked send (EtherDice.sol:83,327); bankroll 0 and investorBankroll 1 wei, no payout outstanding: dormant"
  claims: "8f04c3a40cb01ceef027e6a30762a96ba8573ac0a4bd3bf32f5901e136a66f72"
related: []
---

## What happens

EtherDice records bets in rounds, and only two operator accounts can close a round and pay its winners, with send. A winner whose account has code that can't take the 2,300-gas stipend gets nothing: the round closes anyway and the prize stays in the contract. No bet is open now.

## Evidence

- [funeral](https://etherscan.io/address/0x2faa316fc4624ec39adc2ef7b5301124cfb68777#code) is for two fixed operator accounts; it sends each winning bet's stored player its prize and ignores a failure.
- Dormant: [the contract](https://etherscan.io/address/0x2faa316fc4624ec39adc2ef7b5301124cfb68777#code) holds 10.213 ETH, but its two bankrolls hold 1 wei together and no payout is outstanding. Bets resume with funds and a new round.

## Reviewer notes

### Mechanism

bet() (line 190) stores msg.sender with the wager. funeral() (line 295), only for the two seed accounts, works through the oldest round and pays each winner with player.send(payout) (line 327); the result is not checked and the round is closed. A send to an account whose code needs more than 2,300 gas fails and the prize is not recorded again. emergencyFuneral() (line 434) is open to anyone some time after a round ends, but returns the wager (line 445), not the prize.

Reopening condition: a bankroll and a new round started by the two seed accounts. Setters: the owner 0xc3e44527 (deposit) for the bankroll, the two seed accounts for a round; an investor can add to the bankroll only while a round is open.

At the block: bankroll 0, investorBankroll 1 wei, outstandingPayouts 0, balance 10.213 ETH. All 2,133 rounds are closed. The balance is in no counter that a function pays out.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Read from the source, not executed: no bet is waiting at the block.
- Ruled out: the winner's own claim of a prize: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4422 (second reader): confirmed as dormant; investorBankroll (1 wei) checked beside bankroll; an investor can add funds only while a round is open.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
