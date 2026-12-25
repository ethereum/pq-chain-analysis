---
id: ethone-a327075a-stipend-locked-payout
format: 2
title: 'EthOne pays its earlier investors only by sends a new investor triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'A new investor''s deposit pays the upline by unchecked send; a coded investor''s share is dropped, with no other exit.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa327075af2a223a1c83a36ada1126afe7430f955"
  name: "EthOne"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa327075af2a223a1c83a36ada1126afe7430f955#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 194922
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep each tree position''s account free of code that can''t take 2,300 gas until its payout arrives; nobody can rescue it.'
evidence_level: source
checks:
- id: record
  source: '0xa327075af2a223a1c83a36ada1126afe7430f955'
  file: EthOne.sol
  line: 24
  has: 'myTree[numInvestorsMinusOne]=msg.sender;'
  says: 'each depositor of the minimum is stored as the next tree position'
  for: [what, evidence-1, whose]
- id: fill
  source: '0xa327075af2a223a1c83a36ada1126afe7430f955'
  file: EthOne.sol
  line: 32
  has: 'else if (numInvestorsMinusOne+1==myTree.length){'
  says: 'the deposit that fills the last slot of a level runs the payouts'
  for: [what, evidence-1, evidence-2]
- id: push-fixed
  source: '0xa327075af2a223a1c83a36ada1126afe7430f955'
  file: EthOne.sol
  line: 34
  has: 'myTree[i].send(5000000000000000000);'
  says: 'earlier positions are paid 5 ETH each by send, whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: debit
  source: '0xa327075af2a223a1c83a36ada1126afe7430f955'
  file: EthOne.sol
  line: 35
  has: 'treeBalance-=5000000000000000000;'
  says: 'the share is taken off treeBalance whether or not the send went through'
  for: [what, justification]
- id: push-level
  source: '0xa327075af2a223a1c83a36ada1126afe7430f955'
  file: EthOne.sol
  line: 40
  has: 'myTree[i].send(eachLevelGets/numInLevel-1);'
  says: 'the rest is split over all paid positions by send, unchecked too'
  for: [what, evidence-1, justification]
- id: investors
  storage: '0xa327075af2a223a1c83a36ada1126afe7430f955'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000067'
  says: 'numInvestorsMinusOne is 103: 104 positions are filled'
  for: [evidence-2, notes]
- id: length
  storage: '0xa327075af2a223a1c83a36ada1126afe7430f955'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000069'
  says: 'the tree has 105 slots, so one more 10 ETH deposit fill the level'
  for: [evidence-2, notes]
- id: depth
  storage: '0xa327075af2a223a1c83a36ada1126afe7430f955'
  slot: '0x2'
  is: '0x000000000000000000000000000000000000000000000000000000000000000c'
  says: 'treeDepth is 12, which sets the paid range to positions 66 to 90'
  for: [evidence-2, notes]
- id: payee
  storage: '0xa327075af2a223a1c83a36ada1126afe7430f955'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f89d'
  is: '0x0000000000000000000000000ae3f81a67725a8a7758feb8684c6c17da20755d'
  says: 'tree position 66 is 0x0ae3f81a67725a8a7758feb8684c6c17da20755d'
  for: [notes]
- id: payee-code
  code: '0x0ae3f81a67725a8a7758feb8684c6c17da20755d'
  is: empty
  says: 'that position''s account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xa327075af2a223a1c83a36ada1126afe7430f955']
  is: 130000010000000000131
  says: 'the contract holds 130.000010000000000131 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the deposit that fills the level pays tree positions by unchecked send in its transaction; no owner or withdraw; position 66 no code; 130 ETH held."
  claims: "6442536d378bb67c0bba36a82b3aa3315bdbed8df1c40fe7a10f672354e9780e"
related: []
---

## What happens

EthOne is a 2016 pyramid. Each deposit of 10 ETH stores the sender as the next tree position, and the deposit that fills a level pays earlier positions by send. If a position's account has code that can't take the 2,300-gas stipend, its share is skipped and stays in the contract for good.

## Evidence

- [The fallback](https://etherscan.io/address/0xa327075af2a223a1c83a36ada1126afe7430f955#code) stores each depositor in the tree and, when a level fills, pays earlier positions with an unchecked send, in the new depositor's transaction.
- [The contract](https://etherscan.io/address/0xa327075af2a223a1c83a36ada1126afe7430f955#code) holds 130 ETH; one more 10 ETH deposit fills the level and pays positions 66 to 90.

## Reviewer notes

### Mechanism

The fallback (EthOne.sol lines 20-51) is the only function that moves ETH. A deposit of at least 10 ETH raises numInvestorsMinusOne and stores msg.sender at that tree index (line 24). When the index reaches the last slot (line 32), it pays 5 ETH to each position from length-3*(treeDepth+1) to length-treeDepth-3 (line 34) and splits the rest of treeBalance by level over positions 0 to length-treeDepth-3 (line 40), every time with send, whose result is not checked; treeBalance is reduced either way (lines 35 and 41). A send to an account whose code needs more than the stipend fails, the depositor's transaction still succeeds, and the share stays in the contract with no record of whom it was for. The payee cannot send the paying transaction except by depositing again. At the block: 104 of 105 slots filled, treeDepth 12, so one more 10 ETH deposit fills the level and pays positions 66 to 90; position 66 is 0x0ae3f81a67725a8a7758feb8684c6c17da20755d, an account without code. The contract holds 130.000010000000000131 ETH, all of it deposits.

### Checks

- Header facts: this address alone, at block 26,660,000.
- The whole verified source was read: besides the fallback there are only the constructor and constant getters; no owner, withdraw, selfdestruct or other call, and the code has no DELEGATECALL.
- Ruled out: a push to the caller: the paying deposit's sender is the newest position, never a paid one.
- Etherscan shows the same code as MyScheme; Sourcify's copy names it EthOne.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; none has code at 26,699,774.
