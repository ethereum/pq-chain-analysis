---
id: snake-01dd8186-previous-holder-payment
format: 2
title: "Nobody can buy a segment once the operator's account refuses ETH transfers"
status: confirmed
severity: INFORMATIONAL
justification: "Each purchase pays the segment's owner and the operator by transfer; once either refuses it, the purchase reverts."
category: migration-notice
pattern: PQ-42
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x01dd8186b8f38dfa01ea2c044355ea95206a4481"
  name: "Snake"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x01dd8186b8f38dfa01ea2c044355ea95206a4481#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Credit the previous owner for a later withdrawal in a new deployment; this one can''t change how it pays.'
evidence_level: source
checks:
- id: entry
  selector: '0x01dd8186b8f38dfa01ea2c044355ea95206a4481'
  fn: buy(uint256)
  says: 'the code has buy(uint256)'
  for: [what, evidence-1]
- id: src-set
  source: '0x01dd8186b8f38dfa01ea2c044355ea95206a4481'
  file: Snake.sol
  line: 27
  has: 'owners[id] = msg.sender;'
  says: 'buy makes the caller the segment''s owner'
  for: [what, evidence-1, justification]
- id: src-pay
  source: '0x01dd8186b8f38dfa01ea2c044355ea95206a4481'
  file: Snake.sol
  line: 30
  has: 'owner.transfer(amount / 100 * 125);'
  says: 'and pays the old owner with transfer'
  for: [what, evidence-1, justification]
- id: src-op
  source: '0x01dd8186b8f38dfa01ea2c044355ea95206a4481'
  file: Snake.sol
  line: 37
  has: 'ownerAddress.transfer(this.balance);'
  says: 'then sends the rest to the operator with transfer'
  for: [notes]
- id: holder
  call: '0x01dd8186b8f38dfa01ea2c044355ea95206a4481'
  fn: getToken(uint256)(uint256,uint256,address)
  args:
  - 2
  is:
  - 50625000000000000
  - 1517330612
  - '0xc6a6b6eed43f120077736e0d6d394156de5fbba1'
  says: 'segment 2 costs 0.050625 ETH and its owner at the block is 0xc6a6b6ee'
  for: [evidence-2, notes]
- id: operator
  call: '0x01dd8186b8f38dfa01ea2c044355ea95206a4481'
  fn: ownerAddress()(address)
  is: '0xc6a6b6eed43f120077736e0d6d394156de5fbba1'
  says: 'the operator is the same account'
  for: [notes]
- id: holder-code
  code: '0xc6a6b6eed43f120077736e0d6d394156de5fbba1'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: real-tx
  tx: '0x34d107e62301e313982505a96b863b22ec01b238684bd04a38da975b5e871d39'
  to: '0x01dd8186b8f38dfa01ea2c044355ea95206a4481'
  ok: true
  says: 'the takeover replayed below, in block 5,000,707'
  for: [evidence-2, notes]
- id: now-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73c6a6b6eed43f120077736e0d6d394156de5fbba131611fe0527fd96a094a000000000000000000000000000000000000000000000000000000006000527f0000000200000000000000000000000000000000000000000000000000000000602052600060006024600066b3db2b55c110007301dd8186b8f38dfa01ea2c044355ea95206a44815af161200052611fe05173c6a6b6eed43f120077736e0d6d394156de5fbba13103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000b3db2b55c11000'
  says: 'at the block a purchase of token 2 that pays 0.050625 ETH succeeds and pays the current holder 0.050625 ETH'
  for: [what, evidence-1, justification, action]
- id: now-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73c6a6b6eed43f120077736e0d6d394156de5fbba131611fe0527fd96a094a000000000000000000000000000000000000000000000000000000006000527f0000000200000000000000000000000000000000000000000000000000000000602052600060006024600066b3db2b55c110007301dd8186b8f38dfa01ea2c044355ea95206a44815af161200052611fe05173c6a6b6eed43f120077736e0d6d394156de5fbba13103612020526040612000f3'
    '0xc6a6b6eed43f120077736e0d6d394156de5fbba1':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at the current holder that needs more than 2,300 gas: the call fails and nobody takes over'
  for: [what, evidence-1, justification, action]
- id: replay-plain
  call: '0xc6a6b6eed43f120077736e0d6d394156de5fbba1'
  data: '0x00000000'
  from: '0xc6a6b6eed43f120077736e0d6d394156de5fbba1'
  at: 5000706
  override:
    '0xc6a6b6eed43f120077736e0d6d394156de5fbba1':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b735bf567e7fcae2b3f1c404812c6f1b9f5d78bae7c31611fe0527fd96a094a000000000000000000000000000000000000000000000000000000006000527f000000020000000000000000000000000000000000000000000000000000000060205260006000602460006677e772392b60007301dd8186b8f38dfa01ea2c044355ea95206a44815af161200052611fe051735bf567e7fcae2b3f1c404812c6f1b9f5d78bae7c3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000063eb89da4ed000'
  says: 'the real takeover of block 5,000,707, sent again on the state before it, succeeds and pays the previous holder 0.028125 ETH'
  for: [evidence-2, notes]
