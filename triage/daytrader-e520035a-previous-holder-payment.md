---
id: daytrader-e520035a-previous-holder-payment
format: 2
title: 'Buying a bag pays its last buyer, so a coded buyer keeps the bag for good'
status: candidate
severity: INFORMATIONAL
justification: 'A purchase pays the bag''s last buyer by transfer; once that account refuses it, nobody can buy that bag.'
category: migration-notice
pattern: PQ-42
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe520035ae79e2cda8b9c1983fe810ea57bf5ccbc"
  name: "DayTrader"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe520035ae79e2cda8b9c1983fe810ea57bf5ccbc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 12
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Credit the previous buyer for a later withdrawal in a new deployment; this one can''t change how it pays.'
evidence_level: source
checks:
- id: entry
  selector: '0xe520035ae79e2cda8b9c1983fe810ea57bf5ccbc'
  fn: purchase(uint256)
  says: 'the code has purchase(uint256)'
  for: [what, evidence-1]
- id: src-old
  source: '0xe520035ae79e2cda8b9c1983fe810ea57bf5ccbc'
  file: DayTrader.sol
  line: 570
  has: 'address oldOwner = bag.owner;'
  says: 'purchase reads the stored last buyer, whatever the timeout'
  for: [what, evidence-1, justification]
- id: src-set
  source: '0xe520035ae79e2cda8b9c1983fe810ea57bf5ccbc'
  file: DayTrader.sol
  line: 590
  has: 'bag.owner = newOwner;'
  says: 'makes the caller the bag''s owner'
  for: [what, evidence-1, justification]
- id: src-pay
  source: '0xe520035ae79e2cda8b9c1983fe810ea57bf5ccbc'
  file: DayTrader.sol
  line: 596
  has: 'oldOwner.transfer(payment);'
  says: 'then pays the old owner with transfer'
  for: [what, evidence-1, justification]
- id: payout
  source: '0xe520035ae79e2cda8b9c1983fe810ea57bf5ccbc'
  file: DayTrader.sol
  line: 606
  has: 'function payout() public onlyContractOwner {'
  says: 'the contract owner withdraws what the contract holds'
  for: [whose, notes]
- id: holder
  storage: '0xe520035ae79e2cda8b9c1983fe810ea57bf5ccbc'
  slot: '0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db0'
  is: '0x000000000000000000000000aec539a116fa75e8bdcf016d3c146a25bc1af93b'
  says: 'the stored owner of bag 0 at the block is 0xaec539a1'
  for: [evidence-2, notes]
- id: price
  call: '0xe520035ae79e2cda8b9c1983fe810ea57bf5ccbc'
  fn: startingPrice()(uint256)
  is: 5000000000000000
  says: 'a bag past its timeout costs the starting price, 0.005 ETH'
  for: [evidence-2, notes]
- id: timeout
  call: '0xe520035ae79e2cda8b9c1983fe810ea57bf5ccbc'
  fn: timeout()(uint256)
  is: 3600
  says: 'the timeout is an hour'
  for: [notes]
- id: holder-code
  code: '0xaec539a116fa75e8bdcf016d3c146a25bc1af93b'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'that account delegates to 0x63c0c19a at the block'
  for: [notes]
- id: real-tx
  tx: '0x14c9657d1f356930892ca2871d3ca234f094ecb4c906a12da4fcea4fbc0c47e0'
  to: '0xe520035ae79e2cda8b9c1983fe810ea57bf5ccbc'
  ok: true
  says: 'the takeover replayed below, in block 5,280,255'
  for: [evidence-2, notes]
- id: now-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73aec539a116fa75e8bdcf016d3c146a25bc1af93b31611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f000000000000000000000000000000000000000000000000000000000000000060205260006000602460006611c37937e0800073e520035ae79e2cda8b9c1983fe810ea57bf5ccbc5af161200052611fe05173aec539a116fa75e8bdcf016d3c146a25bc1af93b3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000ffcb9e57d4000'
  says: 'at the block a purchase of bag 0 that pays 0.005 ETH succeeds and pays the current holder 0.0045 ETH'
  for: [what, evidence-1, justification, action]
