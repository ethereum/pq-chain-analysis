---
id: contract-4e4c2801-stipend-locked-payout
format: 2
title: 'A deposit queue''s jackpot goes to the owner if its winner''s code refuses it'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone''s empty call pays the jackpot by unchecked send and the rest to the owner; a coded winner loses it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4e4c2801e5373548725642ae8753f701fbfd31a9"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4e4c2801e5373548725642ae8753f701fbfd31a9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x25434b5eaafb9e16cd80e63d39e3081132ba30df"
value:
  usd: 160
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Claim the jackpot by sending the empty call yourself, with your account''s code warm, before anyone else does.'
evidence_level: bytecode
checks:
- id: next
  storage: '0x4e4c2801e5373548725642ae8753f701fbfd31a9'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: 'deposit 4, counted from 0, is next'
  for: [evidence-2, notes]
- id: count
  storage: '0x4e4c2801e5373548725642ae8753f701fbfd31a9'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000009'
  says: '9 deposits have been made'
  for: [evidence-2, notes]
- id: head
  storage: '0x4e4c2801e5373548725642ae8753f701fbfd31a9'
  slot: '0xdf6966c971051c3d54ec59162606531493a51404a002842f56009d7e5cf4a8df'
  is: '0x000000000000000000000000b4e8a1326e19500fdfa48f0be418dcbb111a1065'
  says: 'deposit 4 is 0xb4e8a132''s'
  for: [evidence-2, notes]
- id: head-code
  code: '0xb4e8a1326e19500fdfa48f0be418dcbb111a1065'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x4e4c2801e5373548725642ae8753f701fbfd31a9']
  is: 107000000000000000
  says: 'the contract holds 0.107 ETH'
  for: [evidence-2, whose, notes]
- id: addjp
  selector: '0x4e4c2801e5373548725642ae8753f701fbfd31a9'
  fn: addJP(address)
  says: '0x9a76c4b2 is addJP(address), as in x2jpCredit''s source'
  for: [notes]
- id: paydeposits
  selector: '0x4e4c2801e5373548725642ae8753f701fbfd31a9'
  fn: payDeposits(uint256)
  says: 'the code has payDeposits(uint256), as in x2jpCredit''s source'
  for: [notes]
- id: paused
  call: '0x4e4c2801e5373548725642ae8753f701fbfd31a9'
  fn: paused()(bool)
  is: false
  says: 'deposits are open'
  for: [notes]
- id: jackpot
  call: '0x4e4c2801e5373548725642ae8753f701fbfd31a9'
  fn: jackpotAmount()(uint256)
  is: 95000000000000000
  says: 'the jackpot counter is 0.095 ETH, the amount the executed payout sends'
  for: [notes]

- id: owner
  call: '0x4e4c2801e5373548725642ae8753f701fbfd31a9'
  fn: owner()(address)
  is: '0x25434b5eaafb9e16cd80e63d39e3081132ba30df'
  says: 'the owner is 0x25434b5e'
  for: [notes]
- id: owner-code
  code: '0x25434b5eaafb9e16cd80e63d39e3081132ba30df'
  is: empty
  says: 'the owner has no code at the block'
  for: [notes]
- id: jack-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73b4e8a1326e19500fdfa48f0be418dcbb111a106531611fe0527325434b5eaafb9e16cd80e63d39e3081132ba30df31611fc0525f5f5f5f5f734e4c2801e5373548725642ae8753f701fbfd31a95af161200052611fe05173b4e8a1326e19500fdfa48f0be418dcbb111a1065310361202052611fc0517325434b5eaafb9e16cd80e63d39e3081132ba30df3103612040526060612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000015181ff25a98000000000000000000000000000000000000000000000000000002aa1efb94e0000'
  says: 'a third party''s empty call pays 0xb4e8a132 the 0.095 ETH jackpot and the owner the other 0.012 ETH'
  for: [what, evidence-1, evidence-2, justification, action]
- id: jack-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73b4e8a1326e19500fdfa48f0be418dcbb111a106531611fe0527325434b5eaafb9e16cd80e63d39e3081132ba30df31611fc0525f5f5f5f5f734e4c2801e5373548725642ae8753f701fbfd31a95af161200052611fe05173b4e8a1326e19500fdfa48f0be418dcbb111a1065310361202052611fc0517325434b5eaafb9e16cd80e63d39e3081132ba30df3103612040526060612000f3'
    '0xb4e8a1326e19500fdfa48f0be418dcbb111a1065':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017c23eedef78000'
  says: 'the same with code at that account that needs more than 2,300 gas: it gets nothing and the owner gets all 0.107 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: push runs at the block: an empty call pays 0xb4e8a132 0.095 ETH and the owner 0.012 ETH; with storage-writing code there the owner gets all 0.107 ETH"
  claims: "0c18f1c4e3a84b68c10dd435328589adb9a87482fc6899b8c2711d02b481a327"
related: []
---

## What happens

Anyone's empty call to this deposit queue pays its 0.095 ETH jackpot by unchecked send to 0xb4e8a132 and sends the rest of the balance to the owner. If that account's code can't take the 2,300-gas stipend, the owner gets the jackpot too.

## Evidence

- [The fallback](https://etherscan.io/address/0x4e4c2801e5373548725642ae8753f701fbfd31a9#code) pays the jackpot by unchecked send and the rest of the balance to the owner, in anyone's empty call; run at the block, it does exactly that.
- [The contract](https://etherscan.io/address/0x4e4c2801e5373548725642ae8753f701fbfd31a9#code) holds 0.107 ETH; an empty call now pays 0xb4e8a132 0.095 ETH and the owner 0.012 ETH, or the owner all of it once that account has such code.

## Reviewer notes

### Mechanism

The code has x2jpCredit's functions (addJP(address) at 0x9a76c4b2, payDeposits(uint256)); its fallback takes deposits and runs the payouts. Run at the block, a third party's empty call pays the jackpot counter, 0.095 ETH, to 0xb4e8a132, the depositor it is due to, and the rest of the balance, 0.012 ETH, to the owner 0x25434b5e. With code at 0xb4e8a132 that can't take the stipend, the call still succeeds and the owner receives all 0.107 ETH. Whoever sends the call loses nothing either way.

The winner can send the empty call itself: in its own transaction its code is warm, and a receive that takes 2,300 gas once warm is paid. Anyone else's call does not warm it.

At the block: 9 deposits, 4 paid, the other five 0xb4e8a132's; jackpot 0.095 ETH; deposits open; balance 0.107 ETH. The owner has no code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. The calls were run on the runtime code; function names come from x2jpCredit's verified source, whose selectors this code has.
- Executed as read-only calls at the block, with a stand-in sender that makes an empty call and reads both balances: the jackpot goes to 0xb4e8a132 as it is and the rest to the owner, and all of it to the owner once that account has code that writes storage (over 2,300 gas).
- Ruled out: a claim of the jackpot that only the winner can make: the payout runs in the fallback, open to anyone.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4460: the selector 0x9a76c4b2 is addJP(address), not deposit(address); kept a candidate with the question above.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4460: rewritten around the jackpot payout, impact funds-loss, by the lead's ruling of 07:08; the owner's share is backed by a push run at this address; confirmed by a second reader.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; none has code at 26,699,774.
