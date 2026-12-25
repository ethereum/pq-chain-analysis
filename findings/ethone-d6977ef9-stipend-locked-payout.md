---
id: ethone-d6977ef9-stipend-locked-payout
format: 2
title: "EthOne pays its earlier investors only by sends a new investor triggers"
status: confirmed
severity: INFORMATIONAL
justification: "A new investor's deposit pays the upline by unchecked send; a coded investor's share is dropped, with no other exit."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd6977ef977aba2f9a0c7c82cb7bb3707cd48aea6"
  name: "EthOne"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd6977ef977aba2f9a0c7c82cb7bb3707cd48aea6#code
  proxy_of:
  copies: 2
  family: '0x8969709e23fa84a06b4cda7f1fff70b40211b90c1f83100b139fb25c20fb0cd9'
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep each tree position's account free of code that can't take 2,300 gas until its payout arrives; nobody can rescue it."
evidence_level: source
checks:
- id: record
  source: '0xd6977ef977aba2f9a0c7c82cb7bb3707cd48aea6'
  file: EthOne.sol
  line: 24
  has: myTree[numInvestorsMinusOne]=msg.sender;
  says: each depositor is stored as msg.sender
  for:
  - what
  - evidence-1
- id: push
  source: '0xd6977ef977aba2f9a0c7c82cb7bb3707cd48aea6'
  file: EthOne.sol
  line: 34
  has: myTree[i].send(500000000000000000);
  says: the payout is a send whose result is not checked
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526000600060006000670de0b6b3a764000073d6977ef977aba2f9a0c7c82cb7bb3707cd48aea65af1612000526000600060006000670de0b6b3a764000073d6977ef977aba2f9a0c7c82cb7bb3707cd48aea65af1612000526000600060006000670de0b6b3a764000073d6977ef977aba2f9a0c7c82cb7bb3707cd48aea65af1612000526000600060006000670de0b6b3a764000073d6977ef977aba2f9a0c7c82cb7bb3707cd48aea65af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0xd6977ef977aba2f9a0c7c82cb7bb3707cd48aea6':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c': '0x000000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000c249fdd32777ffe'
  says: with one investor in storage, 4 more deposits by a third party fill the level and pay it 0.875 ETH
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526000600060006000670de0b6b3a764000073d6977ef977aba2f9a0c7c82cb7bb3707cd48aea65af1612000526000600060006000670de0b6b3a764000073d6977ef977aba2f9a0c7c82cb7bb3707cd48aea65af1612000526000600060006000670de0b6b3a764000073d6977ef977aba2f9a0c7c82cb7bb3707cd48aea65af1612000526000600060006000670de0b6b3a764000073d6977ef977aba2f9a0c7c82cb7bb3707cd48aea65af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0xd6977ef977aba2f9a0c7c82cb7bb3707cd48aea6':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c': '0x000000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d'
    '0x491bb449745c12b4f73bdc088ec7089f8605db0d':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for:
  - what
  - evidence-1
  - justification
  - action
- id: still-open
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x6000600060006000670de0b6b3a764000073d6977ef977aba2f9a0c7c82cb7bb3707cd48aea65af1612000527f72ea4b8c00000000000000000000000000000000000000000000000000000000600052602061202060046000600073d6977ef977aba2f9a0c7c82cb7bb3707cd48aea65af1506040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  says: 'a 1 ETH deposit is accepted: getNumInvestors goes from 1, the deployer, to 2'
  for:
  - what
  - evidence-2
  - notes
- id: count
  call: '0xd6977ef977aba2f9a0c7c82cb7bb3707cd48aea6'
  fn: getNumInvestors()(uint256)
  is: 1
  says: 'getNumInvestors is 1: only the deployer has a position'
  for:
  - evidence-2
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd6977ef977aba2f9a0c7c82cb7bb3707cd48aea6'
  is: 0
  says: the contract holds nothing
  for:
  - evidence-2
  - notes
- id: standin-code
  code: '0x491bb449745c12b4f73bdc088ec7089f8605db0d'
  is: empty
  says: that account has no code at the block
  for:
  - notes
- id: same-code
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73109c4f2ccc82c4d77bde15f306707320294aea3f3f73d6977ef977aba2f9a0c7c82cb7bb3707cd48aea63f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its code hash equals that of 0x109c4f2c, whose card is confirmed
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a3fd-0734-717c-921a-8160f8a4b3ef, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The fallback takes 1 ETH deposits and pays tree positions by unchecked 2,300-gas sends that a coded payee misses; there is no owner, withdraw or selfdestruct, and it still takes deposits."
  claims: "04177dfe81c0a34a73c3835a1bd7ff7f2a5fa3fc26a5d2c901bb9eef16a6b0fb"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "6c0a159177f39e02666b0be6f0452776ead93ad60ccfb286f2f393f9a54cdab1"
related: []
---

## What happens

EthOne is a pyramid with no investor yet, still open: each 1 ETH deposit stores its sender as the next tree position, and the deposit that fills a level pays earlier positions by send. A position whose code can't take the 2,300-gas stipend is skipped and its share stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0xd6977ef977aba2f9a0c7c82cb7bb3707cd48aea6#code) stores each depositor in the tree and pays earlier positions with an unchecked send in a later depositor's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xd6977ef977aba2f9a0c7c82cb7bb3707cd48aea6#code) holds nothing at the block: only its deployer has a tree position, and it still takes deposits.

## Reviewer notes

### Mechanism

The fallback (lines 20-51) stores each depositor of at least 1 ETH as the next tree position (line 24). The first two deposits go to position 0, the deployer (line 28). The deposit that fills the last slot pays 0.5 ETH to each position in the paid range (line 34) and splits the rest by level (line 40), every time with send, whose result is not checked; treeBalance is reduced either way. A send to an account whose code needs more than 2,300 gas fails and the sender's transaction still succeeds, so the payout is lost to that account.

Dormant: nobody is owed anything until someone enters, which is open to anyone. The contract runs the code of 0x109c4f2ccc82c4d77bde15f306707320294aea3f, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source; the line numbers refer to it.
- Executed as read-only calls at the block, with a stand-in for the sender and storage set as after one 1 ETH deposit by a stand-in participant, 0x491bb449 (no code): the payout reaches the account while it has no code, and nothing reaches it once it has code that writes storage (over 2,300 gas). A last call checks that a new entry is accepted.
- Ruled out: the investor's own path: there is no withdraw; it can only deposit again.
- Ruled out: an owner rescue: the contract has no owner, withdraw or selfdestruct.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4338: filed as a candidate under PQ-40: an empty copy of a carded code that still takes entries, which gets a card by the lead's ruling of that day.
- 2026-12-23: #4874: confirmed: a deposit goes in at the block and a payout to a coded payee fails on the stipend; rating and copies follow the parent card.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