- id: now-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73aec539a116fa75e8bdcf016d3c146a25bc1af93b31611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f000000000000000000000000000000000000000000000000000000000000000060205260006000602460006611c37937e0800073e520035ae79e2cda8b9c1983fe810ea57bf5ccbc5af161200052611fe05173aec539a116fa75e8bdcf016d3c146a25bc1af93b3103612020526040612000f3'
    '0xaec539a116fa75e8bdcf016d3c146a25bc1af93b':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at the current holder that needs more than 2,300 gas: the call fails and nobody takes over'
  for: [what, evidence-1, justification, action]
- id: replay-plain
  call: '0xaec539a116fa75e8bdcf016d3c146a25bc1af93b'
  data: '0x00000000'
  from: '0xaec539a116fa75e8bdcf016d3c146a25bc1af93b'
  at: 5280254
  override:
    '0xaec539a116fa75e8bdcf016d3c146a25bc1af93b':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73543239e7407bf2755099d8d892260eb1ec28800831611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f000000000000000000000000000000000000000000000000000000000000000060205260006000602460006611c37937e0800073e520035ae79e2cda8b9c1983fe810ea57bf5ccbc5af161200052611fe05173543239e7407bf2755099d8d892260eb1ec2880083103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000ffcb9e57d4000'
  says: 'the real takeover of block 5,280,255, sent again on the state before it, succeeds and pays the previous holder 0.0045 ETH'
  for: [evidence-2, notes]
- id: replay-coded
  call: '0xaec539a116fa75e8bdcf016d3c146a25bc1af93b'
  data: '0x00000000'
  from: '0xaec539a116fa75e8bdcf016d3c146a25bc1af93b'
  at: 5280254
  override:
    '0xaec539a116fa75e8bdcf016d3c146a25bc1af93b':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73543239e7407bf2755099d8d892260eb1ec28800831611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f000000000000000000000000000000000000000000000000000000000000000060205260006000602460006611c37937e0800073e520035ae79e2cda8b9c1983fe810ea57bf5ccbc5af161200052611fe05173543239e7407bf2755099d8d892260eb1ec2880083103612020526040612000f3'
    '0x543239e7407bf2755099d8d892260eb1ec288008':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same takeover with code at the previous holder that needs more than 2,300 gas fails'
  for: [evidence-2, notes]
sources:
- who: "skylenet:T-01a2a502-fdf1-75b6-903a-d02b474e4f69, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

DayTrader sells bags whose price climbs with each sale and falls back after a quiet spell. Buying one pays its last buyer 90% of the price with transfer, however long ago that buyer bought. Once that account has code that can't take the 2,300-gas stipend, every purchase of the bag reverts.

## Evidence

- [purchase](https://etherscan.io/address/0xe520035ae79e2cda8b9c1983fe810ea57bf5ccbc#code) pays the stored last buyer with transfer, then makes the caller the owner; a refused payment reverts the purchase.
- [Bag 0](https://etherscan.io/address/0xe520035ae79e2cda8b9c1983fe810ea57bf5ccbc#code) is for sale at the block: a 0.005 ETH purchase pays 0xaec539a1, and fails once that account has code needing more than 2,300 gas.

## Reviewer notes

### Mechanism

purchase(bagId) reads the stored owner (line 570), requires a payment of at least the price (the starting price once an hour have passed since the last sale), makes the caller the owner (line 590), sends the old owner 90% of the price with transfer unless it is the contract (line 596) and returns any excess. The timeout lowers the price but never clears the stored owner, so the last buyer stays the payee. A refused transfer reverts the purchase, its payment included; the next buyers of that bag are shut out. The last buyer can't give the bag up. The contract owner can delete the bag or change the price, which does not change who is paid. No upgrade path.

At the block: the stored owner of bag 0, 0xaec539a1, already delegates its account to 0x63c0c19a, and a purchase still pays it, so that code takes the stipend; the bag costs 0.005 ETH. A later delegation to code that refuses the stipend blocks the bag.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as read-only calls through a stand-in contract that sends the takeover with its price and reports whether it succeeded and what the previous holder gained: at the block, and the real takeover of block 5,280,255 on the state before it. Each succeeds and pays the previous holder, and fails once that account has code that writes storage (over 2,300 gas).
- Ruled out: a credit the holder withdraws later: the payment is a direct transfer.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-24: #4929: filed as a candidate under PQ-42 from a scan of 2,300-gas pushes to the sender of a contract's previous pushing transaction.
