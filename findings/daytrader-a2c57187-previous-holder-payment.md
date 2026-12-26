---
id: daytrader-a2c57187-previous-holder-payment
format: 2
title: "Nobody can buy a bag once its last buyer's account refuses ETH transfers"
status: confirmed
severity: INFORMATIONAL
justification: "A purchase pays the last buyer by transfer; if that account refuses it, only the contract's owner can free the bag."
category: migration-notice
pattern: PQ-42
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa2c5718723161f48fe1be09bee40a8fa347df520"
  name: "DayTrader"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa2c5718723161f48fe1be09bee40a8fa347df520#code
  proxy_of:
  copies: 2
  family: "0x9689df479a1d6e2f2069235ddab335b6f5ce871458caa12182a4a3ff0e6cac1e"
  upgradeable: "no"
  admin:
value:
  usd: 38
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "If a last buyer's account refuses the payment, clear the bag with deleteBag and restore its price step with setBagMultiplier."
evidence_level: source
checks:
- id: entry
  selector: '0xa2c5718723161f48fe1be09bee40a8fa347df520'
  fn: purchase(uint256)
  says: 'the code has purchase(uint256)'
  for: [what, evidence-1]
- id: src-old
  source: '0xa2c5718723161f48fe1be09bee40a8fa347df520'
  file: DayTrader.sol
  line: 99
  has: 'address oldOwner = bag.owner;'
  says: 'purchase reads the stored last buyer, whatever the timeout'
  for: [what, evidence-1, justification]
- id: src-set
  source: '0xa2c5718723161f48fe1be09bee40a8fa347df520'
  file: DayTrader.sol
  line: 119
  has: 'bag.owner = newOwner;'
  says: 'makes the caller the bag''s owner'
  for: [what, evidence-1, justification]
- id: src-pay
  source: '0xa2c5718723161f48fe1be09bee40a8fa347df520'
  file: DayTrader.sol
  line: 125
  has: 'oldOwner.transfer(payment);'
  says: 'then pays the old owner with transfer'
  for: [what, evidence-1, justification]
- id: payout
  source: '0xa2c5718723161f48fe1be09bee40a8fa347df520'
  file: DayTrader.sol
  line: 134
  has: 'function payout() public onlyContractOwner {'
  says: 'the contract owner withdraws what the contract holds'
  for: [whose, notes]
- id: holder
  storage: '0xa2c5718723161f48fe1be09bee40a8fa347df520'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f863'
  is: '0x000000000000000000000000081591764a13e72aeb6bed098e7da34063ea8ac4'
  says: 'the stored owner of bag 2 at the block is 0x08159176'
  for: [evidence-2, notes]
- id: price
  call: '0xa2c5718723161f48fe1be09bee40a8fa347df520'
  fn: startingPrice()(uint256)
  is: 5000000000000000
  says: 'a bag past its timeout costs the starting price, 0.005 ETH'
  for: [evidence-2, notes]
- id: timeout
  call: '0xa2c5718723161f48fe1be09bee40a8fa347df520'
  fn: timeout()(uint256)
  is: 86400
  says: 'the timeout is 24 hours'
  for: [notes]
- id: holder-code
  code: '0x081591764a13e72aeb6bed098e7da34063ea8ac4'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: real-tx
  tx: '0x5ff37aa2d89761a5203db389d1c80e16bd27076969b12586898f3ce84d6e7f79'
  to: '0xa2c5718723161f48fe1be09bee40a8fa347df520'
  ok: true
  says: 'the takeover replayed below, in block 6,189,056'
  for: [evidence-2, notes]
- id: now-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73081591764a13e72aeb6bed098e7da34063ea8ac431611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f000000020000000000000000000000000000000000000000000000000000000060205260006000602460006611c37937e0800073a2c5718723161f48fe1be09bee40a8fa347df5205af161200052611fe05173081591764a13e72aeb6bed098e7da34063ea8ac43103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000ffcb9e57d4000'
  says: 'at the block a purchase of bag 2 that pays 0.005 ETH succeeds and pays the current holder 0.0045 ETH'
  for: [what, evidence-1, justification, action]
- id: now-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73081591764a13e72aeb6bed098e7da34063ea8ac431611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f000000020000000000000000000000000000000000000000000000000000000060205260006000602460006611c37937e0800073a2c5718723161f48fe1be09bee40a8fa347df5205af161200052611fe05173081591764a13e72aeb6bed098e7da34063ea8ac43103612020526040612000f3'
    '0x081591764a13e72aeb6bed098e7da34063ea8ac4':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at the current holder that needs more than 2,300 gas: the call fails and nobody takes over'
  for: [what, evidence-1, justification, action]
- id: replay-plain
  call: '0x081591764a13e72aeb6bed098e7da34063ea8ac4'
  data: '0x00000000'
  from: '0x081591764a13e72aeb6bed098e7da34063ea8ac4'
  at: 6189055
  override:
    '0x081591764a13e72aeb6bed098e7da34063ea8ac4':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73e54c5f1e63e47a2d89d42fa310f8dbd575a49cbf31611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f000000020000000000000000000000000000000000000000000000000000000060205260006000602460006611c37937e0800073a2c5718723161f48fe1be09bee40a8fa347df5205af161200052611fe05173e54c5f1e63e47a2d89d42fa310f8dbd575a49cbf3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000ffcb9e57d4000'
  says: 'the real takeover of block 6,189,056, sent again on the state before it, succeeds and pays the previous holder 0.0045 ETH'
  for: [evidence-2, notes]
