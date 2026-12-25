---
id: mostexclusivecryptosite-a6b1728c-previous-holder-payment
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
  address: "0xa6b1728c29eb4300e306b63f5c7ec2edfc2ef7c5"
  name: "MostExclusiveCryptoSite"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa6b1728c29eb4300e306b63f5c7ec2edfc2ef7c5#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x047f606fd5b2baa5f5c6c4ab8958e45cb6b054b7"
value:
  usd: 74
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
  selector: '0xa6b1728c29eb4300e306b63f5c7ec2edfc2ef7c5'
  fn: purchase(uint256)
  says: 'the code has purchase(uint256)'
  for: [what, evidence-1]
- id: src-set
  source: '0xa6b1728c29eb4300e306b63f5c7ec2edfc2ef7c5'
  file: contracts/Most.sol
  line: 168
  has: '_transfer(oldOwner, newOwner, _tokenId);'
  says: 'purchase moves the token to the caller'
  for: [what, evidence-1, justification]
- id: src-pay
  source: '0xa6b1728c29eb4300e306b63f5c7ec2edfc2ef7c5'
  file: contracts/Most.sol
  line: 172
  has: 'oldOwner.transfer(payment);'
  says: 'then pays the old owner with transfer'
  for: [what, evidence-1, justification]
- id: payout
  source: '0xa6b1728c29eb4300e306b63f5c7ec2edfc2ef7c5'
  file: contracts/Most.sol
  line: 140
  has: 'function payout(address _to) public onlyOwner {'
  says: 'management withdraws what the contract holds'
  for: [whose, notes]
- id: holder
  call: '0xa6b1728c29eb4300e306b63f5c7ec2edfc2ef7c5'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  is: '0xdd1adddd05ef1ad8e906b7f535c0420f9c5c9055'
  says: 'the owner of token 0 at the block is 0xdd1adddd'
  for: [evidence-2, notes]
- id: price
  call: '0xa6b1728c29eb4300e306b63f5c7ec2edfc2ef7c5'
  fn: priceOf(uint256)(uint256)
  args:
  - 0
  is: 1024000000000000000
  says: 'token 0 costs 1.024 ETH'
  for: [evidence-2, notes]
- id: holder-code
  code: '0xdd1adddd05ef1ad8e906b7f535c0420f9c5c9055'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: handover
  selector: '0xa6b1728c29eb4300e306b63f5c7ec2edfc2ef7c5'
  fn: transfer(address,uint256)
  says: 'the code has transfer(address,uint256), so the owner can hand the token over'
  for: [what, notes]
- id: real-tx
  tx: '0xee8c6a16f90e229704e6459f9526c94e93557414eb83083a27e88a78cbc8502b'
  to: '0xa6b1728c29eb4300e306b63f5c7ec2edfc2ef7c5'
  ok: true
  says: 'the takeover replayed below, in block 18,576,265'
  for: [evidence-2, notes]
- id: now-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73dd1adddd05ef1ad8e906b7f535c0420f9c5c905531611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f00000000000000000000000000000000000000000000000000000000000000006020526000600060246000670e35fa931a00000073a6b1728c29eb4300e306b63f5c7ec2edfc2ef7c55af161200052611fe05173dd1adddd05ef1ad8e906b7f535c0420f9c5c90553103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000d80147225800000'
  says: 'at the block a purchase of token 0 that pays 1.024 ETH succeeds and pays the current holder 0.9728 ETH'
  for: [what, evidence-1, justification, action]
- id: now-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73dd1adddd05ef1ad8e906b7f535c0420f9c5c905531611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f00000000000000000000000000000000000000000000000000000000000000006020526000600060246000670e35fa931a00000073a6b1728c29eb4300e306b63f5c7ec2edfc2ef7c55af161200052611fe05173dd1adddd05ef1ad8e906b7f535c0420f9c5c90553103612020526040612000f3'
    '0xdd1adddd05ef1ad8e906b7f535c0420f9c5c9055':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at the current holder that needs more than 2,300 gas: the call fails and nobody takes over'
  for: [what, evidence-1, justification, action]
