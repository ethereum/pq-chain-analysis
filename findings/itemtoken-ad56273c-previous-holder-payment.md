---
id: itemtoken-ad56273c-previous-holder-payment
format: 2
title: "Nobody can buy an item once its owner's account refuses ETH transfers"
status: confirmed
severity: INFORMATIONAL
justification: 'A purchase pays the item''s owner by transfer; once that account refuses it, nobody can buy that item.'
category: migration-notice
pattern: PQ-42
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xad56273c8268972341aaa9e2d999e4d0a00ec0f9"
  name: "ItemToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xad56273c8268972341aaa9e2d999e4d0a00ec0f9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 45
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
  selector: '0xad56273c8268972341aaa9e2d999e4d0a00ec0f9'
  fn: buy(uint256)
  says: 'the code has buy(uint256)'
  for: [what, evidence-1]
- id: src-eoa
  source: '0xad56273c8268972341aaa9e2d999e4d0a00ec0f9'
  file: ItemToken.sol
  line: 204
  has: 'require(!isContract(msg.sender));'
  says: 'buy refuses a caller with code, not a holder that takes code later'
  for: [notes]
- id: src-set
  source: '0xad56273c8268972341aaa9e2d999e4d0a00ec0f9'
  file: ItemToken.sol
  line: 212
  has: '_transfer(oldOwner, newOwner, _itemId);'
  says: 'buy moves the item to the caller'
  for: [what, evidence-1, justification]
- id: src-pay
  source: '0xad56273c8268972341aaa9e2d999e4d0a00ec0f9'
  file: ItemToken.sol
  line: 223
  has: 'oldOwner.transfer(price.sub(devCut));'
  says: 'then pays the old owner with transfer'
  for: [what, evidence-1, justification]
- id: payout
  source: '0xad56273c8268972341aaa9e2d999e4d0a00ec0f9'
  file: ItemToken.sol
  line: 118
  has: 'function withdrawAll () onlyOwner() public {'
  says: 'the owner withdraws the developer''s cut the contract holds'
  for: [whose, notes]
- id: holder
  call: '0xad56273c8268972341aaa9e2d999e4d0a00ec0f9'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x029ac28e51b64437a0b4d84b3f35c6ee708a9bfb'
  says: 'the owner of item 1 at the block is 0x029ac28e'
  for: [evidence-2, notes]
- id: price
  call: '0xad56273c8268972341aaa9e2d999e4d0a00ec0f9'
  fn: priceOf(uint256)(uint256)
  args:
  - 1
  is: 319821138250917537
  says: 'item 1 costs 0.319821138250917537 ETH'
  for: [evidence-2, notes]
- id: erc721
  call: '0xad56273c8268972341aaa9e2d999e4d0a00ec0f9'
  fn: implementsERC721()(bool)
  is: true
  says: 'transfers are enabled, so the owner can hand the item over'
  for: [what, notes]
- id: holder-code
  code: '0x029ac28e51b64437a0b4d84b3f35c6ee708a9bfb'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'that account delegates to 0x63c0c19a at the block'
  for: [notes]
- id: real-tx
  tx: '0x2e418c936f27fada572a1bf7e457b6f19713c27005a991d54f865315483e9484'
  to: '0xad56273c8268972341aaa9e2d999e4d0a00ec0f9'
  ok: true
  says: 'the takeover replayed below, in block 5,620,073'
  for: [evidence-2, notes]
- id: now-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73029ac28e51b64437a0b4d84b3f35c6ee708a9bfb31611fe0527f7fd96a094a0000000000000000000000000000000000000000000000000000006000527f006000527f0000000100000000000000000000000000000000000000000000006020527f000000000060205260006000602460003473ad56273c8268972341aaa9e2d9996040527fe4d0a00ec0f95af115606d57005b600080fd0000000000000000000000000000606052607260006704703ba1791b66a1f0151561200052611fe05173029ac28e51b64437a0b4d84b3f35c6ee708a9bfb3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000442c89b039f6cc4'
  says: 'at the block a purchase of item 1 that pays 0.319821 ETH succeeds and pays the current holder 0.307028 ETH'
  for: [what, evidence-1, justification, action]
- id: now-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73029ac28e51b64437a0b4d84b3f35c6ee708a9bfb31611fe0527f7fd96a094a0000000000000000000000000000000000000000000000000000006000527f006000527f0000000100000000000000000000000000000000000000000000006020527f000000000060205260006000602460003473ad56273c8268972341aaa9e2d9996040527fe4d0a00ec0f95af115606d57005b600080fd0000000000000000000000000000606052607260006704703ba1791b66a1f0151561200052611fe05173029ac28e51b64437a0b4d84b3f35c6ee708a9bfb3103612020526040612000f3'
    '0x029ac28e51b64437a0b4d84b3f35c6ee708a9bfb':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at the current holder that needs more than 2,300 gas: the call fails and nobody takes over'
  for: [what, evidence-1, justification, action]
