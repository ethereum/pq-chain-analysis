---
id: itemselling-c03dbb04-stipend-locked-payout
format: 2
title: 'One item owner''s code stops every sale in the ItemSelling game'
status: candidate
severity: INFORMATIONAL
justification: 'After 300 sales, each sale pays all item owners by transfer; one coded owner makes every sale revert.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc03dbb04e6e726d88e29cb161f342b2846c4b80c"
  name: "ItemSelling"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc03dbb04e6e726d88e29cb161f342b2846c4b80c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Raise the dividend threshold with the owner''s setter or pay with call; item owners should sell before taking code.'
evidence_level: source
checks:
- id: record
  source: '0xc03dbb04e6e726d88e29cb161f342b2846c4b80c'
  file: ItemSelling.sol
  line: 229
  has: 'playerList.push(_playerId) -1;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xc03dbb04e6e726d88e29cb161f342b2846c4b80c'
  file: ItemSelling.sol
  line: 432
  has: 'playerList[i].transfer(userDividens);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc03dbb04e6e726d88e29cb161f342b2846c4b80c']
  is: 0
  says: 'the contract holds 0 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

In this game players buy items from each other, and once 300 sales have been counted, the next sale shares dividends among all item owners with transfer. If one owner's account has code that can't take the 2,300-gas stipend, that sale reverts, and so does every later one.

## Evidence

- [handleDividends](https://etherscan.io/address/0xc03dbb04e6e726d88e29cb161f342b2846c4b80c#code) runs inside each purchase and, when due, pays every stored item owner with transfer in one loop.
- [A purchase](https://etherscan.io/address/0xc03dbb04e6e726d88e29cb161f342b2846c4b80c#code) also pays the item's previous owner with transfer. The contract holds 0 ETH and was last used in block 26,226,762.

## Reviewer notes

### Mechanism

createPlayerIfNeeded stores each buyer in playerList. buy pays the previous owner, then calls handleDividends, which does nothing until dividendTransactionCount reaches DIVIDEND_TRANSACTION_NUMBER (300 at deployment) and then pays each owner of items its share (line 432). A refusal reverts the purchase, so the count never resets and every later purchase reverts as well. A coded account can't buy (isContract), but one that takes code after buying stays in the list. It can take itself out by selling its items back with buyback only while it has no code.

The owner's path: a setter for the threshold (line 389) puts the payout off; nothing obliges the owner to use it.

At the block: balance 0 ETH. How many sales are counted toward the next payout isn't public.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Not executed: the payout was read in the source, not run.
- Ruled out: a claim by an item owner: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes in the 90 days to the block and hold less than 0.1 ETH.
