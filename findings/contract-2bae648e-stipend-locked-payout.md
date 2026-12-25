---
id: contract-2bae648e-stipend-locked-payout
format: 2
title: "Pool pays its contributors by sends that any one of them triggers"
status: confirmed
severity: INFORMATIONAL
justification: "The owner's or a contributor's call pays by unchecked send; a coded contributor gets nothing and no record is kept."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2bae648ef41f7727fde50ff4cd3a829a4c015749"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2bae648ef41f7727fde50ff4cd3a829a4c015749#code
  proxy_of:
  copies: 34
  family: "0xe85e611d780592443654092ef82a15b9961f936247fed7fe253c4848b44b38d2"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep a contributor's account free of code that can't take 2,300 gas until the pool has paid out; a missed share is not kept for it."
evidence_level: bytecode
checks:
- id: fn-pay
  bytecode: '0x2bae648ef41f7727fde50ff4cd3a829a4c015749'
  has: 63b73c6ce9
  says: the code has the payout function withdrawEarnings()
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x341561000757005b6020611fc060006000670de0b6b3a7640000732bae648ef41f7727fde50ff4cd3a829a4c0157495af161200052732bae648ef41f7727fde50ff4cd3a829a4c0157496000527fb73c6ce900000000000000000000000000000000000000000000000000000000602052739476efc766411d1bc224cd4db00896025a53ba2231611fe0526020611fc060246000600073bdd8f32706a3ae219bfc096305ad40d434e75a935af161200052611fe051739476efc766411d1bc224cd4db00896025a53ba223103612020526040612000f3'
    '0xbdd8f32706a3ae219bfc096305ad40d434e75a93':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: 1 ETH comes in and the owner's call pays the stored contributor 1 ETH
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x341561000757005b6020611fc060006000670de0b6b3a7640000732bae648ef41f7727fde50ff4cd3a829a4c0157495af161200052732bae648ef41f7727fde50ff4cd3a829a4c0157496000527fb73c6ce900000000000000000000000000000000000000000000000000000000602052739476efc766411d1bc224cd4db00896025a53ba2231611fe0526020611fc060246000600073bdd8f32706a3ae219bfc096305ad40d434e75a935af161200052611fe051739476efc766411d1bc224cd4db00896025a53ba223103612020526040612000f3'
    '0xbdd8f32706a3ae219bfc096305ad40d434e75a93':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
    '0x9476efc766411d1bc224cd4db00896025a53ba22':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same once that account has code that needs more than 2,300 gas: nothing reaches it'
  for:
  - what
  - evidence-1
  - justification
  - action
- id: count
  call: '0x2bae648ef41f7727fde50ff4cd3a829a4c015749'
  data: '0xac962181'
  is: '0x0000000000000000000000000000000000000000000000000000000000000006'
  says: 'the pool is full: 6 entries are stored'
  for:
  - evidence-2
  - notes
- id: state
  call: '0x2bae648ef41f7727fde50ff4cd3a829a4c015749'
  data: '0x200d2ed2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: it no longer sells shares
  for:
  - evidence-2
  - notes
- id: buyer
  tx: '0x43d26aac3da4487969a8fa7b68cf62fe1a153d47e69b4a4b0eb8f6ee4914eff7'
  to: '0x2bae648ef41f7727fde50ff4cd3a829a4c015749'
  ok: true
  says: the shares were bought in this transaction
  for:
  - notes
- id: payee-code
  code: '0x9476efc766411d1bc224cd4db00896025a53ba22'
  is: empty
  says: that contributor has no code at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2bae648ef41f7727fde50ff4cd3a829a4c015749'
  is: 0
  says: the contract holds nothing
  for:
  - evidence-2
  - notes
- id: same-code
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7368ce34241670071eb18daa687bccd2f285f7b7263f732bae648ef41f7727fde50ff4cd3a829a4c0157493f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its code hash equals that of 0x68ce3424, whose card is confirmed
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a441-e0b1-73cb-98cd-e58d8befd9de, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks show the pool full and empty, yet 1 ETH sent in is paid out to its stored contributor, and a coded contributor gets nothing; the code hash matches the confirmed card's."
  claims: "f9aab22e63cb8fa3fd467c44ba6c71cc4bac8a7833eac89e981a0f05e4e6231d"
- who: "skylenet:T-01a2a441-e0b1-73cb-98cd-e58d8befd9de, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Wording corrected; checks re-ran and passed: the pool is full and empty, yet 1 ETH sent in is paid out to its stored contributor while a coded one gets nothing; the code hash matches the confirmed card's."
  claims: "31fd7615c5fba7a612cce33c0b4761dbb645d575de7717246afdb02de1d55ef1"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "1acad04d990f2999c15cc92aa24d836e07d5070ea03b09c8f03ef269c5cc8914"
related: []
---

## What happens

This full pool splits any ETH it receives among its contributors in one call that the owner or any of them can make, each by send. If a contributor's account has code that can't take the 2,300-gas stipend, it gets nothing. The pool holds nothing now, but anyone can send it ETH.

## Evidence

- [withdrawEarnings](https://etherscan.io/address/0x2bae648ef41f7727fde50ff4cd3a829a4c015749#code) pays the stored contributors with an unchecked send in one call that any contributor can make.
- [The contract](https://etherscan.io/address/0x2bae648ef41f7727fde50ff4cd3a829a4c015749#code) is full and holds nothing at the block; ETH sent to it is still paid out to its contributor.

## Reviewer notes

### Mechanism

0xca8cfce9(shares) stores msg.sender as a contributor. withdrawEarnings() (0xb73c6ce9), for the owner and the contributors, goes through the list and sends its contributors parts of the balance with a CALL that carries the 2,300-gas stipend, whose result is dropped. A refusal does not stop the call; the coded contributor alone loses, and no record of its share is left.

Dormant: the pool holds nothing. What opens the next payout is ETH arriving, from any account. All 6 entries are 0x9476efc7's (no code). The contract runs the code of 0x68ce34241670071eb18daa687bccd2f285f7b726, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify, Routescan and Blockscout give none for this address, so the card rests on the bytecode and the node's reads.
- Executed as read-only calls, with stand-ins for the accounts that act. 1 ETH is sent to the pool and the owner asks for the payout. The payout reaches the payee while its account accepts a plain transfer, and nothing reaches it once its code writes storage on receipt (over 2,300 gas).
- Ruled out: a claim that pays the contributor its own share alone: none in the decompiled code.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4478: filed as a candidate under PQ-40: an empty copy of a carded code that can still be used, which gets a card by the lead's rulings of that day.
- 2026-12-23: wording corrected.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