- id: replay-coded
  call: '0x081591764a13e72aeb6bed098e7da34063ea8ac4'
  data: '0x00000000'
  from: '0x081591764a13e72aeb6bed098e7da34063ea8ac4'
  at: 6189055
  override:
    '0x081591764a13e72aeb6bed098e7da34063ea8ac4':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73e54c5f1e63e47a2d89d42fa310f8dbd575a49cbf31611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f000000020000000000000000000000000000000000000000000000000000000060205260006000602460006611c37937e0800073a2c5718723161f48fe1be09bee40a8fa347df5205af161200052611fe05173e54c5f1e63e47a2d89d42fa310f8dbd575a49cbf3103612020526040612000f3'
    '0xe54c5f1e63e47a2d89d42fa310f8dbd575a49cbf':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same takeover with code at the previous holder that needs more than 2,300 gas fails'
  for: [evidence-2, notes]
- id: contract-owner
  call: '0xa2c5718723161f48fe1be09bee40a8fa347df520'
  fn: contractOwner()(address)
  is: '0xaec539a116fa75e8bdcf016d3c146a25bc1af93b'
  says: 'the contract''s owner'
  for: [what, justification, action]
- id: clear
  call: '0xa2c5718723161f48fe1be09bee40a8fa347df520'
  fn: deleteBag(uint256)()
  args: [2]
  from: '0xaec539a116fa75e8bdcf016d3c146a25bc1af93b'
  is: '0x'
  says: 'the owner can clear the bag, its stored buyer included'
  for: [what, justification, action]
- id: clear-other
  call: '0xa2c5718723161f48fe1be09bee40a8fa347df520'
  fn: deleteBag(uint256)()
  args: [2]
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: 'nobody else can'
  for: [justification, notes]
- id: restore
  call: '0xa2c5718723161f48fe1be09bee40a8fa347df520'
  fn: setBagMultiplier(uint256,uint256)()
  args: [2, 200]
  from: '0xaec539a116fa75e8bdcf016d3c146a25bc1af93b'
  is: '0x'
  says: 'the owner can set the price step again'
  for: [action]
- id: after-clear
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0xa2c5718723161f48fe1be09bee40a8fa347df520':
      stateDiff:
        '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f863': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f864': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f865': '0x00000000000000000000000000000000000000000000000000000000000000c8'
        '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f866': '0x0000000000000000000000000000000000000000000000000000000000000000'
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73081591764a13e72aeb6bed098e7da34063ea8ac431611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f000000020000000000000000000000000000000000000000000000000000000060205260006000602460006611c37937e0800073a2c5718723161f48fe1be09bee40a8fa347df5205af161200052611fe05173081591764a13e72aeb6bed098e7da34063ea8ac43103612020526040612000f3'
    '0x081591764a13e72aeb6bed098e7da34063ea8ac4':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'with the bag cleared and its price step restored, the purchase passes although the old buyer has that code'
  for: [what, justification, action, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: the takeover passes and fails as the card says, sent again from a plain account; the contract's owner can free a blocked bag with deleteBag (clear, after-clear)"
  claims: "322ffe5b296141c8bdab75d2fbefb20928da4ea8c8213816c80e776a16559011"
related: []
---

## What happens

DayTrader sells bags whose price climbs with each sale and falls back after a quiet spell. Buying one pays its last buyer 90% of the price with transfer. Once that account has code that can't take the 2,300-gas stipend, every purchase reverts until the contract's owner clears the bag.

## Evidence

- [purchase](https://etherscan.io/address/0xa2c5718723161f48fe1be09bee40a8fa347df520#code) pays the stored last buyer with transfer, then makes the caller the owner; a refused payment reverts the purchase.
- [Bag 2](https://etherscan.io/address/0xa2c5718723161f48fe1be09bee40a8fa347df520#code) is for sale at the block: a 0.005 ETH purchase pays 0x08159176, and fails once that account has code needing more than 2,300 gas.

## Reviewer notes

### Mechanism

purchase(bagId) reads the stored owner (line 99), requires a payment of at least the price (the starting price once 24 hours have passed since the last sale), makes the caller the owner (line 119), sends the old owner 90% of the price with transfer unless it is the contract (line 125) and returns any excess. The timeout lowers the price but never clears the stored owner, so the last buyer stays the payee. A refused transfer reverts the purchase, its payment included; the next buyers of that bag are shut out. The last buyer can't give the bag up. The contract owner can free a blocked bag: deleteBag clears the stored owner, so the next purchase pays address zero and passes; setBagMultiplier then restores the price step, which deleteBag also clears. No upgrade path.

At the block: the stored owner of bag 2, 0x08159176, has no code; the bag costs 0.005 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as read-only calls through a stand-in contract that sends the takeover with its price and reports whether it succeeded and what the previous holder gained: at the block, and the real takeover of block 6,189,056 on the state before it. Each succeeds and pays the previous holder, and fails once that account has code that writes storage (over 2,300 gas).
- Ruled out: a credit the holder withdraws later: the payment is a direct transfer.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-24: #4929: filed as a candidate under PQ-42 from a scan of 2,300-gas pushes to the sender of a contract's previous pushing transaction.
- 2026-12-24: confirmed by a second reader (#5053), who corrected the way out: the contract's owner can clear a blocked bag.
- 2026-12-24: #5097: at 26,690,000, 1 account holds the position, 0x081591764a13e72aeb6bed098e7da34063ea8ac4; none has code at 26,699,774.