- id: replay-plain
  call: '0x029ac28e51b64437a0b4d84b3f35c6ee708a9bfb'
  data: '0x00000000'
  from: '0x029ac28e51b64437a0b4d84b3f35c6ee708a9bfb'
  at: 5620072
  override:
    '0x029ac28e51b64437a0b4d84b3f35c6ee708a9bfb':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b7352868d1f18dd6e737d8a474dd66ec4d47cdfd20b31611fe0527f7fd96a094a0000000000000000000000000000000000000000000000000000006000527f006000527f0000000100000000000000000000000000000000000000000000006020527f000000000060205260006000602460003473ad56273c8268972341aaa9e2d9996040527fe4d0a00ec0f95af115606d57005b600080fd000000000000000000000000000060605260726000670327fce49a632129f0151561200052611fe0517352868d1f18dd6e737d8a474dd66ec4d47cdfd20b3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000307ab18e621b970'
  says: 'the real takeover of block 5,620,073, sent again on the state before it, succeeds and pays the previous holder 0.218331 ETH'
  for: [evidence-2, notes]
- id: replay-coded
  call: '0x029ac28e51b64437a0b4d84b3f35c6ee708a9bfb'
  data: '0x00000000'
  from: '0x029ac28e51b64437a0b4d84b3f35c6ee708a9bfb'
  at: 5620072
  override:
    '0x029ac28e51b64437a0b4d84b3f35c6ee708a9bfb':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b7352868d1f18dd6e737d8a474dd66ec4d47cdfd20b31611fe0527f7fd96a094a0000000000000000000000000000000000000000000000000000006000527f006000527f0000000100000000000000000000000000000000000000000000006020527f000000000060205260006000602460003473ad56273c8268972341aaa9e2d9996040527fe4d0a00ec0f95af115606d57005b600080fd000000000000000000000000000060605260726000670327fce49a632129f0151561200052611fe0517352868d1f18dd6e737d8a474dd66ec4d47cdfd20b3103612020526040612000f3'
    '0x52868d1f18dd6e737d8a474dd66ec4d47cdfd20b':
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
  claims: "42dafef8a17bf882b996e70da05e8531d94cd2755093a80f796d14daaaa0bdf2"
related: []
---

## What happens

ItemToken sells items whose price rises with each sale. Buying one pays its owner the price less a developer's cut, with transfer. Once that owner's account has code that can't take the 2,300-gas stipend, every purchase of that item reverts unless the owner hands it over first.

## Evidence

- [buy](https://etherscan.io/address/0xad56273c8268972341aaa9e2d999e4d0a00ec0f9#code) moves the item to the buyer and pays the old owner with transfer; a refused payment reverts the purchase.
- [Item 1](https://etherscan.io/address/0xad56273c8268972341aaa9e2d999e4d0a00ec0f9#code) is for sale at the block: a 0.3198 ETH purchase pays 0x029ac28e, and fails once that account has code needing more than 2,300 gas.

## Reviewer notes

### Mechanism

buy(itemId) requires a price, an owner, enough ETH, a different caller and a caller without code (line 204), moves the item to the caller (line 212), raises the price, and sends the old owner the price less the developer's cut with transfer (line 223), then returns any excess. A refused transfer reverts the purchase, its payment included; the next buyers of that item are shut out. The caller check looks only at the buyer: a holder whose account takes code after buying still blocks its item. ERC-721 transfers are enabled, so the holder can hand the item over before migrating. No upgrade path. The checks send the purchase from the constructor of a contract the stand-in creates, which has no code yet.

At the block: the owner of item 1, 0x029ac28e, already delegates its account to 0x63c0c19a, and a purchase still pays it, so that code takes the stipend; the item costs 0.3198 ETH. A later delegation to code that refuses the stipend blocks the item.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as read-only calls through a stand-in contract that sends the takeover with its price and reports whether it succeeded and what the previous holder gained: at the block, and the real takeover of block 5,620,073 on the state before it. Each succeeds and pays the previous holder, and fails once that account has code that writes storage (over 2,300 gas).
- Ruled out: a credit the holder withdraws later: the payment is a direct transfer.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-24: #4929: filed as a candidate under PQ-42 from a scan of 2,300-gas pushes to the sender of a contract's previous pushing transaction.
- 2026-12-24: confirmed by a second reader (#5053), who sent the takeover again from a plain account at the block, with and without code at the holder.
- 2026-12-24: #5097: at 26,690,000, 1 account holds the position, 0x029ac28e51b64437a0b4d84b3f35c6ee708a9bfb; at 26,699,774, it has an EIP-7702 delegation.
