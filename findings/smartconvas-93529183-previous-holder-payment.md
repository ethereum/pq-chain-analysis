---
id: smartconvas-93529183-previous-holder-payment
format: 2
title: "Nobody can repaint a pixel once its owner's account refuses ETH transfers"
status: confirmed
severity: INFORMATIONAL
justification: 'Each repaint pays the pixel''s owner by transfer; once that account refuses it, nobody can repaint that pixel.'
category: migration-notice
pattern: PQ-42
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x93529183037577356313723e5a46d318f5227334"
  name: "SmartConvas"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x93529183037577356313723e5a46d318f5227334#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf1a1602c90d8e510bc583eabb53667e3afae4b52"
value:
  usd: 8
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
  selector: '0x93529183037577356313723e5a46d318f5227334'
  fn: addPixelPayable(uint256,uint256,uint256,uint256,uint256)
  says: 'the code has addPixelPayable(uint256,uint256,uint256,uint256,uint256)'
  for: [what, evidence-1]
- id: src-pay
  source: '0x93529183037577356313723e5a46d318f5227334'
  file: SmartConvas.sol
  line: 100
  has: 'px.currentOwner.transfer(msg.value.mul(75).div(100));'
  says: 'painting a pixel pays its owner 75% with transfer'
  for: [what, evidence-1, justification]
- id: src-set
  source: '0x93529183037577356313723e5a46d318f5227334'
  file: SmartConvas.sol
  line: 103
  has: 'px.currentOwner = msg.sender;'
  says: 'then makes the caller its owner'
  for: [what, evidence-1, justification]
- id: withdraw
  source: '0x93529183037577356313723e5a46d318f5227334'
  file: SmartConvas.sol
  line: 127
  has: 'function withdraw() onlyOwner returns(bool) {'
  says: 'the owner withdraws what the canvas holds'
  for: [whose, notes]
- id: holder
  call: '0x93529183037577356313723e5a46d318f5227334'
  fn: getAddress(uint256,uint256)(address)
  args:
  - 515
  - 503
  is: '0xf1a1602c90d8e510bc583eabb53667e3afae4b52'
  says: 'the owner of pixel (515, 503) at the block is 0xf1a1602c'
  for: [evidence-2, notes]
- id: price
  call: '0x93529183037577356313723e5a46d318f5227334'
  fn: getCurrentPrice(uint256,uint256)(uint256)
  args:
  - 515
  - 503
  is: 4276480000000000
  says: 'that pixel costs 0.00427648 ETH'
  for: [evidence-2, notes]
- id: owner
  call: '0x93529183037577356313723e5a46d318f5227334'
  fn: owner()(address)
  is: '0xf1a1602c90d8e510bc583eabb53667e3afae4b52'
  says: 'the contract''s owner is the same account'
  for: [notes]
- id: holder-code
  code: '0xf1a1602c90d8e510bc583eabb53667e3afae4b52'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: real-tx
  tx: '0x655ed9e681d5b897806760c13c7ce1f1cbebf6107fdf43879c55db67e8a6bab7'
  to: '0x93529183037577356313723e5a46d318f5227334'
  ok: true
  says: 'the takeover replayed below, in block 5,813,122'
  for: [evidence-2, notes]
- id: now-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73f1a1602c90d8e510bc583eabb53667e3afae4b5231611fe0527f3101170b000000000000000000000000000000000000000000000000000000006000527f00000203000000000000000000000000000000000000000000000000000000006020527f000001f7000000000000000000000000000000000000000000000000000000006040527f000000ff000000000000000000000000000000000000000000000000000000006060527f00000026000000000000000000000000000000000000000000000000000000006080527f000000000000000000000000000000000000000000000000000000000000000060a0526000600060a46000660f316f974a00007393529183037577356313723e5a46d318f52273345af161200052611fe05173f1a1602c90d8e510bc583eabb53667e3afae4b523103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000b6513b1778000'
  says: 'at the block a repaint of pixel (515, 503) that pays 0.00427648 ETH succeeds and pays the current holder 0.00320736 ETH'
  for: [what, evidence-1, justification, action]
- id: now-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73f1a1602c90d8e510bc583eabb53667e3afae4b5231611fe0527f3101170b000000000000000000000000000000000000000000000000000000006000527f00000203000000000000000000000000000000000000000000000000000000006020527f000001f7000000000000000000000000000000000000000000000000000000006040527f000000ff000000000000000000000000000000000000000000000000000000006060527f00000026000000000000000000000000000000000000000000000000000000006080527f000000000000000000000000000000000000000000000000000000000000000060a0526000600060a46000660f316f974a00007393529183037577356313723e5a46d318f52273345af161200052611fe05173f1a1602c90d8e510bc583eabb53667e3afae4b523103612020526040612000f3'
    '0xf1a1602c90d8e510bc583eabb53667e3afae4b52':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at the current holder that needs more than 2,300 gas: the call fails and nobody takes over'
  for: [what, evidence-1, justification, action]