- id: replay-plain
  call: '0xdd1adddd05ef1ad8e906b7f535c0420f9c5c9055'
  data: '0x00000000'
  from: '0xdd1adddd05ef1ad8e906b7f535c0420f9c5c9055'
  at: 18576264
  override:
    '0xdd1adddd05ef1ad8e906b7f535c0420f9c5c9055':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73667f2824c528587612fd4f5bfc40189263244b8631611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f0000000000000000000000000000000000000000000000000000000000000000602052600060006024600067071afd498d00000073a6b1728c29eb4300e306b63f5c7ec2edfc2ef7c55af161200052611fe05173667f2824c528587612fd4f5bfc40189263244b863103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000006c00a3912c00000'
  says: 'the real takeover of block 18,576,265, sent again on the state before it, succeeds and pays the previous holder 0.4864 ETH'
  for: [evidence-2, notes]
- id: replay-coded
  call: '0xdd1adddd05ef1ad8e906b7f535c0420f9c5c9055'
  data: '0x00000000'
  from: '0xdd1adddd05ef1ad8e906b7f535c0420f9c5c9055'
  at: 18576264
  override:
    '0xdd1adddd05ef1ad8e906b7f535c0420f9c5c9055':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73667f2824c528587612fd4f5bfc40189263244b8631611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f0000000000000000000000000000000000000000000000000000000000000000602052600060006024600067071afd498d00000073a6b1728c29eb4300e306b63f5c7ec2edfc2ef7c55af161200052611fe05173667f2824c528587612fd4f5bfc40189263244b863103612020526040612000f3'
    '0x667f2824c528587612fd4f5bfc40189263244b86':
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
  claims: "7d989a115d8ab3b74c276a336154eeee8dd8392aa10d0f04bec1a04bf5b87d24"
related: []
---

## What happens

MostExclusiveCryptoSite sells tokens whose price rises with each sale. Buying one sends its owner 95% of the price with transfer. Once that owner's account has code that can't take the 2,300-gas stipend, every purchase of that token reverts unless the owner hands it over first.

## Evidence

- [purchase](https://etherscan.io/address/0xa6b1728c29eb4300e306b63f5c7ec2edfc2ef7c5#code) moves the token to the buyer and pays the old owner with transfer; a refused payment reverts the purchase.
- [Token 0](https://etherscan.io/address/0xa6b1728c29eb4300e306b63f5c7ec2edfc2ef7c5#code) is for sale at the block: a 1.024 ETH purchase pays 0xdd1adddd, and fails once that account has code needing more than 2,300 gas.

## Reviewer notes

### Mechanism

purchase(0) reads the token's owner and price, requires a payment of at least the price, raises the price, moves the token to the caller (line 168), then sends the old owner its share of the price with transfer (line 172) and returns any excess. A refused transfer reverts the whole purchase, the buyer's payment included, so nothing is lost; the next buyers are shut out. The owner can hand the token to another account with transfer before its own account takes code. No upgrade path.

At the block: the owner of token 0, 0xdd1adddd, has no code; the token costs 1.024 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as read-only calls through a stand-in contract that sends the takeover with its price and reports whether it succeeded and what the previous holder gained: at the block, and the real takeover of block 18,576,265 on the state before it. Each succeeds and pays the previous holder, and fails once that account has code that writes storage (over 2,300 gas).
- Ruled out: a credit the holder withdraws later: the payment is a direct transfer.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-24: #4929: filed as a candidate under PQ-42 from a scan of 2,300-gas pushes to the sender of a contract's previous pushing transaction.
- 2026-12-24: confirmed by a second reader (#5053), who sent the takeover again from a plain account at the block, with and without code at the holder.
- 2026-12-24: #5097: at 26,690,000, 1 account holds the position, 0xdd1adddd05ef1ad8e906b7f535c0420f9c5c9055; none has code at 26,699,774.
