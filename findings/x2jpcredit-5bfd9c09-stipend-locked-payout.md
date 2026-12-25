---
id: x2jpcredit-5bfd9c09-stipend-locked-payout
format: 2
title: 'x2jpCredit''s jackpot goes to the owner if its winner''s code refuses the stipend'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone''s empty call pays the jackpot by unchecked send and sweeps the rest to the owner; a coded winner loses it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0"
  name: "x2jpCredit"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x14584576c3c55c70cd55c73a20bd730fd10bd070"
value:
  usd: 1484
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Claim the jackpot by sending the empty call yourself, with your account''s code warm, before anyone else does.'
evidence_level: bytecode
checks:
- id: count
  storage: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'one deposit has been made'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0']
  is: 990000000000000000
  says: 'the contract holds 0.99 ETH'
  for: [evidence-2, whose, notes]
- id: addjp
  selector: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  fn: addJP(address)
  says: '0x9a76c4b2 is addJP(address), which adds a credit and to the jackpot'
  for: [notes]
- id: src-send
  source: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  file: x2jpCredit.sol
  line: 320
  has: 'deposits[i].depositor.send(deposits[i].payout);'
  says: 'payDeposits pays each due deposit by an unchecked send'
  for: [notes]
- id: src-sweep
  source: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  file: x2jpCredit.sol
  line: 341
  has: 'owner.transfer(address(this).balance - weiAmount);'
  says: 'the jackpot payout sends the rest of the balance to the owner'
  for: [notes]
- id: paused
  call: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  fn: paused()(bool)
  is: true
  says: 'deposits are paused; a new one is refunded'
  for: [evidence-2, notes]
- id: jackpot
  call: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  fn: jackpotAmount()(uint256)
  is: 990000000000000000
  says: 'the whole 0.99 ETH is counted as the jackpot'
  for: [evidence-2, notes]
- id: last-payout
  call: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  fn: lastPayoutTime()(uint256)
  is: 1566760558
  says: 'the last payout time is in August 2019, long past the 300-second winner period'
  for: [notes]

- id: src-jack
  source: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  file: x2jpCredit.sol
  line: 338
  has: 'deposits[lastDepId].depositor.send(val);'
  says: 'the jackpot goes to the last depositor by an unchecked send'
  for: [what, evidence-1, justification]
- id: period
  call: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  fn: lastWinnerPeriod()(uint256)
  is: 300
  says: 'the jackpot is due 300 seconds after the last payout time, long past'
  for: [evidence-2, notes]
- id: dep0
  call: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  fn: deposits(uint256)(address,uint256,uint256,uint256,uint256)
  args: [0]
  is: ['0x4fcc1eaa0baedd2b9e117f45e6e6f8b551dc82c3', 10000000000000000, 91000000000000000, 1566760558, 1566760913]
  says: 'deposit 0, the last depositor the jackpot is paid to, is 0x4fcc1eaa''s'
  for: [what, evidence-2]
- id: winner-code
  code: '0x4fcc1eaa0baedd2b9e117f45e6e6f8b551dc82c3'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: owner-code
  code: '0x14584576c3c55c70cd55c73a20bd730fd10bd070'
  is: empty
  says: 'the owner 0x14584576 has no code at the block'
  for: [notes]
- id: jack-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x734fcc1eaa0baedd2b9e117f45e6e6f8b551dc82c331611fe0527314584576c3c55c70cd55c73a20bd730fd10bd07031611fc0525f5f5f5f5f735bfd9c09e937095677ed8b9d9fd37a211aa731b05af161200052611fe051734fcc1eaa0baedd2b9e117f45e6e6f8b551dc82c3310361202052611fc0517314584576c3c55c70cd55c73a20bd730fd10bd0703103612040526060612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000dbd2fc137a300000000000000000000000000000000000000000000000000000000000000000000'
  says: 'a third party''s empty call pays 0x4fcc1eaa the 0.99 ETH jackpot, and the owner nothing'
  for: [what, evidence-1, evidence-2, justification, action]
- id: jack-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x734fcc1eaa0baedd2b9e117f45e6e6f8b551dc82c331611fe0527314584576c3c55c70cd55c73a20bd730fd10bd07031611fc0525f5f5f5f5f735bfd9c09e937095677ed8b9d9fd37a211aa731b05af161200052611fe051734fcc1eaa0baedd2b9e117f45e6e6f8b551dc82c3310361202052611fc0517314584576c3c55c70cd55c73a20bd730fd10bd0703103612040526060612000f3'
    '0x4fcc1eaa0baedd2b9e117f45e6e6f8b551dc82c3':
      code: '0x5f545f555f5ff3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dbd2fc137a30000'
  says: 'the same with code at that account that needs more than 2,300 gas: it gets nothing and the owner gets the 0.99 ETH'
  for: [what, evidence-1, evidence-2, justification, action]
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
  note: "tools/verify_card.py, another model, from --prepare: push runs at the block: an empty call pays 0x4fcc1eaa the 0.99 ETH jackpot, and with storage-writing code there the owner gets it (lines 338, 341)"
  claims: "bca1777a384c462d0a02342a7870aba0af3cec4160fdd91a133853c12df4d334"
related: []
---

## What happens

Anyone's empty call to x2jpCredit pays its 0.99 ETH jackpot by unchecked send to the last depositor, 0x4fcc1eaa, then sends the rest of the balance to the owner. If that account's code can't take the 2,300-gas stipend, the whole jackpot goes to the owner.

## Evidence

- [payoutJackpot](https://etherscan.io/address/0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0#code) sends the jackpot to the last depositor by unchecked send (line 338) and the rest of the balance to the owner (line 341), in anyone's empty call.
- [The contract](https://etherscan.io/address/0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0#code) holds 0.99 ETH, all of it the jackpot, and its payout is due: an empty call now pays it to 0x4fcc1eaa, or to the owner if that account has such code.

## Reviewer notes

### Mechanism

The fallback runs payDeposits and then payoutJackpot. Once lastPayoutTime plus lastWinnerPeriod (300 seconds) has passed and jackpotAmount is above 0, payoutJackpot zeroes the jackpot, sends it to deposits[lastDepId].depositor by an unchecked send (line 338), sends the rest of the balance to the owner with transfer (line 341) and pauses deposits. A send to an account whose code can't take the stipend fails, the call goes on, and the owner's transfer takes the jackpot with the rest. Whoever sends the call loses nothing either way.

The winner can send the empty call itself: in its own transaction its code is warm, and a receive that takes 2,300 gas once warm is paid. Anyone else's call does not warm it. addJP(address) (0x9a76c4b2) adds a credit and grows the jackpot; payDeposits pays due deposits by unchecked send (line 320).

At the block: one deposit, paid; jackpotAmount 0.99 ETH, the whole balance; lastPayoutTime in August 2019; deposits paused. The winner 0x4fcc1eaa and the owner 0x14584576 have no code. Contract 0x4e4c2801 has the same functions and a card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source, x2jpCredit.sol.
- Executed as read-only calls at the block, with a stand-in sender that makes an empty call: the jackpot goes to 0x4fcc1eaa as it is, and to the owner once that account has code that writes storage (over 2,300 gas).
- Ruled out: a claim of the jackpot that only the winner can make: the payout is in the fallback, open to anyone.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4460: the notes are corrected to the verified source (the selector is addJP, deposits are paused); kept a candidate with the question above.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4460: rewritten around the jackpot payout, impact funds-loss, by the lead's ruling of 07:08; confirmed by a second reader with its checks re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; none has code at 26,699,774.
