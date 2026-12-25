---
id: contract-09e2fb7d-stipend-locked-payout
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
  address: "0x09e2fb7d566d1acfbb1720fc47513100226690b7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x09e2fb7d566d1acfbb1720fc47513100226690b7#code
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
  bytecode: '0x09e2fb7d566d1acfbb1720fc47513100226690b7'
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
      code: '0x341561000757005b6020611fc060006000670de0b6b3a76400007309e2fb7d566d1acfbb1720fc47513100226690b75af1612000527309e2fb7d566d1acfbb1720fc47513100226690b76000527fb73c6ce90000000000000000000000000000000000000000000000000000000060205273491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526020611fc060246000600073bdd8f32706a3ae219bfc096305ad40d434e75a935af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0xbdd8f32706a3ae219bfc096305ad40d434e75a93':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
    '0x09e2fb7d566d1acfbb1720fc47513100226690b7':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000000000000000000000000000000000000000000b'
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x81955a0a11e65eac625c29e8882660bae4e165a75d72780094acae8ece9a29ee': '0x000000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d'
        '0xfd54ff1ed53f34a900b24c5ba64f85761163b5d82d98a47b9bd80e45466993c5': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0x10a81eed9d63d16face5e76357905348e6253d3394086026bb2bf2145d7cc249': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0x26b4a10d0f0b04925c23bd4480ee147c916e5e87a7d68206a533dad160ac81e2': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0xafafe8948a4ed9d478b1e9a5780b119b5edd00ea7d07bc35bef7c814824eb94b': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0xa5049387d9cb649c59f4bda666105ba636c2a103d8e2b232ba4d125737cd2149': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0xa48544818c2c710afa9849c61ec9c60e8acdb3eaa2885f33b37e118cc8fd04ac': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0xb91432bedff11256dbe14161d3606a2657bc9dacf8742f6b817d871dd53fb976': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0x0b705463cf5f7356780ee6e96132d37412c1b5816a4d207b8dcd42c349767457': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0x7b6f1ece0cbe5122a575776770f0494c2d57ed2a50e36c2ba0d811d70ee03b64': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0xba9d637f252776d5e1b3534bbd7554a1265a4ef0539d9ca50abe118598a6973c': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016345785d8a0000'
  says: with 11 contributors stored in a full pool, 1 ETH comes in and the owner's call pays the first 0.1 ETH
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
      code: '0x341561000757005b6020611fc060006000670de0b6b3a76400007309e2fb7d566d1acfbb1720fc47513100226690b75af1612000527309e2fb7d566d1acfbb1720fc47513100226690b76000527fb73c6ce90000000000000000000000000000000000000000000000000000000060205273491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526020611fc060246000600073bdd8f32706a3ae219bfc096305ad40d434e75a935af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0xbdd8f32706a3ae219bfc096305ad40d434e75a93':
      code: '0x3661000657005b60203603602060003760006000602036036000346000355af160005260206000f3'
    '0x491bb449745c12b4f73bdc088ec7089f8605db0d':
      code: '0x5f545f555f5ff3'
    '0x09e2fb7d566d1acfbb1720fc47513100226690b7':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000000000000000000000000000000000000000000b'
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x81955a0a11e65eac625c29e8882660bae4e165a75d72780094acae8ece9a29ee': '0x000000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d'
        '0xfd54ff1ed53f34a900b24c5ba64f85761163b5d82d98a47b9bd80e45466993c5': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0x10a81eed9d63d16face5e76357905348e6253d3394086026bb2bf2145d7cc249': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0x26b4a10d0f0b04925c23bd4480ee147c916e5e87a7d68206a533dad160ac81e2': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0xafafe8948a4ed9d478b1e9a5780b119b5edd00ea7d07bc35bef7c814824eb94b': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0xa5049387d9cb649c59f4bda666105ba636c2a103d8e2b232ba4d125737cd2149': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0xa48544818c2c710afa9849c61ec9c60e8acdb3eaa2885f33b37e118cc8fd04ac': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0xb91432bedff11256dbe14161d3606a2657bc9dacf8742f6b817d871dd53fb976': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0x0b705463cf5f7356780ee6e96132d37412c1b5816a4d207b8dcd42c349767457': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0x7b6f1ece0cbe5122a575776770f0494c2d57ed2a50e36c2ba0d811d70ee03b64': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
        '0xba9d637f252776d5e1b3534bbd7554a1265a4ef0539d9ca50abe118598a6973c': '0x0000000000000000000000005c3f567faff7bad1b5120022e8cbcaa82b4917b3'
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
      code: '0x341561000757005b7fca8cfce9000000000000000000000000000000000000000000000000000000006000527c010000000000000000000000000000000000000000000000000000000060205260206120006024600066b1a2bc2ec500007309e2fb7d566d1acfbb1720fc47513100226690b75af1507fac9621810000000000000000000000000000000000000000000000000000000060005260206120206004600060007309e2fb7d566d1acfbb1720fc47513100226690b75af1506040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  says: 'a 0.05 ETH share is accepted: the pool then has one stored entry'
  for:
  - what
  - evidence-2
  - notes
