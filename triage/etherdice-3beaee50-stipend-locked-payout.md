---
id: etherdice-3beaee50-stipend-locked-payout
format: 2
title: EtherDice pays winners only by sends its operator's accounts make
status: candidate
severity: INFORMATIONAL
justification: Two operator accounts close a round and pay winners by unchecked send; a coded winner's prize stays
  in the contract.
category: migration-notice
pattern: PQ-40
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x3beaee5024d69bc95b123db476e647e37ac24108'
  name: EtherDice
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x3beaee5024d69bc95b123db476e647e37ac24108#code
  proxy_of: null
  copies: 4
  family: '0x938b9484b28c94e5c872ad44c824a7624df134baa4ef728599af757683ca6f38'
  upgradeable: 'no'
  admin: '0xc3e44527b935d02d805d8d21dd07ea9d2cd5fc22'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Before taking bets again, let winners claim, or pay with call and keep a failed prize owed.
evidence_level: source
checks:
- id: store
  source: '0x3beaee5024d69bc95b123db476e647e37ac24108'
  file: EtherDice.sol
  line: 209
  has: bets[idx].player = msg.sender;
  says: the bettor is stored when it bets
  for:
  - what
  - evidence-1
- id: gate
  source: '0x3beaee5024d69bc95b123db476e647e37ac24108'
  file: EtherDice.sol
  line: 74
  has: modifier onlyseedsources { if (msg.sender == seedSourceA ||
  says: only two accounts can close a round
  for:
  - what
  - evidence-1
  - justification
- id: send
  source: '0x3beaee5024d69bc95b123db476e647e37ac24108'
  file: EtherDice.sol
  line: 302
  has: generations[gen].bets[i].player.send(payout);
  says: a winner is paid by a send whose result is not checked
  for:
  - what
  - evidence-1
  - justification
  - action
- id: sender1
  storage: '0x3beaee5024d69bc95b123db476e647e37ac24108'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: one of the two accounts that may close a round
  for:
  - evidence-1
  - justification
- id: sender2
  storage: '0x3beaee5024d69bc95b123db476e647e37ac24108'
  slot: '0xd'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the other account
  for:
  - evidence-1
  - justification
- id: payouts
  call: '0x3beaee5024d69bc95b123db476e647e37ac24108'
  fn: outstandingPayouts()(uint256)
  is: 0
  says: no payout is outstanding
  for:
  - evidence-2
- id: bankroll
  call: '0x3beaee5024d69bc95b123db476e647e37ac24108'
  fn: bankroll()(uint256)
  is: 0
  says: the owner's bankroll is 0
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3beaee5024d69bc95b123db476e647e37ac24108'
  is: 0
  says: it holds no ETH at the block
  for:
  - evidence-2
- id: investor-bankroll
  call: '0x3beaee5024d69bc95b123db476e647e37ac24108'
  fn: investorBankroll()(uint256)
  is: 0
  says: the investors' bankroll is 0
  for:
  - evidence-2
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related:
- etherdice-37005acc-stipend-locked-payout
---

## What happens

EtherDice records bets in rounds, and only two operator accounts can close a round and pay its winners, with send. A winner whose account has code that can't take the 2,300-gas stipend gets nothing: the round closes anyway and the prize stays in the contract. No bet is open now.

## Evidence

- [funeral](https://etherscan.io/address/0x3beaee5024d69bc95b123db476e647e37ac24108#code) is for two fixed operator accounts; it sends each winning bet's stored player its prize and ignores a failure.
- Dormant: [the contract](https://etherscan.io/address/0x3beaee5024d69bc95b123db476e647e37ac24108#code) holds 0 ETH, both its bankrolls are empty and no payout is outstanding. Bets resume once someone funds it.

## Reviewer notes

### Mechanism

The same code family as 0x37005accab2a7807d8572902a172c2a325021910 (the same code), whose reviewed card (etherdice-37005acc-stipend-locked-payout) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,660,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (sender1, sender2, balance) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check next and what rests on it (notes), because it gives FAIL: 0.
- Left out here: check oldest and what rests on it (notes), because it gives FAIL: 0.
- Left out here: whose, because its balance, 0 ETH, is not the card's, on which whose money it is was judged.
- Left out with those parts: check emergency.
- Left out with those parts: check sender1-code.
- Left out with those parts: check other-copies.
- Added by hand, by the lead's ruling of 2026-12-23 on #209: the reopening condition here is a bankroll, then a round. Setters: the owner 0xc3e44527 funds the bankroll with deposit(), and the two operator accounts open a round with birth(bytes32). Neither is set yet; setSeedSourceA and setSeedSourceB set them. The owner's key has sent transactions and is presumed live. No round has been opened. In a read-only run with stand-ins for the unset accounts, the owner's deposit and both births open a round, and closing a stored round pays a winner without code and pays nothing once its account has code that needs more than 2,300 gas.

### History

- 2026-12-23: first written by tools/copies.py from etherdice-37005acc-stipend-locked-payout.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
- 2026-12-30: one word of Evidence corrected (#209).
- 2026-12-30: a card of its own: it holds nothing, so it does not say whose money it is, as the card it was copied from does. Still to be confirmed by a reader (#209).
