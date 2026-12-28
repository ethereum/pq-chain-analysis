---
id: paytowin-b5f7504b-previous-holder-payment
format: 2
title: "The round's pot is stuck if the leading whale's account refuses ETH transfers"
status: confirmed
severity: INFORMATIONAL
justification: "The pot is paid only by transfer to the whale; if its account refuses it, neither a claim nor a new bid passes."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e"
  name: "PaytoWin"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e#code
  proxy_of:
  copies: 3
  family: "0x5d3881936cb19d550762f3aa0c16cf943850151a778af0fe24c5be0d2e745bee"
  upgradeable: "no"
  admin: "0xa71a51a4863a2f9c2a83a9feb284595020cc80a7"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Let the whale withdraw a credited pot, in a new deployment; until then a whale keeps an account that takes a plain transfer."
evidence_level: source
checks:
- id: entry
  selector: '0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e'
  fn: Buy()
  says: 'the code has Buy()'
  for: [what, evidence-1]
- id: src-pay
  source: '0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e'
  file: PaytoWin.sol
  line: 43
  has: 'if (whale != address(0)) whale.transfer(lastbuy / 2);'
  says: 'Buy refunds half the last buy to the biggest whale with transfer'
  for: [what, evidence-1, justification]
- id: src-set
  source: '0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e'
  file: PaytoWin.sol
  line: 44
  has: 'biggestWhale = msg.sender;'
  says: 'then makes the caller the biggest whale'
  for: [what, evidence-1, justification]
- id: src-claim
  source: '0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e'
  file: PaytoWin.sol
  line: 27
  has: 'biggestWhale = address(0);'
  says: 'a claim ends the round and clears the whale, so the next Buy starts a new one'
  for: [what, notes]
- id: holder
  call: '0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e'
  fn: biggestWhale()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'no whale holds the round at the block'
  for: [evidence-2, notes]
- id: price
  call: '0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e'
  fn: lastbuy()(uint256)
  is: 0
  says: 'the last buy is cleared at the block'
  for: [evidence-2, notes]
- id: real-tx
  tx: '0x1d9812a7d675c831b73f0b77bfd33914c8a1a6845599114558dbadbdfd2187d4'
  to: '0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e'
  ok: true
  says: 'the takeover replayed below, in block 10,644,773'
  for: [evidence-2, notes]
- id: now-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73111111111111111111111111111111111111111131611fe0527f974c86b500000000000000000000000000000000000000000000000000000000600052600060006004600066470de4df82000073b5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e5af161200052611fe0517311111111111111111111111111111111111111113103612020526040612000f3'
    '0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000000000000000000000000000002386f26fc10000'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000001111111111111111111111111111111111111111'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000011c37937e08000'
  says: 'with a 0.01 ETH buy-in by a stand-in whale in storage, a 0.02 ETH Buy succeeds and refunds that whale 0.005 ETH'
  for: [what, evidence-1, justification, action]
- id: now-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73111111111111111111111111111111111111111131611fe0527f974c86b500000000000000000000000000000000000000000000000000000000600052600060006004600066470de4df82000073b5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e5af161200052611fe0517311111111111111111111111111111111111111113103612020526040612000f3'
    '0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000000000000000000000000000002386f26fc10000'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000001111111111111111111111111111111111111111'
    '0x1111111111111111111111111111111111111111':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at the current holder that needs more than 2,300 gas: the call fails and nobody takes over'
  for: [what, evidence-1, justification, action]
- id: replay-plain
  call: '0xa71a51a4863a2f9c2a83a9feb284595020cc80a7'
  data: '0x00000000'
  from: '0xa71a51a4863a2f9c2a83a9feb284595020cc80a7'
  at: 10644772
  override:
    '0xa71a51a4863a2f9c2a83a9feb284595020cc80a7':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b736e1c24586d0dfeb608e0442a8a1ce772afec03a631611fe0527f4e71d92d000000000000000000000000000000000000000000000000000000006000526000600060046000600073b5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e5af161200052611fe051736e1c24586d0dfeb608e0442a8a1ce772afec03a63103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000001d68bd84290f000'
  says: 'the real takeover of block 10,644,773, sent again on the state before it, succeeds and pays the previous holder 0.132447 ETH'
  for: [evidence-2, notes]
