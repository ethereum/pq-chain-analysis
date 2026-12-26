---
id: ballertoken-f9bea6a8-previous-holder-payment
format: 2
title: "Nobody can buy a team once its owner's account refuses ETH transfers"
status: confirmed
severity: INFORMATIONAL
justification: 'A purchase pays the team''s owner by transfer; once that account refuses it, nobody can buy that team.'
category: migration-notice
pattern: PQ-42
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf9bea6a897f842bbe90562b06a0a13b1890b688c"
  name: "BallerToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf9bea6a897f842bbe90562b06a0a13b1890b688c#code
  proxy_of:
  copies: 2
  family: "0x8f259d5d57d37baeceadebf59f3b0b317e04b13b620aa6cac3d4b91f982a1f98"
  upgradeable: "no"
  admin: "0xc1ad79ab00b3f63577ca653cdfda344e9847d4d0"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Credit the previous owner for a later withdrawal in a new deployment; this one can''t change how it pays.'
evidence_level: source
checks:
- id: entry
  selector: '0xf9bea6a897f842bbe90562b06a0a13b1890b688c'
  fn: purchase(uint256)
  says: 'the code has purchase(uint256)'
  for: [what, evidence-1]
- id: src-set
  source: '0xf9bea6a897f842bbe90562b06a0a13b1890b688c'
  file: BallerToken.sol
  line: 295
  has: '_transfer(oldOwner, newOwner, _teamId);'
  says: 'purchase moves the team to the caller'
  for: [what, evidence-1, justification]
- id: src-pay
  source: '0xf9bea6a897f842bbe90562b06a0a13b1890b688c'
  file: BallerToken.sol
  line: 298
  has: 'oldOwner.transfer(payment);'
  says: 'then pays the old owner with transfer'
  for: [what, evidence-1, justification]
- id: payout
  source: '0xf9bea6a897f842bbe90562b06a0a13b1890b688c'
  file: BallerToken.sol
  line: 198
  has: 'function payout(address _to) public onlyOwner {'
  says: 'management withdraws what the contract holds'
  for: [whose, notes]
- id: holder
  call: '0xf9bea6a897f842bbe90562b06a0a13b1890b688c'
  fn: ownerOf(uint256)(address)
  args:
  - 21
  is: '0xa2381223639181689cd6c46d38a1a4884bb6d83c'
  says: 'the owner of team 21 at the block is 0xa2381223'
  for: [evidence-2, notes]
- id: price
  call: '0xf9bea6a897f842bbe90562b06a0a13b1890b688c'
  fn: priceOfTeam(uint256)(uint256,uint256)
  args:
  - 21
  is:
  - 160000000000000000
  - 21
  says: 'team 21 costs 0.16 ETH'
  for: [evidence-2, notes]
- id: holder-code
  code: '0xa2381223639181689cd6c46d38a1a4884bb6d83c'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: real-tx
  tx: '0x20a768dd19bf81f120db434fccbc291959f7f41cb90f4b23ea49fa667c77c54a'
  to: '0xf9bea6a897f842bbe90562b06a0a13b1890b688c'
  ok: true
  says: 'the takeover replayed below, in block 5,328,033'
  for: [evidence-2, notes]
- id: now-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73a2381223639181689cd6c46d38a1a4884bb6d83c31611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f000000150000000000000000000000000000000000000000000000000000000060205260006000602460006702386f26fc10000073f9bea6a897f842bbe90562b06a0a13b1890b688c5af161200052611fe05173a2381223639181689cd6c46d38a1a4884bb6d83c3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000021c0331d5dc0000'
  says: 'at the block a purchase of team 21 that pays 0.16 ETH succeeds and pays the current holder 0.152 ETH'
  for: [what, evidence-1, justification, action]
- id: now-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73a2381223639181689cd6c46d38a1a4884bb6d83c31611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f000000150000000000000000000000000000000000000000000000000000000060205260006000602460006702386f26fc10000073f9bea6a897f842bbe90562b06a0a13b1890b688c5af161200052611fe05173a2381223639181689cd6c46d38a1a4884bb6d83c3103612020526040612000f3'
    '0xa2381223639181689cd6c46d38a1a4884bb6d83c':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at the current holder that needs more than 2,300 gas: the call fails and nobody takes over'
  for: [what, evidence-1, justification, action]
