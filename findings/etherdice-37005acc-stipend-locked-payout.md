---
id: etherdice-37005acc-stipend-locked-payout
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
  address: "0x37005accab2a7807d8572902a172c2a325021910"
  name: "EtherDice"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x37005accab2a7807d8572902a172c2a325021910#code
  proxy_of:
  copies: 4
  family: '0x938b9484b28c94e5c872ad44c824a7624df134baa4ef728599af757683ca6f38'
  upgradeable: "no"
  admin: "0xc3e44527b935d02d805d8d21dd07ea9d2cd5fc22"
value:
  usd: 2939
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
  source: '0x37005accab2a7807d8572902a172c2a325021910'
  file: EtherDice.sol
  line: 209
  has: 'bets[idx].player = msg.sender;'
  says: 'the bettor is stored when it bets'
  for: [what, evidence-1]
- id: gate
  source: '0x37005accab2a7807d8572902a172c2a325021910'
  file: EtherDice.sol
  line: 74
  has: 'modifier onlyseedsources { if (msg.sender == seedSourceA ||'
  says: 'only two accounts can close a round'
  for: [what, evidence-1, justification]
- id: send
  source: '0x37005accab2a7807d8572902a172c2a325021910'
  file: EtherDice.sol
  line: 302
  has: 'generations[gen].bets[i].player.send(payout);'
  says: 'a winner is paid by a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: emergency
  source: '0x37005accab2a7807d8572902a172c2a325021910'
  file: EtherDice.sol
  line: 414
  has: 'generations[oldestGen].bets[i].player.send(wager);'
  says: 'the emergency path returns only the stake'
  for: [notes]
- id: sender1
  storage: '0x37005accab2a7807d8572902a172c2a325021910'
  slot: '0xc'
  is: '0x00000000000000000000000042abdd654de6aba2d157a1ba39245ea596eb9717'
  says: 'one of the two accounts that may close a round'
  for: [evidence-1, justification, notes]
- id: sender2
  storage: '0x37005accab2a7807d8572902a172c2a325021910'
  slot: '0xd'
  is: '0x000000000000000000000000e422763a8ccb24110f1574e354f07605137c1fa1'
  says: 'the other account'
  for: [evidence-1, justification, notes]
- id: payouts
  call: '0x37005accab2a7807d8572902a172c2a325021910'
  fn: outstandingPayouts()(uint256)
  is: 0
  says: 'no payout is outstanding'
  for: [evidence-2, whose, notes]
- id: bankroll
  call: '0x37005accab2a7807d8572902a172c2a325021910'
  fn: bankroll()(uint256)
  is: 0
  says: 'the owner''s bankroll is 0'
  for: [evidence-2, whose, notes]
- id: next
  call: '0x37005accab2a7807d8572902a172c2a325021910'
  fn: nextGen()(uint256)
  is: 97
  says: '97 rounds were created'
  for: [notes]
- id: oldest
  call: '0x37005accab2a7807d8572902a172c2a325021910'
  fn: oldestGen()(uint256)
  is: 94
  says: 'rounds 94 to 96 were never closed'
  for: [notes]
- id: sender1-code
  code: '0x42abdd654de6aba2d157a1ba39245ea596eb9717'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x37005accab2a7807d8572902a172c2a325021910']
  is: 1960100000000000000
  says: 'the contract holds 1.9601 ETH'
  for: [evidence-2, whose, notes]
- id: investor-bankroll
  call: '0x37005accab2a7807d8572902a172c2a325021910'
  fn: investorBankroll()(uint256)
  is: 0
  says: 'the investors'' bankroll is 0'
  for: [evidence-2, notes]
- id: other-copies
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7337005accab2a7807d8572902a172c2a3250219103f80733beaee5024d69bc95b123db476e647e37ac241083f146000510160005280734761c69d23dd79c2445d29f1aee15675cd8872ca3f146000510160005273cd8d76f230114ae20534fe9d8df7591a36f0196d3f146000510160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: '3 other addresses have this contract''s code hash'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: funeral is for the two seed accounts and pays winners by unchecked send (EtherDice.sol:74,302); both bankrolls 0, no payout outstanding: dormant until funded and a new round"
  claims: "2a36e6c19b134a6435a24bbf15e655980c5a87f42cf9e2360886b8fd2ea80cd6"
- who: "skylenet:T-01a2a427-2964-70a4-8519-9cecd82057bf, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies 4 and 0x3beaee50, 0x4761c69d, 0xcd8d76f2 have the parent's code hash at block 26,660,000 (other-copies); gate, send and bankroll checks still pass."
  claims: "fc8fb50db784e85c3c49ed721280b3033355382cb4f75dbefcff6531a8434f87"
related: []
---

## What happens

EtherDice records bets in rounds, and only two operator accounts can close a round and pay its winners, with send. A winner whose account has code that can't take the 2,300-gas stipend gets nothing: the round closes anyway and the prize stays in the contract. No bet is open now.

## Evidence

- [funeral](https://etherscan.io/address/0x37005accab2a7807d8572902a172c2a325021910#code) is for two fixed operator accounts; it sends each winning bet's stored player its prize and ignores a failure.
- Dormant: [the contract](https://etherscan.io/address/0x37005accab2a7807d8572902a172c2a325021910#code) holds 1.9601 ETH, but both its bankrolls are empty and no payout is outstanding. Bets resume once someone funds it.

## Reviewer notes

### Mechanism

bet() (line 171) stores msg.sender with the wager. funeral() (line 270), only for the two seed accounts, works through the oldest round and pays each winner with player.send(payout) (line 302); the result is not checked and the round is closed. A send to an account whose code needs more than 2,300 gas fails and the prize is not recorded again. emergencyFuneral() (line 403) is open to anyone some time after a round ends, but returns the wager (line 414), not the prize.

Reopening condition: a bankroll, then a round whose limits it allows. A round's largest payout is set at its birth from the bankroll, so the two seed accounts must start a new one. Setters: the owner 0xc3e44527 (deposit) for the bankroll, the two seed accounts for a round; an investor can add to the bankroll only while a round is open.

At the block: bankroll 0, investorBankroll 0, outstandingPayouts 0, balance 1.9601 ETH. Rounds 94 to 96 were never closed and hold no payout.

### Checks

- Header facts: this address alone, at block 26,660,000. 3 other addresses run this code (`other-copies`).
- Source: Sourcify's copy of the verified source.
- Read from the source, not executed: no bet is waiting at the block.
- Ruled out: the winner's own claim of a prize: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4422 (second reader): confirmed as dormant; investorBankroll (0) checked beside bankroll; Mechanism line numbers corrected (171, 270, 302, 403, 414).
- 2026-12-23: #4478: `copies` is 4: 0x3beaee50, 0x4761c69d, 0xcd8d76f2 run the same code, and the family has a list.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
