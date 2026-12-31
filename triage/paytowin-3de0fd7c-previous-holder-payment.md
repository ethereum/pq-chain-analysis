---
id: paytowin-3de0fd7c-previous-holder-payment
format: 2
title: The round's pot is stuck if the leading whale's account refuses ETH transfers
status: candidate
severity: INFORMATIONAL
justification: The pot is paid only by transfer to the whale; if its account refuses it, neither a claim nor a new
  bid passes.
category: migration-notice
pattern: PQ-40
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x3de0fd7c3a400321ad44a76e9068fa8b807f3650'
  name: PaytoWin
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x3de0fd7c3a400321ad44a76e9068fa8b807f3650#code
  proxy_of: null
  copies: 3
  family: '0x5d3881936cb19d550762f3aa0c16cf943850151a778af0fe24c5be0d2e745bee'
  upgradeable: 'no'
  admin: '0xa71a51a4863a2f9c2a83a9feb284595020cc80a7'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Let the whale withdraw a credited pot, in a new deployment; until then a whale keeps an account that takes
  a plain transfer.
evidence_level: source
checks:
- id: entry
  selector: '0x3de0fd7c3a400321ad44a76e9068fa8b807f3650'
  fn: Buy()
  says: the code has Buy()
  for:
  - what
  - evidence-1
- id: src-pay
  source: '0x3de0fd7c3a400321ad44a76e9068fa8b807f3650'
  file: PaytoWin.sol
  line: 43
  has: if (whale != address(0)) whale.transfer(lastbuy / 2);
  says: Buy refunds half the last buy to the biggest whale with transfer
  for:
  - what
  - evidence-1
  - justification
- id: src-set
  source: '0x3de0fd7c3a400321ad44a76e9068fa8b807f3650'
  file: PaytoWin.sol
  line: 44
  has: biggestWhale = msg.sender;
  says: then makes the caller the biggest whale
  for:
  - what
  - evidence-1
  - justification
- id: src-claim
  source: '0x3de0fd7c3a400321ad44a76e9068fa8b807f3650'
  file: PaytoWin.sol
  line: 27
  has: biggestWhale = address(0);
  says: a claim ends the round and clears the whale, so the next Buy starts a new one
  for:
  - what
- id: now-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73111111111111111111111111111111111111111131611fe0527f974c86b500000000000000000000000000000000000000000000000000000000600052600060006004600066470de4df820000733de0fd7c3a400321ad44a76e9068fa8b807f36505af161200052611fe0517311111111111111111111111111111111111111113103612020526040612000f3'
    '0x3de0fd7c3a400321ad44a76e9068fa8b807f3650':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000000000000000000000000000002386f26fc10000'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000001111111111111111111111111111111111111111'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000011c37937e08000'
  says: with a 0.01 ETH buy-in by a stand-in whale in storage, a 0.02 ETH Buy succeeds and refunds that whale 0.005
    ETH
  for:
  - what
  - evidence-1
  - justification
  - action
- id: now-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73111111111111111111111111111111111111111131611fe0527f974c86b500000000000000000000000000000000000000000000000000000000600052600060006004600066470de4df820000733de0fd7c3a400321ad44a76e9068fa8b807f36505af161200052611fe0517311111111111111111111111111111111111111113103612020526040612000f3'
    '0x3de0fd7c3a400321ad44a76e9068fa8b807f3650':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000000000000000000000000000002386f26fc10000'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000001111111111111111111111111111111111111111'
    '0x1111111111111111111111111111111111111111':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at the current holder that needs more than 2,300 gas: the call fails and nobody takes
    over'
  for:
  - what
  - evidence-1
  - justification
  - action
- id: src-pot
  source: '0x3de0fd7c3a400321ad44a76e9068fa8b807f3650'
  file: PaytoWin.sol
  line: 30
  has: whale.transfer(pot);
  says: a claim pays the pot to the whale with transfer; no other line pays it
  for:
  - what
  - justification
  - whose
- id: claim-plain
  call: '0x3de0fd7c3a400321ad44a76e9068fa8b807f3650'
  fn: claim()()
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x3de0fd7c3a400321ad44a76e9068fa8b807f3650':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000000000000000000000000000002386f26fc10000'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000001111111111111111111111111111111111111111'
  is: 0x
  says: with a stand-in whale in storage, a claim by a stranger passes
  for:
  - what
  - justification
  - action
  - whose
- id: claim-coded
  call: '0x3de0fd7c3a400321ad44a76e9068fa8b807f3650'
  fn: claim()()
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x3de0fd7c3a400321ad44a76e9068fa8b807f3650':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000000000000000000000000000002386f26fc10000'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000001111111111111111111111111111111111111111'
    '0x1111111111111111111111111111111111111111':
      code: '0x60005460005560006000f3'
  reverts: true
  says: the same claim reverts once the whale has code that needs more than 2,300 gas
  for:
  - what
  - justification
  - action
  - whose
sources:
- who: skylenet:T-01a2a502-fdf1-75b6-903a-d02b474e4f69, Anthropic Claude
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- paytowin-b5f7504b-previous-holder-payment
---

## What happens

PaytoWin runs rounds: the last bidder after a quiet day takes the pot. A bid refunds the current whale and a claim pays it the pot, both with transfer. Once that whale's account has code that can't take the 2,300-gas stipend, both revert and the pot stays stuck. No round is open today.

## Evidence

- [Buy](https://etherscan.io/address/0x3de0fd7c3a400321ad44a76e9068fa8b807f3650#code) refunds half the last bid to the stored whale with transfer, then makes the caller the whale; a refused refund reverts the bid.

## Reviewer notes

### Mechanism

The same code family as 0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e (the same code), whose reviewed card (paytowin-b5f7504b-previous-holder-payment) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,660,000 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check real-tx and what rests on it (evidence-2, notes), because it gives FAIL: block 10,644,773, to 0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e, succeeded.
- Left out here: check replay-plain and what rests on it (evidence-2, notes), because it gives FAIL: 0x000000000000000000000000000000000000000000000000000000000000000000000000.
- Left out with those parts: check holder.
- Left out with those parts: check price.
- Left out with those parts: check replay-coded.

### History

- 2026-12-28: Written by script from the reviewed card of the same code (paytowin-b5f7504b-previous-holder-payment), by tools/copies.py; no reader has read this address.
