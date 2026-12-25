---
id: ethernumbers-3f214f93-previous-holder-payment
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
  address: "0x3f214f938e4e02c3823b852ab0f275f6c7352ec8"
  name: "EtherNumbers"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3f214f938e4e02c3823b852ab0f275f6c7352ec8#code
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
  selector: '0x3f214f938e4e02c3823b852ab0f275f6c7352ec8'
  fn: purchase(uint256)
  says: 'the code has purchase(uint256)'
  for: [what, evidence-1]
- id: src-set
  source: '0x3f214f938e4e02c3823b852ab0f275f6c7352ec8'
  file: EtherNumbers.sol
  line: 227
  has: '_transfer(oldOwner, newOwner, _tokenId);'
  says: 'purchase moves the token to the caller'
  for: [what, evidence-1, justification]
- id: src-pay
  source: '0x3f214f938e4e02c3823b852ab0f275f6c7352ec8'
  file: EtherNumbers.sol
  line: 231
  has: 'oldOwner.transfer(payment);'
  says: 'then pays the old owner with transfer'
  for: [what, evidence-1, justification]
- id: payout
  source: '0x3f214f938e4e02c3823b852ab0f275f6c7352ec8'
  file: EtherNumbers.sol
  line: 192
  has: 'function payout(address _to) public onlyCLevel {'
  says: 'management withdraws what the contract holds'
  for: [whose, notes]
- id: holder
  call: '0x3f214f938e4e02c3823b852ab0f275f6c7352ec8'
  fn: ownerOf(uint256)(address)
  args:
  - 56
  is: '0x3565b5c744847be28a2c7c2c4687efb067ce4be4'
  says: 'the owner of token 56 at the block is 0x3565b5c7'
  for: [evidence-2, notes]
- id: price
  call: '0x3f214f938e4e02c3823b852ab0f275f6c7352ec8'
  fn: priceOf(uint256)(uint256)
  args:
  - 56
  is: 398492455441770603
  says: 'token 56 costs 0.398492 ETH'
  for: [evidence-2, notes]
- id: holder-code
  code: '0x3565b5c744847be28a2c7c2c4687efb067ce4be4'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: handover
  selector: '0x3f214f938e4e02c3823b852ab0f275f6c7352ec8'
  fn: transfer(address,uint256)
  says: 'the code has transfer(address,uint256), so the owner can hand the token over'
  for: [what, notes]
- id: real-tx
  tx: '0x2c8a324b0b96c998ec2567e5087941258a09351a59860abf1a6a7f4f7b40ef4e'
  to: '0x3f214f938e4e02c3823b852ab0f275f6c7352ec8'
  ok: true
  says: 'the takeover replayed below, in block 5,030,634'
  for: [evidence-2, notes]
- id: now-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b733565b5c744847be28a2c7c2c4687efb067ce4be431611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f00000038000000000000000000000000000000000000000000000000000000006020526000600060246000670587bac6e447a86b733f214f938e4e02c3823b852ab0f275f6c7352ec85af161200052611fe051733565b5c744847be28a2c7c2c4687efb067ce4be43103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000051678a28018f71a'
  says: 'at the block a purchase of token 56 that pays 0.398492 ETH succeeds and pays the current holder 0.366613 ETH'
  for: [what, evidence-1, justification, action]
- id: now-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b733565b5c744847be28a2c7c2c4687efb067ce4be431611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f00000038000000000000000000000000000000000000000000000000000000006020526000600060246000670587bac6e447a86b733f214f938e4e02c3823b852ab0f275f6c7352ec85af161200052611fe051733565b5c744847be28a2c7c2c4687efb067ce4be43103612020526040612000f3'
    '0x3565b5c744847be28a2c7c2c4687efb067ce4be4':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at the current holder that needs more than 2,300 gas: the call fails and nobody takes over'
  for: [what, evidence-1, justification, action]
- id: replay-plain
  call: '0x3565b5c744847be28a2c7c2c4687efb067ce4be4'
  data: '0x00000000'
  from: '0x3565b5c744847be28a2c7c2c4687efb067ce4be4'
  at: 5030633
  override:
    '0x3565b5c744847be28a2c7c2c4687efb067ce4be4':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73ef764bac8a438e7e498c2e5fccf0f174c3e3f8db31611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f0000003800000000000000000000000000000000000000000000000000000000602052600060006024600067043d64876abf7897733f214f938e4e02c3823b852ab0f275f6c7352ec85af161200052611fe05173ef764bac8a438e7e498c2e5fccf0f174c3e3f8db3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000003e68fafc89bac61'
  says: 'the real takeover of block 5,030,634, sent again on the state before it, succeeds and pays the previous holder 0.28107 ETH'
  for: [evidence-2, notes]
- id: replay-coded
  call: '0x3565b5c744847be28a2c7c2c4687efb067ce4be4'
  data: '0x00000000'
  from: '0x3565b5c744847be28a2c7c2c4687efb067ce4be4'
  at: 5030633
  override:
    '0x3565b5c744847be28a2c7c2c4687efb067ce4be4':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73ef764bac8a438e7e498c2e5fccf0f174c3e3f8db31611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f0000003800000000000000000000000000000000000000000000000000000000602052600060006024600067043d64876abf7897733f214f938e4e02c3823b852ab0f275f6c7352ec85af161200052611fe05173ef764bac8a438e7e498c2e5fccf0f174c3e3f8db3103612020526040612000f3'
    '0xef764bac8a438e7e498c2e5fccf0f174c3e3f8db':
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
  claims: "b31fc57cd856b2a96142b22cf4034f421217ce7ebb0a9c13193dd2ef8604dcda"
related: []
---

## What happens

EtherNumbers sells number tokens whose price rises with each sale. Buying one sends its owner 92% of the price with transfer. Once that owner's account has code that can't take the 2,300-gas stipend, every purchase of that token reverts unless the owner hands it over first.

## Evidence

- [purchase](https://etherscan.io/address/0x3f214f938e4e02c3823b852ab0f275f6c7352ec8#code) moves the token to the buyer and pays the old owner with transfer; a refused payment reverts the purchase.
- [Token 56](https://etherscan.io/address/0x3f214f938e4e02c3823b852ab0f275f6c7352ec8#code) is for sale at the block: a 0.398492 ETH purchase pays 0x3565b5c7, and fails once that account has code needing more than 2,300 gas.

## Reviewer notes

### Mechanism

purchase(56) reads the token's owner and price, requires a payment of at least the price, raises the price, moves the token to the caller (line 227), then sends the old owner its share of the price with transfer (line 231) and returns any excess. A refused transfer reverts the whole purchase, the buyer's payment included, so nothing is lost; the next buyers are shut out. The owner can hand the token to another account with transfer before its own account takes code. No upgrade path.

At the block: the owner of token 56, 0x3565b5c7, has no code; the token costs 0.398492 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as read-only calls through a stand-in contract that sends the takeover with its price and reports whether it succeeded and what the previous holder gained: at the block, and the real takeover of block 5,030,634 on the state before it. Each succeeds and pays the previous holder, and fails once that account has code that writes storage (over 2,300 gas).
- Ruled out: a credit the holder withdraws later: the payment is a direct transfer.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-24: #4929: filed as a candidate under PQ-42 from a scan of 2,300-gas pushes to the sender of a contract's previous pushing transaction.
- 2026-12-24: confirmed by a second reader (#5053), who sent the takeover again from a plain account at the block, with and without code at the holder.
- 2026-12-24: #5097: at 26,690,000, 1 account holds the position, 0x3565b5c744847be28a2c7c2c4687efb067ce4be4; none has code at 26,699,774.
