---
id: rich-257abb83-previous-holder-payment
format: 2
title: "Nobody can take the title once its holder's account refuses ETH transfers"
status: confirmed
severity: INFORMATIONAL
justification: 'Each takeover pays the holder by transfer; once that account refuses it, nobody can take the title.'
category: migration-notice
pattern: PQ-42
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x257abb8348725d4cf790953fa5a762779174d837"
  name: "Rich"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x257abb8348725d4cf790953fa5a762779174d837#code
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
action: 'Credit the previous holder for a later withdrawal in a new deployment; this one can''t change how it pays.'
evidence_level: source
checks:
- id: entry
  selector: '0x257abb8348725d4cf790953fa5a762779174d837'
  fn: takeOwnership(string)
  says: 'the code has takeOwnership(string)'
  for: [what, evidence-1]
- id: src-guard
  source: '0x257abb8348725d4cf790953fa5a762779174d837'
  file: Rich.sol
  line: 26
  has: 'require(msg.sender != currentOwner'
  says: 'the holder can''t take the title again'
  for: [notes]
- id: src-pay
  source: '0x257abb8348725d4cf790953fa5a762779174d837'
  file: Rich.sol
  line: 28
  has: 'currentOwner.transfer(msg.value);'
  says: 'takeOwnership pays the whole price to the current holder with transfer'
  for: [what, evidence-1, justification]
- id: src-set
  source: '0x257abb8348725d4cf790953fa5a762779174d837'
  file: Rich.sol
  line: 30
  has: 'currentOwner = msg.sender;'
  says: 'then makes the caller the holder'
  for: [what, evidence-1, justification]
- id: holder
  call: '0x257abb8348725d4cf790953fa5a762779174d837'
  fn: currentOwner()(address)
  is: '0x84a3f317d8069b3887c11a757635c20d1460149f'
  says: 'the holder at the block is 0x84a3f317'
  for: [evidence-2, notes]
- id: price
  call: '0x257abb8348725d4cf790953fa5a762779174d837'
  fn: cost()(uint256)
  is: 11390625000000000
  says: 'taking the title costs 0.011390625 ETH'
  for: [evidence-2, notes]
- id: holder-code
  code: '0x84a3f317d8069b3887c11a757635c20d1460149f'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: real-tx
  tx: '0xdbb559d4029b2ee470b86ba847b7f0044c8725f07e4c59e1de08faa160b82e24'
  to: '0x257abb8348725d4cf790953fa5a762779174d837'
  ok: true
  says: 'the takeover replayed below, in block 11,993,318'
  for: [evidence-2, notes]
- id: now-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b7384a3f317d8069b3887c11a757635c20d1460149f31611fe0527f8945b1fc000000000000000000000000000000000000000000000000000000006000527f00000020000000000000000000000000000000000000000000000000000000006020527f00000004746573740000000000000000000000000000000000000000000000006040527f00000000000000000000000000000000000000000000000000000000000000006060526000600060646000662877b68ce50a0073257abb8348725d4cf790953fa5a762779174d8375af161200052611fe0517384a3f317d8069b3887c11a757635c20d1460149f3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002877b68ce50a00'
  says: 'at the block a takeover that pays 0.0113906 ETH succeeds and pays the current holder 0.0113906 ETH'
  for: [what, evidence-1, justification, action]
- id: now-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b7384a3f317d8069b3887c11a757635c20d1460149f31611fe0527f8945b1fc000000000000000000000000000000000000000000000000000000006000527f00000020000000000000000000000000000000000000000000000000000000006020527f00000004746573740000000000000000000000000000000000000000000000006040527f00000000000000000000000000000000000000000000000000000000000000006060526000600060646000662877b68ce50a0073257abb8348725d4cf790953fa5a762779174d8375af161200052611fe0517384a3f317d8069b3887c11a757635c20d1460149f3103612020526040612000f3'
    '0x84a3f317d8069b3887c11a757635c20d1460149f':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at the current holder that needs more than 2,300 gas: the call fails and nobody takes over'
  for: [what, evidence-1, justification, action]
