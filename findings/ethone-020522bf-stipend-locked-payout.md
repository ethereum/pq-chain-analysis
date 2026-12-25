---
id: ethone-020522bf-stipend-locked-payout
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
  address: "0x020522bf9b8ed6ff41e2fa6765a17e20e2767d64"
  name: "EthOne"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x020522bf9b8ed6ff41e2fa6765a17e20e2767d64#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 599760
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
  source: '0x020522bf9b8ed6ff41e2fa6765a17e20e2767d64'
  file: EthOne.sol
  line: 32
  has: 'myTree[numInvestorsMinusOne]=msg.sender;'
  says: 'each depositor of the minimum is stored as the next tree position'
  for: [what, evidence-1, whose]
- id: fill
  source: '0x020522bf9b8ed6ff41e2fa6765a17e20e2767d64'
  file: EthOne.sol
  line: 38
  has: 'else if (numInvestorsMinusOne+1==myTree.length){'
  says: 'the deposit that fills the last slot of a level runs the payouts'
  for: [what, evidence-1, evidence-2]
- id: push-fixed
  source: '0x020522bf9b8ed6ff41e2fa6765a17e20e2767d64'
  file: EthOne.sol
  line: 40
  has: 'myTree[i].send(50000000000000000000);'
  says: 'earlier positions are paid 50 ETH each by send, whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: debit
  source: '0x020522bf9b8ed6ff41e2fa6765a17e20e2767d64'
  file: EthOne.sol
  line: 41
  has: 'treeBalance-=50000000000000000000;'
  says: 'the share is taken off treeBalance whether or not the send went through'
  for: [what, justification]
- id: push-level
  source: '0x020522bf9b8ed6ff41e2fa6765a17e20e2767d64'
  file: EthOne.sol
  line: 46
  has: 'myTree[i].send(eachLevelGets/numInLevel-1);'
  says: 'the rest is split over all paid positions by send, unchecked too'
  for: [what, evidence-1, justification]
- id: investors
  storage: '0x020522bf9b8ed6ff41e2fa6765a17e20e2767d64'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000018'
  says: 'numInvestorsMinusOne is 24: 25 positions are filled'
  for: [evidence-2, notes]
- id: length
  storage: '0x020522bf9b8ed6ff41e2fa6765a17e20e2767d64'
  slot: '0x3'
  is: '0x000000000000000000000000000000000000000000000000000000000000001c'
  says: 'the tree has 28 slots, so three more 100 ETH deposits fill the level'
  for: [evidence-2, notes]
- id: depth
  storage: '0x020522bf9b8ed6ff41e2fa6765a17e20e2767d64'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000005'
  says: 'treeDepth is 5, which sets the paid range to positions 10 to 20'
  for: [evidence-2, notes]
- id: payee
  storage: '0x020522bf9b8ed6ff41e2fa6765a17e20e2767d64'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f865'
  is: '0x00000000000000000000000017580b766f7453525ca4c6a88b01b50570ea088c'
  says: 'tree position 10 is 0x17580b766f7453525ca4c6a88b01b50570ea088c'
  for: [notes]
- id: payee-code
  code: '0x17580b766f7453525ca4c6a88b01b50570ea088c'
  is: empty
  says: 'that position''s account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x020522bf9b8ed6ff41e2fa6765a17e20e2767d64']
  is: 400000010000000000030
  says: 'the contract holds 400.000010000000000030 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: the deposit that fills the level pays tree positions by unchecked send in its transaction; no owner or withdraw; position 10 no code; 400 ETH held."
  claims: "0df81f7580352da75efc03194b9be44ffcbd5afe5df040c8504078b3ef9c6db2"
related: []
---

## What happens

EthOne is a 2016 pyramid. Each deposit of 100 ETH stores the sender as the next tree position, and the deposit that fills a level pays earlier positions by send. If a position's account has code that can't take the 2,300-gas stipend, its share is skipped and stays in the contract for good.

## Evidence

- [The fallback](https://etherscan.io/address/0x020522bf9b8ed6ff41e2fa6765a17e20e2767d64#code) stores each depositor in the tree and, when a level fills, pays earlier positions with an unchecked send, in the new depositor's transaction.
- [The contract](https://etherscan.io/address/0x020522bf9b8ed6ff41e2fa6765a17e20e2767d64#code) holds 400 ETH; three more 100 ETH deposits fill the level and pay positions 10 to 20.

## Reviewer notes

### Mechanism

The fallback (EthOne.sol lines 28-57) is the only function that moves ETH. A deposit of at least 100 ETH raises numInvestorsMinusOne and stores msg.sender at that tree index (line 32). When the index reaches the last slot (line 38), it pays 50 ETH to each position from length-3*(treeDepth+1) to length-treeDepth-3 (line 40) and splits the rest of treeBalance by level over positions 0 to length-treeDepth-3 (line 46), every time with send, whose result is not checked; treeBalance is reduced either way (lines 41 and 47). A send to an account whose code needs more than the stipend fails, the depositor's transaction still succeeds, and the share stays in the contract with no record of whom it was for. The payee cannot send the paying transaction except by depositing again. At the block: 25 of 28 slots filled, treeDepth 5, so three more 100 ETH deposits fill the level and pay positions 10 to 20; position 10 is 0x17580b766f7453525ca4c6a88b01b50570ea088c, an account without code. The contract holds 400.000010000000000030 ETH, all of it deposits.

### Checks

- Header facts: this address alone, at block 26,660,000.
- The whole verified source was read: besides the fallback there are only the constructor and constant getters; no owner, withdraw, selfdestruct or other call, and the code has no DELEGATECALL.
- Ruled out: a push to the caller: the paying deposit's sender is the newest position, never a paid one.
- Etherscan shows the same code as MyScheme; Sourcify's copy names it EthOne.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; none has code at 26,699,774.
