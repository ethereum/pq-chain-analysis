---
id: ethone-109c4f2c-stipend-locked-payout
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
  address: "0x109c4f2ccc82c4d77bde15f306707320294aea3f"
  name: "EthOne"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x109c4f2ccc82c4d77bde15f306707320294aea3f#code
  proxy_of:
  copies: 2
  family: '0x8969709e23fa84a06b4cda7f1fff70b40211b90c1f83100b139fb25c20fb0cd9'
  upgradeable: "no"
  admin:
value:
  usd: 13495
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
  source: '0x109c4f2ccc82c4d77bde15f306707320294aea3f'
  file: EthOne.sol
  line: 24
  has: 'myTree[numInvestorsMinusOne]=msg.sender;'
  says: 'each entrant is stored as msg.sender'
  for: [what, evidence-1, whose]
- id: push
  source: '0x109c4f2ccc82c4d77bde15f306707320294aea3f'
  file: EthOne.sol
  line: 34
  has: 'myTree[i].send(500000000000000000);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: investors
  storage: '0x109c4f2ccc82c4d77bde15f306707320294aea3f'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000056'
  says: 'numInvestorsMinusOne is 86: 87 positions are filled'
  for: [evidence-2, notes]
- id: length
  storage: '0x109c4f2ccc82c4d77bde15f306707320294aea3f'
  slot: '0x3'
  is: '0x000000000000000000000000000000000000000000000000000000000000005b'
  says: 'the tree has 91 slots'
  for: [evidence-2, notes]
- id: depth
  storage: '0x109c4f2ccc82c4d77bde15f306707320294aea3f'
  slot: '0x2'
  is: '0x000000000000000000000000000000000000000000000000000000000000000b'
  says: 'treeDepth is 11, which sets the paid range to positions 55 to 77'
  for: [evidence-2, notes]
- id: pool
  storage: '0x109c4f2ccc82c4d77bde15f306707320294aea3f'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000007ce699ca714f97e9'
  says: 'treeBalance is 9.0001 ETH'
  for: [whose, notes]
- id: payee
  storage: '0x109c4f2ccc82c4d77bde15f306707320294aea3f'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f892'
  is: '0x000000000000000000000000c70ba22fe446a85a247bf85bad1addf3ddaf62e9'
  says: 'tree position 55 is 0xc70ba22f'
  for: [notes]
- id: payee-code
  code: '0xc70ba22fe446a85a247bf85bad1addf3ddaf62e9'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x109c4f2ccc82c4d77bde15f306707320294aea3f']
  is: 9000050000110000105
  says: 'the contract holds 9.0001 ETH'
  for: [evidence-2, whose, notes]
- id: other-copy
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73109c4f2ccc82c4d77bde15f306707320294aea3f3f73d6977ef977aba2f9a0c7c82cb7bb3707cd48aea63f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the code hash of 0xd6977ef9 equals this contract''s'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: the deposit that fills the level pays tree positions by unchecked send in its transaction; no owner or withdraw; position 55 no code; 9.0001 ETH held."
  claims: "eecc2ab78503fdc718805f964b25598290eb0917a8e2473d652fbf48f4dfc47d"
- who: "skylenet:T-01a2a427-2964-70a4-8519-9cecd82057bf, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies 2 and 0xd6977ef9 have the parent's code hash at block 26,660,000 (other-copy); the deposit's push and balance still pass."
  claims: "f7fa431299702395712316d07eacd6d919b524855d3f41807897bf3b7a2bc84c"
related: []
---

## What happens

EthOne is a 2016 pyramid: each 1 ETH deposit stores the sender as the next tree position, and the deposit that fills a level pays earlier positions by send. If a position's account has code that can't take the 2,300-gas stipend, its share is skipped and stays in the contract for good.

## Evidence

- [The fallback](https://etherscan.io/address/0x109c4f2ccc82c4d77bde15f306707320294aea3f#code) stores each depositor in the tree and, when a level fills, pays earlier positions with an unchecked send, in the new depositor's transaction.
- [The contract](https://etherscan.io/address/0x109c4f2ccc82c4d77bde15f306707320294aea3f#code) holds 9.0001 ETH; 87 of 91 tree slots are filled, so 4 more 1 ETH deposits fill the level and pay positions 55 to 77.

## Reviewer notes

### Mechanism

The fallback (lines 20-51) stores each depositor of at least 1 ETH as the next tree position (line 24). The deposit that fills the last slot pays 0.5 ETH to each position in the paid range (line 34) and splits the rest of treeBalance by level (line 40), every time with send, whose result is not checked; treeBalance is reduced either way. A send to an account whose code needs more than the stipend fails, the depositor's transaction still succeeds, and the share stays in the contract. At the block: 87 of 91 slots filled, treeDepth 11, position 55 is 0xc70ba22f (no code), treeBalance 9.0001 ETH, balance 9.0001 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000. One other address runs this code: 0xd6977ef9 (`other-copy`).
- Source: Sourcify's copy of the verified source.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the contract has no owner, withdraw or selfdestruct.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-23: #4338: `copies` is 2: 0xd6977ef9 runs the same code, and the family has a list.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