- id: replay-coded
  call: '0xa71a51a4863a2f9c2a83a9feb284595020cc80a7'
  data: '0x00000000'
  from: '0xa71a51a4863a2f9c2a83a9feb284595020cc80a7'
  at: 10644772
  override:
    '0xa71a51a4863a2f9c2a83a9feb284595020cc80a7':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b736e1c24586d0dfeb608e0442a8a1ce772afec03a631611fe0527f4e71d92d000000000000000000000000000000000000000000000000000000006000526000600060046000600073b5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e5af161200052611fe051736e1c24586d0dfeb608e0442a8a1ce772afec03a63103612020526040612000f3'
    '0x6e1c24586d0dfeb608e0442a8a1ce772afec03a6':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same takeover with code at the previous holder that needs more than 2,300 gas fails'
  for: [evidence-2, notes]
- id: src-pot
  source: '0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e'
  file: PaytoWin.sol
  line: 30
  has: 'whale.transfer(pot);'
  says: 'a claim pays the pot to the whale with transfer; no other line pays it'
  for: [what, justification, whose]
- id: claim-plain
  call: '0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e'
  fn: claim()()
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000000000000000000000000000002386f26fc10000'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000001111111111111111111111111111111111111111'
  is: '0x'
  says: 'with a stand-in whale in storage, a claim by a stranger passes'
  for: [what, justification, action, whose]
- id: claim-coded
  call: '0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e'
  fn: claim()()
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000000000000000000000000000002386f26fc10000'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000001111111111111111111111111111111111111111'
    '0x1111111111111111111111111111111111111111':
      code: '0x60005460005560006000f3'
  reverts: true
  says: 'the same claim reverts once the whale has code that needs more than 2,300 gas'
  for: [what, justification, action, whose]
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
  note: "tools/verify_card.py, another model, from --prepare: Buy and claim both pay the stored whale with transfer, so code that refuses it blocks bids and the pot (claim-coded); no round is open at the block; PQ-40 because the pot is owed to that account"
  claims: "6712a5919f3a60c912b6bf2b95bf8c47c2fe4e2a2ed552987597941a58803e25"
related: []
---

## What happens

PaytoWin runs rounds: the last bidder after a quiet day takes the pot. A bid refunds the current whale and a claim pays it the pot, both with transfer. Once that whale's account has code that can't take the 2,300-gas stipend, both revert and the pot stays stuck. No round is open today.

## Evidence

- [Buy](https://etherscan.io/address/0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e#code) refunds half the last bid to the stored whale with transfer, then makes the caller the whale; a refused refund reverts the bid.
- [The game](https://etherscan.io/address/0xb5f7504bc2464cd9a7adfd72ee8fd4a00a3c7b2e#code) has no whale at the block and starts a new round on the next bid; with a whale in storage, a bid pays it and fails once it has code needing more than 2,300 gas.

## Reviewer notes

### Mechanism

Buy() requires more than lastbuy, sends lastbuy/2 to biggestWhale with transfer when one is set (line 43), makes the caller the whale (line 44) and stores the bid. A refused refund reverts the bid, its payment included; the next bidders are shut out, and claim, which anyone may call after a quiet day, reverts as well, because it pays the pot to the same account with transfer (line 30): the pot stays until that account's code changes. At the block the last round is claimed (line 27 clears the whale), so the first bid of a new round pays nobody, and from the second bid on the shape applies. The checks put a stand-in whale and a 0.01 ETH last bid in storage. No owner path changes it; no upgrade path.

At the block: no whale holds the round; the checks give it a stand-in whale with a 0.01 ETH last bid in storage.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as read-only calls through a stand-in contract that sends the takeover with its price and reports whether it succeeded and what the previous holder gained: at the block, and the real takeover of block 10,644,773 on the state before it. Each succeeds and pays the previous holder, and fails once that account has code that writes storage (over 2,300 gas).
- Ruled out: a credit the holder withdraws later: the payment is a direct transfer.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-24: #4929: filed as a candidate under PQ-42 from a scan of 2,300-gas pushes to the sender of a contract's previous pushing transaction.
- 2026-12-24: moved from PQ-42 to PQ-40 and confirmed by a second reader (#5053): the claim pays the same account with transfer, so the pot is stuck too.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
- 2026-12-26: #5638: at block 26,714,000 no whale is stored and the contract holds nothing: nobody has a stake.