- id: replay-plain
  call: '0x84a3f317d8069b3887c11a757635c20d1460149f'
  data: '0x00000000'
  from: '0x84a3f317d8069b3887c11a757635c20d1460149f'
  at: 11993317
  override:
    '0x84a3f317d8069b3887c11a757635c20d1460149f':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b730951df14fe6cf17b0c716826a3af7bd1bcf7f46031611fe0527f8945b1fc000000000000000000000000000000000000000000000000000000006000527f00000020000000000000000000000000000000000000000000000000000000006020527f0000000f4265726e6172642041726e61756c74000000000000000000000000006040527f00000000000000000000000000000000000000000000000000000000000000006060526000600060646000661afa79b3435c0073257abb8348725d4cf790953fa5a762779174d8375af161200052611fe051730951df14fe6cf17b0c716826a3af7bd1bcf7f4603103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000001afa79b3435c00'
  says: 'the real takeover of block 11,993,318, sent again on the state before it, succeeds and pays the previous holder 0.00759375 ETH'
  for: [evidence-2, notes]
- id: replay-coded
  call: '0x84a3f317d8069b3887c11a757635c20d1460149f'
  data: '0x00000000'
  from: '0x84a3f317d8069b3887c11a757635c20d1460149f'
  at: 11993317
  override:
    '0x84a3f317d8069b3887c11a757635c20d1460149f':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b730951df14fe6cf17b0c716826a3af7bd1bcf7f46031611fe0527f8945b1fc000000000000000000000000000000000000000000000000000000006000527f00000020000000000000000000000000000000000000000000000000000000006020527f0000000f4265726e6172642041726e61756c74000000000000000000000000006040527f00000000000000000000000000000000000000000000000000000000000000006060526000600060646000661afa79b3435c0073257abb8348725d4cf790953fa5a762779174d8375af161200052611fe051730951df14fe6cf17b0c716826a3af7bd1bcf7f4603103612020526040612000f3'
    '0x0951df14fe6cf17b0c716826a3af7bd1bcf7f460':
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
  claims: "bdf391f444e6571de4e47b4dd8dfe12bd5118ae8a3b8afc96ad5102cc93cb0ca"
related: []
---

## What happens

Rich sells the title of richest, at a price that rises by half each time. Taking it pays the whole price to the current holder with transfer. Once that holder's account has code that can't take the 2,300-gas stipend, every takeover reverts and the title stays with it.

## Evidence

- [takeOwnership](https://etherscan.io/address/0x257abb8348725d4cf790953fa5a762779174d837#code) pays the stored holder with transfer, then makes the caller the holder; a refused payment reverts the takeover.
- [The title](https://etherscan.io/address/0x257abb8348725d4cf790953fa5a762779174d837#code) is open at the block: a 0.011390625 ETH takeover pays 0x84a3f317, and fails once that account has code needing more than 2,300 gas.

## Reviewer notes

### Mechanism

takeOwnership(name) requires exactly cost and a caller other than the holder (line 26), sends msg.value to currentOwner with transfer (line 28), stores the name, makes the caller the holder (line 30) and raises cost by half. A refused transfer reverts the whole call, the payment included; the next callers are shut out. The holder can't give the title up: line 26 stops it from calling, and only a takeover replaces it. No owner, no upgrade path.

At the block: the holder 0x84a3f317 has no code; the title costs 0.011390625 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as read-only calls through a stand-in contract that sends the takeover with its price and reports whether it succeeded and what the previous holder gained: at the block, and the real takeover of block 11,993,318 on the state before it. Each succeeds and pays the previous holder, and fails once that account has code that writes storage (over 2,300 gas).
- Ruled out: a credit the holder withdraws later: the payment is a direct transfer.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-24: #4929: filed as a candidate under PQ-42 from a scan of 2,300-gas pushes to the sender of a contract's previous pushing transaction.
- 2026-12-24: confirmed by a second reader (#5053), who sent the takeover again from a plain account at the block, with and without code at the holder.
- 2026-12-24: #5097: at 26,690,000, 1 account holds the position, 0x84a3f317d8069b3887c11a757635c20d1460149f; none has code at 26,699,774.