- id: replay-plain
  call: '0xf1a1602c90d8e510bc583eabb53667e3afae4b52'
  data: '0x00000000'
  from: '0xf1a1602c90d8e510bc583eabb53667e3afae4b52'
  at: 5813121
  override:
    '0xf1a1602c90d8e510bc583eabb53667e3afae4b52':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b7362e9e3e3fc4f573c92af94b5be40d272222758c231611fe0527f3101170b000000000000000000000000000000000000000000000000000000006000527f00000203000000000000000000000000000000000000000000000000000000006020527f000001f7000000000000000000000000000000000000000000000000000000006040527f000000ff000000000000000000000000000000000000000000000000000000006060527f00000026000000000000000000000000000000000000000000000000000000006080527f000000000000000000000000000000000000000000000000000000000000000060a0526000600060a46000660798b7cba500007393529183037577356313723e5a46d318f52273345af161200052611fe0517362e9e3e3fc4f573c92af94b5be40d272222758c23103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000005b289d8bbc000'
  says: 'the real takeover of block 5,813,122, sent again on the state before it, succeeds and pays the previous holder 0.00160368 ETH'
  for: [evidence-2, notes]
- id: replay-coded
  call: '0xf1a1602c90d8e510bc583eabb53667e3afae4b52'
  data: '0x00000000'
  from: '0xf1a1602c90d8e510bc583eabb53667e3afae4b52'
  at: 5813121
  override:
    '0xf1a1602c90d8e510bc583eabb53667e3afae4b52':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b7362e9e3e3fc4f573c92af94b5be40d272222758c231611fe0527f3101170b000000000000000000000000000000000000000000000000000000006000527f00000203000000000000000000000000000000000000000000000000000000006020527f000001f7000000000000000000000000000000000000000000000000000000006040527f000000ff000000000000000000000000000000000000000000000000000000006060527f00000026000000000000000000000000000000000000000000000000000000006080527f000000000000000000000000000000000000000000000000000000000000000060a0526000600060a46000660798b7cba500007393529183037577356313723e5a46d318f52273345af161200052611fe0517362e9e3e3fc4f573c92af94b5be40d272222758c23103612020526040612000f3'
    '0x62e9e3e3fc4f573c92af94b5be40d272222758c2':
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
  claims: "3d21708e6b12a4c9695cac1af881cc3c5dfddf8c8b2ebf122e82529d2e1aab93"
related: []
---

## What happens

SmartConvas sells the pixels of a canvas, at a price that doubles with each repaint. Repainting one pays its owner 75% of the payment with transfer. Once that owner's account has code that can't take the 2,300-gas stipend, every repaint of that pixel reverts and it stays with that owner.

## Evidence

- [addPixelPayable](https://etherscan.io/address/0x93529183037577356313723e5a46d318f5227334#code) pays the pixel's owner with transfer, then makes the caller its owner; a refused payment reverts the repaint.
- [Pixel (515, 503)](https://etherscan.io/address/0x93529183037577356313723e5a46d318f5227334#code) is for sale at the block: a 0.00427648 ETH repaint pays 0xf1a1602c, and fails once that account has code needing more than 2,300 gas.

## Reviewer notes

### Mechanism

addPixelPayable(x, y, r, g, b) reverts below the pixel's price, sets the colour, sends 75% of msg.value to the pixel's owner with transfer when it has one (line 100), makes the caller the owner (line 103) and doubles the price. A refused transfer reverts the repaint, its payment included; the next buyers of that pixel are shut out, other pixels stay open. The owner can't give a pixel up: only a repaint replaces it. The owner of pixel (515, 503) is the contract's owner, who also holds other pixels. No upgrade path.

At the block: the owner of pixel (515, 503), 0xf1a1602c, is the contract's owner and has no code; the pixel costs 0.00427648 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as read-only calls through a stand-in contract that sends the takeover with its price and reports whether it succeeded and what the previous holder gained: at the block, and the real takeover of block 5,813,122 on the state before it. Each succeeds and pays the previous holder, and fails once that account has code that writes storage (over 2,300 gas).
- Ruled out: a credit the holder withdraws later: the payment is a direct transfer.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-24: #4929: filed as a candidate under PQ-42 from a scan of 2,300-gas pushes to the sender of a contract's previous pushing transaction.
- 2026-12-24: confirmed by a second reader (#5053), who sent the takeover again from a plain account at the block, with and without code at the holder.
- 2026-12-24: #5097: at 26,690,000, 1 account holds the position, 0xf1a1602c90d8e510bc583eabb53667e3afae4b52; none has code at 26,699,774.