- id: replay-plain
  call: '0xa2381223639181689cd6c46d38a1a4884bb6d83c'
  data: '0x00000000'
  from: '0xa2381223639181689cd6c46d38a1a4884bb6d83c'
  at: 5328032
  override:
    '0xa2381223639181689cd6c46d38a1a4884bb6d83c':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73fddbc3929ba83c3faedef78b505b2658612cb3b731611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f0000001500000000000000000000000000000000000000000000000000000000602052600060006024600067011c37937e08000073f9bea6a897f842bbe90562b06a0a13b1890b688c5af161200052611fe05173fddbc3929ba83c3faedef78b505b2658612cb3b73103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000010e0198eaee0000'
  says: 'the real takeover of block 5,328,033, sent again on the state before it, succeeds and pays the previous holder 0.076 ETH'
  for: [evidence-2, notes]
- id: replay-coded
  call: '0xa2381223639181689cd6c46d38a1a4884bb6d83c'
  data: '0x00000000'
  from: '0xa2381223639181689cd6c46d38a1a4884bb6d83c'
  at: 5328032
  override:
    '0xa2381223639181689cd6c46d38a1a4884bb6d83c':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73fddbc3929ba83c3faedef78b505b2658612cb3b731611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f0000001500000000000000000000000000000000000000000000000000000000602052600060006024600067011c37937e08000073f9bea6a897f842bbe90562b06a0a13b1890b688c5af161200052611fe05173fddbc3929ba83c3faedef78b505b2658612cb3b73103612020526040612000f3'
    '0xfddbc3929ba83c3faedef78b505b2658612cb3b7':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same takeover with code at the previous holder that needs more than 2,300 gas fails'
  for: [evidence-2, notes]
sources:
- who: "skylenet:T-01a2a502-fdf1-75b6-903a-d02b474e4f69, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: I sent the takeover again from a plain account: it passes at the block and reverts with code at the holder that needs over 2,300 gas; the source lines show who is paid and stored"
  claims: "d2b40d1cf06d7dbf89f215c9aa0f44724d791919e19ae09633071d4f50922d00"
related: []
---

## What happens

BallerToken sells team tokens whose price rises with each sale. Buying one sends its owner most of the price with transfer. Once that owner's account has code that can't take the 2,300-gas stipend, every purchase of that team reverts and it stays with that owner.

## Evidence

- [purchase](https://etherscan.io/address/0xf9bea6a897f842bbe90562b06a0a13b1890b688c#code) moves the team to the buyer and pays the old owner with transfer; a refused payment reverts the purchase.
- [Team 21](https://etherscan.io/address/0xf9bea6a897f842bbe90562b06a0a13b1890b688c#code) is for sale at the block: a 0.16 ETH purchase pays 0xa2381223, and fails once that account has code needing more than 2,300 gas.

## Reviewer notes

### Mechanism

purchase(21) reads the token's owner and price, requires a payment of at least the price, raises the price, moves the token to the caller (line 295), then sends the old owner its share of the price with transfer (line 298) and returns any excess. A refused transfer reverts the whole purchase, the buyer's payment included, so nothing is lost; the next buyers are shut out. No upgrade path.

At the block: the owner of team 21, 0xa2381223, has no code; the team costs 0.16 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as read-only calls through a stand-in contract that sends the takeover with its price and reports whether it succeeded and what the previous holder gained: at the block, and the real takeover of block 5,328,033 on the state before it. Each succeeds and pays the previous holder, and fails once that account has code that writes storage (over 2,300 gas).
- Ruled out: a hand-over: the code has no transfer function, and only purchase calls _transfer.
- Ruled out: a credit the holder withdraws later: the payment is a direct transfer.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-24: #4929: filed as a candidate under PQ-42 from a scan of 2,300-gas pushes to the sender of a contract's previous pushing transaction.
- 2026-12-24: confirmed by a second reader (#5053), who sent the takeover again from a plain account at the block, with and without code at the holder.
- 2026-12-24: #5097: at 26,690,000, 1 account holds the position, 0xa2381223639181689cd6c46d38a1a4884bb6d83c; none has code at 26,699,774.