- id: count
  call: '0x09e2fb7d566d1acfbb1720fc47513100226690b7'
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
  - '0x09e2fb7d566d1acfbb1720fc47513100226690b7'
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
      code: '0x7368ce34241670071eb18daa687bccd2f285f7b7263f7309e2fb7d566d1acfbb1720fc47513100226690b73f1460005260206000f3'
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
  note: "tools/verify_card.py, another model, from --prepare: The checks show the pool empty yet accepting a 0.05 ETH share, and with 11 contributors stored the owner's call pays the first 0.1 ETH while a coded payee gets nothing; the code hash matches the confirmed card's."
  claims: "f225dc00550303b3d0a8cf72737d132bcf022af2ae05652e34b2cbf54ec9bbd6"
- who: "skylenet:T-01a2a441-e0b1-73cb-98cd-e58d8befd9de, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Wording corrected; checks re-ran and passed: the pool is empty yet accepts a 0.05 ETH share, and with 11 contributors stored the owner's call pays the first 0.1 ETH while a coded one gets nothing; the code hash matches the confirmed card's."
  claims: "d79f93272fd5d20c0e85abf627a2e801079ad91764fb8810cc099b283116812c"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "29de0ea5220a6008fb5b18eccfb2668c320969daf544d61862c1488f079f76ce"
related: []
---

## What happens

This empty pool still sells shares. Once full, it splits the ETH it receives among its contributors in one call that any of them can make, each by send. If one's account has code that can't take the 2,300-gas stipend, it gets nothing and its share is split among them again.

## Evidence

- [withdrawEarnings](https://etherscan.io/address/0x09e2fb7d566d1acfbb1720fc47513100226690b7#code) pays the stored contributors with an unchecked send in one call that any contributor can make.
- [The contract](https://etherscan.io/address/0x09e2fb7d566d1acfbb1720fc47513100226690b7#code) holds nothing at the block and has no contributor, but it still sells a share at 0.05 ETH.

## Reviewer notes

### Mechanism

0xca8cfce9(shares) stores msg.sender as a contributor. withdrawEarnings() (0xb73c6ce9), for the owner and the contributors, goes through the list and sends its contributors parts of the balance with a CALL that carries the 2,300-gas stipend, whose result is dropped. A refusal does not stop the call; the coded contributor alone loses, and no record of its share is left.

Dormant: nobody is owed anything until someone buys a share, which is open to anyone. The pool has 1,880 shares of 0.05 ETH. The contract runs the code of 0x68ce34241670071eb18daa687bccd2f285f7b726, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify, Routescan and Blockscout give none for this address, so the card rests on the bytecode and the node's reads.
- Executed as read-only calls, with stand-ins for the accounts that act. Buying all 1,880 shares in one call takes too much gas, so 11 contributor entries are written into storage as in a full pool; 1 ETH arrives and the owner asks for the payout. The payout reaches the payee while its account accepts a plain transfer, and nothing reaches it once its code writes storage on receipt (over 2,300 gas).
- Ruled out: a claim that pays the contributor its own share alone: none in the decompiled code.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4478: filed as a candidate under PQ-40: an empty copy of a carded code that can still be used, which gets a card by the lead's rulings of that day.
- 2026-12-23: wording corrected.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
