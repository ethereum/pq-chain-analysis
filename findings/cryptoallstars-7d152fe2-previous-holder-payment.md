---
id: cryptoallstars-7d152fe2-previous-holder-payment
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
  address: "0x7d152fe26431e6585dbff9ef37e375e49b862739"
  name: "CryptoAllStars"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7d152fe26431e6585dbff9ef37e375e49b862739#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 82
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
  selector: '0x7d152fe26431e6585dbff9ef37e375e49b862739'
  fn: purchase(uint256)
  says: 'the code has purchase(uint256)'
  for: [what, evidence-1]
- id: src-set
  source: '0x7d152fe26431e6585dbff9ef37e375e49b862739'
  file: CryptoAllStars.sol
  line: 217
  has: '_transfer(oldOwner, newOwner, _tokenId);'
  says: 'purchase moves the token to the caller'
  for: [what, evidence-1, justification]
- id: src-pay
  source: '0x7d152fe26431e6585dbff9ef37e375e49b862739'
  file: CryptoAllStars.sol
  line: 221
  has: 'oldOwner.transfer(payment);'
  says: 'then pays the old owner with transfer'
  for: [what, evidence-1, justification]
- id: payout
  source: '0x7d152fe26431e6585dbff9ef37e375e49b862739'
  file: CryptoAllStars.sol
  line: 185
  has: 'function payout() public onlyManagement {'
  says: 'management withdraws what the contract holds'
  for: [whose, notes]
- id: holder
  call: '0x7d152fe26431e6585dbff9ef37e375e49b862739'
  fn: ownerOf(uint256)(address)
  args:
  - 94
  is: '0x06fdeef8ed1191c3a3220221571d83af715a6f42'
  says: 'the owner of token 94 at the block is 0x06fdeef8'
  for: [evidence-2, notes]
- id: price
  call: '0x7d152fe26431e6585dbff9ef37e375e49b862739'
  fn: priceOf(uint256)(uint256)
  args:
  - 94
  is: 436024316849391
  says: 'token 94 costs 0.000436024 ETH'
  for: [evidence-2, notes]
- id: holder-code
  code: '0x06fdeef8ed1191c3a3220221571d83af715a6f42'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: handover
  selector: '0x7d152fe26431e6585dbff9ef37e375e49b862739'
  fn: transfer(address,uint256)
  says: 'the code has transfer(address,uint256), so the owner can hand the token over'
  for: [what, notes]
- id: real-tx
  tx: '0xf909281815861cf855a45b1f14b7a1f7a089bae45376e6467f2e3d6dada0357a'
  to: '0x7d152fe26431e6585dbff9ef37e375e49b862739'
  ok: true
  says: 'the takeover replayed below, in block 25,902,968'
  for: [evidence-2, notes]
- id: now-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b7306fdeef8ed1191c3a3220221571d83af715a6f4231611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f0000005e00000000000000000000000000000000000000000000000000000000602052600060006024600066018c8fd284ecef737d152fe26431e6585dbff9ef37e375e49b8627395af161200052611fe0517306fdeef8ed1191c3a3220221571d83af715a6f423103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000016cd63c8ec57f'
  says: 'at the block a purchase of token 94 that pays 0.000436024 ETH succeeds and pays the current holder 0.000401142 ETH'
  for: [what, evidence-1, justification, action]
- id: now-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b7306fdeef8ed1191c3a3220221571d83af715a6f4231611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f0000005e00000000000000000000000000000000000000000000000000000000602052600060006024600066018c8fd284ecef737d152fe26431e6585dbff9ef37e375e49b8627395af161200052611fe0517306fdeef8ed1191c3a3220221571d83af715a6f423103612020526040612000f3'
    '0x06fdeef8ed1191c3a3220221571d83af715a6f42':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at the current holder that needs more than 2,300 gas: the call fails and nobody takes over'
  for: [what, evidence-1, justification, action]
- id: replay-plain
  call: '0x06fdeef8ed1191c3a3220221571d83af715a6f42'
  data: '0x00000000'
  from: '0x06fdeef8ed1191c3a3220221571d83af715a6f42'
  at: 25902967
  override:
    '0x06fdeef8ed1191c3a3220221571d83af715a6f42':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b739cabfb29ad2a9c785a11494c7c77823e375e4add31611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f0000005e00000000000000000000000000000000000000000000000000000000602052600060006024600065ba62510627ae737d152fe26431e6585dbff9ef37e375e49b8627395af161200052611fe051739cabfb29ad2a9c785a11494c7c77823e375e4add3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000ab792bd2766c'
  says: 'the real takeover of block 25,902,968, sent again on the state before it, succeeds and pays the previous holder 0.000188537 ETH'
  for: [evidence-2, notes]
- id: replay-coded
  call: '0x06fdeef8ed1191c3a3220221571d83af715a6f42'
  data: '0x00000000'
  from: '0x06fdeef8ed1191c3a3220221571d83af715a6f42'
  at: 25902967
  override:
    '0x06fdeef8ed1191c3a3220221571d83af715a6f42':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b739cabfb29ad2a9c785a11494c7c77823e375e4add31611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f0000005e00000000000000000000000000000000000000000000000000000000602052600060006024600065ba62510627ae737d152fe26431e6585dbff9ef37e375e49b8627395af161200052611fe051739cabfb29ad2a9c785a11494c7c77823e375e4add3103612020526040612000f3'
    '0x9cabfb29ad2a9c785a11494c7c77823e375e4add':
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
  claims: "06fbee10cb2a8d264dcc7875703ccd1dd933de15a2e494450ce882a098e84e80"
related: []
---

## What happens

CryptoAllStars sells all-star tokens whose price rises with each sale. Buying one sends its owner 92% of the price with transfer. Once that owner's account has code that can't take the 2,300-gas stipend, every purchase of that token reverts unless the owner hands it over first.

## Evidence

- [purchase](https://etherscan.io/address/0x7d152fe26431e6585dbff9ef37e375e49b862739#code) moves the token to the buyer and pays the old owner with transfer; a refused payment reverts the purchase.
- [Token 94](https://etherscan.io/address/0x7d152fe26431e6585dbff9ef37e375e49b862739#code) is for sale at the block: a 0.000436024 ETH purchase pays 0x06fdeef8, and fails once that account has code needing more than 2,300 gas.

## Reviewer notes

### Mechanism

purchase(94) reads the token's owner and price, requires a payment of at least the price, raises the price, moves the token to the caller (line 217), then sends the old owner its share of the price with transfer (line 221) and returns any excess. A refused transfer reverts the whole purchase, the buyer's payment included, so nothing is lost; the next buyers are shut out. The owner can hand the token to another account with transfer before its own account takes code. No upgrade path.

At the block: the owner of token 94, 0x06fdeef8, has no code; the token costs 0.000436024 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as read-only calls through a stand-in contract that sends the takeover with its price and reports whether it succeeded and what the previous holder gained: at the block, and the real takeover of block 25,902,968 on the state before it. Each succeeds and pays the previous holder, and fails once that account has code that writes storage (over 2,300 gas).
- Ruled out: a credit the holder withdraws later: the payment is a direct transfer.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-24: #4929: filed as a candidate under PQ-42 from a scan of 2,300-gas pushes to the sender of a contract's previous pushing transaction.
- 2026-12-24: confirmed by a second reader (#5053), who sent the takeover again from a plain account at the block, with and without code at the holder.
- 2026-12-24: #5097: at 26,690,000, 1 account holds the position, 0x06fdeef8ed1191c3a3220221571d83af715a6f42; none has code at 26,699,774.