- id: replay-coded
  call: '0xc6a6b6eed43f120077736e0d6d394156de5fbba1'
  data: '0x00000000'
  from: '0xc6a6b6eed43f120077736e0d6d394156de5fbba1'
  at: 5000706
  override:
    '0xc6a6b6eed43f120077736e0d6d394156de5fbba1':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b735bf567e7fcae2b3f1c404812c6f1b9f5d78bae7c31611fe0527fd96a094a000000000000000000000000000000000000000000000000000000006000527f000000020000000000000000000000000000000000000000000000000000000060205260006000602460006677e772392b60007301dd8186b8f38dfa01ea2c044355ea95206a44815af161200052611fe051735bf567e7fcae2b3f1c404812c6f1b9f5d78bae7c3103612020526040612000f3'
    '0x5bf567e7fcae2b3f1c404812c6f1b9f5d78bae7c':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same takeover with code at the previous holder that needs more than 2,300 gas fails'
  for: [evidence-2, notes]
- id: src-operator
  source: '0x01dd8186b8f38dfa01ea2c044355ea95206a4481'
  file: Snake.sol
  line: 37
  has: 'ownerAddress.transfer(this.balance);'
  says: 'every purchase ends by sending the rest to the operator with transfer'
  for: [what, justification]
- id: length
  call: '0x01dd8186b8f38dfa01ea2c044355ea95206a4481'
  fn: length()(uint256)
  is: 2
  says: 'the snake has segments 0 to 2'
  for: [what, notes]
- id: seg0
  call: '0x01dd8186b8f38dfa01ea2c044355ea95206a4481'
  data: '0xe4b50cb80000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000077e772392b6000000000000000000000000000000000000000000000000000000000005a709359000000000000000000000000c6a6b6eed43f120077736e0d6d394156de5fbba1'
  says: 'the operator owns segment 0'
  for: [what]
- id: seg1
  call: '0x01dd8186b8f38dfa01ea2c044355ea95206a4481'
  data: '0xe4b50cb80000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000077e772392b6000000000000000000000000000000000000000000000000000000000005a7097be000000000000000000000000c6a6b6eed43f120077736e0d6d394156de5fbba1'
  says: 'the operator owns segment 1'
  for: [what]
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
  note: "tools/verify_card.py, another model, from --prepare: every purchase pays the operator last (src-operator), who owns all three segments, so its code can stop each of them; re-sent for all three at the block"
  claims: "ca482164025c2c9ac143cf705ff64d3077def7de68136b1165087ca984c952e3"
related: []
---

## What happens

Snake sells segments of a snake. Buying one pays its owner and then the operator with transfer. The operator owns all three segments today. Once its account has code that can't take the 2,300-gas stipend, every purchase of any segment reverts until that code changes.

## Evidence

- [buy](https://etherscan.io/address/0x01dd8186b8f38dfa01ea2c044355ea95206a4481#code) makes the caller the owner and pays the old owner with transfer; a refused payment reverts the purchase.
- [Segment 2](https://etherscan.io/address/0x01dd8186b8f38dfa01ea2c044355ea95206a4481#code) is for sale at the block: a 0.050625 ETH purchase pays 0xc6a6b6ee, and fails once that account has code needing more than 2,300 gas.

## Reviewer notes

### Mechanism

buy(id) requires a valid segment and at least 150% of its stored amount, raises the price, makes the caller the owner (line 27), sends the old owner 125% of the amount with transfer (line 30), extends the snake on a buy of segment 0, and sends the rest of the balance to ownerAddress with transfer (line 37). A refused transfer reverts the purchase, its payment included; the next buyers are shut out. The owner of segment 2 at the block is ownerAddress itself, so if that account takes code that refuses the stipend, line 37 stops every purchase of every segment as well. No transfer function, no upgrade path.

At the block: the owner of segment 2, 0xc6a6b6ee, is also the operator and has no code; the segment costs 0.050625 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as read-only calls through a stand-in contract that sends the takeover with its price and reports whether it succeeded and what the previous holder gained: at the block, and the real takeover of block 5,000,707 on the state before it. Each succeeds and pays the previous holder, and fails once that account has code that writes storage (over 2,300 gas).
- Ruled out: a credit the holder withdraws later: the payment is a direct transfer.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-24: #4929: filed as a candidate under PQ-42 from a scan of 2,300-gas pushes to the sender of a contract's previous pushing transaction.
- 2026-12-24: confirmed by a second reader (#5053): the operator owns all three segments, so its account blocks every purchase, not one segment.
- 2026-12-24: #5097: at 26,690,000, 1 account holds the position, 0xc6a6b6eed43f120077736e0d6d394156de5fbba1; none has code at 26,699,774.
