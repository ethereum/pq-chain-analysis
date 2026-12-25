---
id: contract-84da883d-stipend-locked-payout
format: 2
title: "LastIsMe pays a round's winner only by a send the next buyer triggers"
status: confirmed
severity: INFORMATIONAL
justification: "The next ticket buyer pays the winner by unchecked send; a coded winner's jackpot rolls into the next round."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x84da883d038a04a2d53dba54834b6a62f55a6028"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x84da883d038a04a2d53dba54834b6a62f55a6028#code
  proxy_of:
  copies: 13
  family: "0x8c638826bd18c2ca0262dde0e392c0e75d34da466799d3ccb2555306e008a03e"
  upgradeable: "no"
  admin: "0x7ac328ebda09d27098e2c40d18bb9c39cb95bc34"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep a winning account free of code that can't take 2,300 gas until its jackpot is paid; nothing else pays it."
evidence_level: bytecode
checks:
- id: entry
  selector: '0x84da883d038a04a2d53dba54834b6a62f55a6028'
  fn: buyTicket(address)
  says: the code has buyTicket(address), the function that sells and pays
  for:
  - what
  - evidence-1
  - justification
  - action
- id: price
  call: '0x84da883d038a04a2d53dba54834b6a62f55a6028'
  fn: price()(uint256)
  is: '1000000000000000000'
  says: a ticket costs 1 ETH
  for:
  - what
  - notes
- id: blocks
  call: '0x84da883d038a04a2d53dba54834b6a62f55a6028'
  fn: blocks()(uint256)
  is: 6000
  says: a round lasts 6,000 blocks after the last ticket
  for:
  - what
  - notes
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526000600060006000670de0b6b3a76400007384da883d038a04a2d53dba54834b6a62f55a60285af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x84da883d038a04a2d53dba54834b6a62f55a6028':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x000000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d'
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x000000000000000000000000000000000000000000000000000000000196a590'
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000dbd2fc137a30000'
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x0000000000000000000000000000000000000000000000000000000069430580'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000dbd2fc137a30000'
  says: with one ticket in storage and its round over, a third party's ticket pays that winner 0.99 ETH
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
      code: '0x73491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526000600060006000670de0b6b3a76400007384da883d038a04a2d53dba54834b6a62f55a60285af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x84da883d038a04a2d53dba54834b6a62f55a6028':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x000000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d'
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x000000000000000000000000000000000000000000000000000000000196a590'
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000dbd2fc137a30000'
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x0000000000000000000000000000000000000000000000000000000069430580'
    '0x491bb449745c12b4f73bdc088ec7089f8605db0d':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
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
      code: '0x6000600060006000670de0b6b3a76400007384da883d038a04a2d53dba54834b6a62f55a60285af1612000527fe3450e130000000000000000000000000000000000000000000000000000000060005260206120206004600060007384da883d038a04a2d53dba54834b6a62f55a60285af1506040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000219ab540356cbb839cbe05303d7705fa'
  says: a 1 ETH ticket is accepted and its buyer becomes the last player
  for:
  - what
  - evidence-2
  - notes
- id: count
  call: '0x84da883d038a04a2d53dba54834b6a62f55a6028'
  fn: lastPlayer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'no ticket has been bought: there is no last player'
  for:
  - evidence-2
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x84da883d038a04a2d53dba54834b6a62f55a6028'
  is: 0
  says: the contract holds nothing
  for:
  - evidence-2
  - notes
- id: standin-code
  code: '0x491bb449745c12b4f73bdc088ec7089f8605db0d'
  is: empty
  says: that account has no code at the block
  for:
  - notes
- id: same-code
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73af396dce15cb9e834ff9187f34f589db22c849a83f7384da883d038a04a2d53dba54834b6a62f55a60283f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its code hash equals that of 0xaf396dce, whose card is confirmed
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a3fd-0734-717c-921a-8160f8a4b3ef, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyTicket sends the jackpot to the stored winner by an unchecked 2,300-gas send once the 6,000-block round is over and rolls it on if it fails; it still sells 1 ETH tickets."
  claims: "9120ca062e167aa6baa3e75b5c669d8cfb1bcd75d0018ff8fa7ee4e0be8174e3"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "b9b24054a129865cc30e362a8b2cc969cfb7064438d5673f9131dcdbff37d202"
related: []
---

## What happens

LastIsMe is an unused lottery that still sells 1 ETH tickets: the last buyer before a round runs out wins, and the next buyer's transaction pays the jackpot with send. If the winner's account has code that can't take the 2,300-gas stipend, the jackpot rolls into the next round instead.

## Evidence

- [buyTicket](https://etherscan.io/address/0x84da883d038a04a2d53dba54834b6a62f55a6028#code) pays the stored winner with an unchecked send in a later buyer's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0x84da883d038a04a2d53dba54834b6a62f55a6028#code) holds nothing at the block: nobody has bought a ticket yet, and it still sells them.

## Reviewer notes

### Mechanism

buyTicket(address), also the fallback: when 6,000 blocks have passed since the last ticket, the next buyer's call sends the jackpot to lastPlayer by a CALL that forwards only the 2,300-gas stipend and whose result is dropped, then makes the buyer lastPlayer and sets the jackpot to the whole balance, so an unpaid jackpot rolls into the next round. A send to an account whose code needs more than 2,300 gas fails and the sender's transaction still succeeds, so the payout is lost to that account.

Dormant: nobody is owed anything until someone buys a ticket, which is open to anyone. The contract runs the code of 0xaf396dce15cb9e834ff9187f34f589db22c849a8, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows source for this code; Sourcify and Routescan have none, so the card rests on the bytecode and the node's reads.
- Executed as read-only calls at the block, with a stand-in for the sender and storage set as after one ticket whose round has run out by a stand-in participant, 0x491bb449 (no code): the payout reaches the account while it has no code, and nothing reaches it once it has code that writes storage (over 2,300 gas). A last call checks that a new entry is accepted.
- Ruled out: the winner's own path: there is no withdraw; it can only buy another ticket.
- Ruled out: an owner rescue: the owner can only set fees and the two linked lottery addresses, and change the owner.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4338: filed as a candidate under PQ-40: an empty copy of a carded code that still takes tickets, which gets a card by the lead's ruling of that day.
- 2026-12-23: #4874: confirmed: a deposit goes in at the block and a payout to a coded payee fails on the stipend; rating and copies follow the parent card.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
