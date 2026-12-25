---
id: contract-b49c22ac-stipend-locked-payout
format: 2
title: "Pool pays its contributors by sends that any one of them triggers"
status: confirmed
severity: INFORMATIONAL
justification: "Any contributor's call pays the contributors by unchecked send; a coded one gets nothing and its share is split again."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb49c22acb0c028ecee59c2cc0c45318719106741"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb49c22acb0c028ecee59c2cc0c45318719106741#code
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
  bytecode: '0xb49c22acb0c028ecee59c2cc0c45318719106741'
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
      code: '0x341561000757005b73b49c22acb0c028ecee59c2cc0c453187191067416000527fca8cfce9000000000000000000000000000000000000000000000000000000006020527c01000000000000000000000000000000000000000000000000000000006040526020611fc06044600066b1a2bc2ec5000073491bb449745c12b4f73bdc088ec7089f8605db0d5af1612000527fca8cfce9000000000000000000000000000000000000000000000000000000006000527c13000000000000000000000000000000000000000000000000000000006020526020611fc060246000670d2f13f7789f000073b49c22acb0c028ecee59c2cc0c453187191067415af1612000526020611fc060006000670de0b6b3a764000073b49c22acb0c028ecee59c2cc0c453187191067415af1612000527fb73c6ce90000000000000000000000000000000000000000000000000000000060005273491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526020611fc060046000600073b49c22acb0c028ecee59c2cc0c453187191067415af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x491bb449745c12b4f73bdc088ec7089f8605db0d':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000175f848ce406bca'
  says: two accounts buy the 20 shares, 1 ETH comes in, and one's call pays the other 0.1053 ETH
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
      code: '0x341561000757005b73b49c22acb0c028ecee59c2cc0c453187191067416000527fca8cfce9000000000000000000000000000000000000000000000000000000006020527c01000000000000000000000000000000000000000000000000000000006040526020611fc06044600066b1a2bc2ec5000073491bb449745c12b4f73bdc088ec7089f8605db0d5af1612000527fca8cfce9000000000000000000000000000000000000000000000000000000006000527c13000000000000000000000000000000000000000000000000000000006020526020611fc060246000670d2f13f7789f000073b49c22acb0c028ecee59c2cc0c453187191067415af1612000526020611fc060006000670de0b6b3a764000073b49c22acb0c028ecee59c2cc0c453187191067415af1612000527fb73c6ce90000000000000000000000000000000000000000000000000000000060005273491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526020611fc060046000600073b49c22acb0c028ecee59c2cc0c453187191067415af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x491bb449745c12b4f73bdc088ec7089f8605db0d':
      code: '0x3661000c57600054600055005b60203603602060003760006000602036036000346000355af160005260206000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same once that account has code that needs more than 2,300 gas: nothing reaches it'
  for:
  - what
  - evidence-1
  - justification
  - action
- id: still-open
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x341561000757005b7fca8cfce9000000000000000000000000000000000000000000000000000000006000527c010000000000000000000000000000000000000000000000000000000060205260206120006024600066b1a2bc2ec5000073b49c22acb0c028ecee59c2cc0c453187191067415af1507fac96218100000000000000000000000000000000000000000000000000000000600052602061202060046000600073b49c22acb0c028ecee59c2cc0c453187191067415af1506040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  says: 'a 0.05 ETH share is accepted: the pool then has one stored entry'
  for:
  - what
  - evidence-2
  - notes
- id: count
  call: '0xb49c22acb0c028ecee59c2cc0c45318719106741'
  data: '0xac962181'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the pool has no contributor
  for:
  - evidence-2
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb49c22acb0c028ecee59c2cc0c45318719106741'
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
      code: '0x7368ce34241670071eb18daa687bccd2f285f7b7263f73b49c22acb0c028ecee59c2cc0c453187191067413f1460005260206000f3'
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
  note: "tools/verify_card.py, another model, from --prepare: The checks show the pool empty yet accepting a 0.05 ETH share, and the payout run pays a plain payee 0.1053 ETH while a coded payee gets nothing; the code hash matches the confirmed card's."
  claims: "7473e371e300058da83e0b05b2ef2072a99762b74a4176aaf6ac2e69fc36c30d"
- who: "skylenet:T-01a2a441-e0b1-73cb-98cd-e58d8befd9de, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Wording corrected; checks re-ran and passed: the pool is empty yet accepts a 0.05 ETH share, the payout pays a plain payee 0.1053 ETH while a coded one gets nothing, and the code hash matches the confirmed card's."
  claims: "5dfe77d70759c7f728397ff31d33f3f7f952fcaf77103bfe7a0a78225e06189b"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "4134f64a21a337e3192e7ac50fd487cdc831624c40ba1d65d5ea080550893190"
related: []
---

## What happens

This empty pool still sells shares. Once full, it splits the ETH it receives among its contributors in one call that any of them can make, each by send. If one's account has code that can't take the 2,300-gas stipend, it gets nothing and its share is split among them again.

## Evidence

- [withdrawEarnings](https://etherscan.io/address/0xb49c22acb0c028ecee59c2cc0c45318719106741#code) pays the stored contributors with an unchecked send in one call that any contributor can make.
- [The contract](https://etherscan.io/address/0xb49c22acb0c028ecee59c2cc0c45318719106741#code) holds nothing at the block and has no contributor, but it still sells a share at 0.05 ETH.

## Reviewer notes

### Mechanism

0xca8cfce9(shares) stores msg.sender as a contributor. withdrawEarnings() (0xb73c6ce9), for the owner and the contributors, goes through the list and sends its contributors parts of the balance with a CALL that carries the 2,300-gas stipend, whose result is dropped. A refusal does not stop the call; the coded contributor alone loses, and no record of its share is left.

Dormant: nobody is owed anything until someone buys a share, which is open to anyone. The pool has 20 shares of 0.05 ETH. The contract runs the code of 0x68ce34241670071eb18daa687bccd2f285f7b726, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify, Routescan and Blockscout give none for this address, so the card rests on the bytecode and the node's reads.
- Executed as read-only calls, with stand-ins for the accounts that act. The calls run the pool's whole path: two stand-in accounts buy every share, 1 ETH arrives, and one of them asks for the payout. The payout reaches the payee while its account accepts a plain transfer, and nothing reaches it once its code writes storage on receipt (over 2,300 gas).
- Ruled out: a claim that pays the contributor its own share alone: none in the decompiled code.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4478: filed as a candidate under PQ-40: an empty copy of a carded code that can still be used, which gets a card by the lead's rulings of that day.
- 2026-12-23: wording corrected.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
