---
id: cryptosoccrtoken-c95c0910-previous-holder-payment
format: 2
title: "Nobody can buy a token once its owner's account refuses ETH transfers"
status: confirmed
severity: INFORMATIONAL
justification: 'A purchase pays the token''s owner by transfer; once that account refuses it, nobody can buy that token.'
category: migration-notice
pattern: PQ-42
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc95c0910d39d1f6cd3bd71e4b689660c18172b7b"
  name: "CryptoSoccrToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc95c0910d39d1f6cd3bd71e4b689660c18172b7b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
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
  selector: '0xc95c0910d39d1f6cd3bd71e4b689660c18172b7b'
  fn: purchase(uint256)
  says: 'the code has purchase(uint256)'
  for: [what, evidence-1]
- id: src-set
  source: '0xc95c0910d39d1f6cd3bd71e4b689660c18172b7b'
  file: CryptoSoccrToken.sol
  line: 272
  has: '_transfer(oldOwner, newOwner, _tokenId);'
  says: 'purchase moves the token to the caller'
  for: [what, evidence-1, justification]
- id: src-pay
  source: '0xc95c0910d39d1f6cd3bd71e4b689660c18172b7b'
  file: CryptoSoccrToken.sol
  line: 277
  has: 'oldOwner.transfer(payment);'
  says: 'then pays the old owner with transfer'
  for: [what, evidence-1, justification]
- id: payout
  source: '0xc95c0910d39d1f6cd3bd71e4b689660c18172b7b'
  file: CryptoSoccrToken.sol
  line: 237
  has: 'function payout(address _to) public onlyCLevel {'
  says: 'management withdraws what the contract holds'
  for: [whose, notes]
- id: holder
  call: '0xc95c0910d39d1f6cd3bd71e4b689660c18172b7b'
  fn: ownerOf(uint256)(address)
  args:
  - 296
  is: '0x123085670e817602041e58febb243abe01a9a825'
  says: 'the owner of token 296 at the block is 0x12308567'
  for: [evidence-2, notes]
- id: price
  call: '0xc95c0910d39d1f6cd3bd71e4b689660c18172b7b'
  fn: priceOf(uint256)(uint256)
  args:
  - 296
  is: 245263678227797644
  says: 'token 296 costs 0.245264 ETH'
  for: [evidence-2, notes]
- id: holder-code
  code: '0x123085670e817602041e58febb243abe01a9a825'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: handover
  selector: '0xc95c0910d39d1f6cd3bd71e4b689660c18172b7b'
  fn: transfer(address,uint256)
  says: 'the code has transfer(address,uint256), so the owner can hand the token over'
  for: [what, notes]
- id: real-tx
  tx: '0xd4e93414fb8856f7ee8b5ca17027ad18337d2126ae4f62bd77f9827e125a1166'
  to: '0xc95c0910d39d1f6cd3bd71e4b689660c18172b7b'
  ok: true
  says: 'the takeover replayed below, in block 6,224,617'
  for: [evidence-2, notes]
- id: now-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73123085670e817602041e58febb243abe01a9a82531611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f000001280000000000000000000000000000000000000000000000000000000060205260006000602460006703675a041112d68c73c95c0910d39d1f6cd3bd71e4b689660c18172b7b5af161200052611fe05173123085670e817602041e58febb243abe01a9a8253103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000333120e100c9679'
  says: 'at the block a purchase of token 296 that pays 0.245264 ETH succeeds and pays the current holder 0.230548 ETH'
  for: [what, evidence-1, justification, action]
- id: now-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73123085670e817602041e58febb243abe01a9a82531611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f000001280000000000000000000000000000000000000000000000000000000060205260006000602460006703675a041112d68c73c95c0910d39d1f6cd3bd71e4b689660c18172b7b5af161200052611fe05173123085670e817602041e58febb243abe01a9a8253103612020526040612000f3'
    '0x123085670e817602041e58febb243abe01a9a825':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at the current holder that needs more than 2,300 gas: the call fails and nobody takes over'
  for: [what, evidence-1, justification, action]
- id: replay-plain
  call: '0x123085670e817602041e58febb243abe01a9a825'
  data: '0x00000000'
  from: '0x123085670e817602041e58febb243abe01a9a825'
  at: 6224616
  override:
    '0x123085670e817602041e58febb243abe01a9a825':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b731193c61ecd44c93233e31c21822ab5f248b2ba9b31611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f000001280000000000000000000000000000000000000000000000000000000060205260006000602460006702220c096008645173c95c0910d39d1f6cd3bd71e4b689660c18172b7b5af161200052611fe051731193c61ecd44c93233e31c21822ab5f248b2ba9b3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000020148c121f36889'
  says: 'the real takeover of block 6,224,617, sent again on the state before it, succeeds and pays the previous holder 0.144477 ETH'
  for: [evidence-2, notes]
- id: replay-coded
  call: '0x123085670e817602041e58febb243abe01a9a825'
  data: '0x00000000'
  from: '0x123085670e817602041e58febb243abe01a9a825'
  at: 6224616
  override:
    '0x123085670e817602041e58febb243abe01a9a825':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b731193c61ecd44c93233e31c21822ab5f248b2ba9b31611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f000001280000000000000000000000000000000000000000000000000000000060205260006000602460006702220c096008645173c95c0910d39d1f6cd3bd71e4b689660c18172b7b5af161200052611fe051731193c61ecd44c93233e31c21822ab5f248b2ba9b3103612020526040612000f3'
    '0x1193c61ecd44c93233e31c21822ab5f248b2ba9b':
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
  claims: "43f8f876b5733b90a6337256576cb618b7807a8d408affcead5870cb55f56050"
related: []
---

## What happens

CryptoSoccrToken sells player tokens whose price rises with each sale. Buying one sends its owner 94% of the price with transfer. Once that owner's account has code that can't take the 2,300-gas stipend, every purchase of that token reverts unless the owner hands it over first.

## Evidence

- [purchase](https://etherscan.io/address/0xc95c0910d39d1f6cd3bd71e4b689660c18172b7b#code) moves the token to the buyer and pays the old owner with transfer; a refused payment reverts the purchase.
- [Token 296](https://etherscan.io/address/0xc95c0910d39d1f6cd3bd71e4b689660c18172b7b#code) is for sale at the block: a 0.245264 ETH purchase pays 0x12308567, and fails once that account has code needing more than 2,300 gas.

## Reviewer notes

### Mechanism

purchase(296) reads the token's owner and price, requires a payment of at least the price, raises the price, moves the token to the caller (line 272), then sends the old owner its share of the price with transfer (line 277) and returns any excess. A refused transfer reverts the whole purchase, the buyer's payment included, so nothing is lost; the next buyers are shut out. The owner can hand the token to another account with transfer before its own account takes code. No upgrade path.

At the block: the owner of token 296, 0x12308567, has no code; the token costs 0.245264 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as read-only calls through a stand-in contract that sends the takeover with its price and reports whether it succeeded and what the previous holder gained: at the block, and the real takeover of block 6,224,617 on the state before it. Each succeeds and pays the previous holder, and fails once that account has code that writes storage (over 2,300 gas).
- Ruled out: a credit the holder withdraws later: the payment is a direct transfer.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-24: #4929: filed as a candidate under PQ-42 from a scan of 2,300-gas pushes to the sender of a contract's previous pushing transaction.
- 2026-12-24: confirmed by a second reader (#5053), who sent the takeover again from a plain account at the block, with and without code at the holder.
- 2026-12-24: #5097: at 26,690,000, 1 account holds the position, 0x123085670e817602041e58febb243abe01a9a825; none has code at 26,699,774.
