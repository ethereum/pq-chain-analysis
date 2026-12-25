---
id: distribution-44357ae7-stipend-locked-payout
format: 2
title: 'distribution pays queued depositors only by sends its distributor triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the distributor pays the queue, by unchecked send; a coded depositor is passed over and has no exit.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x44357ae7512fe99f55cb94a85f3e947b9143e76c"
  name: "distribution"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x44357ae7512fe99f55cb94a85f3e947b9143e76c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd9f241bbe9d9fce2bf3e0bc6d2fe4b9907072796"
value:
  usd: 10900
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued depositor''s account free of code that can''t take 2,300 gas until it is paid; only the distributor pays the queue.'
evidence_level: onchain
checks:
- id: queue
  source: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  file: distribution.sol
  line: 218
  has: 'Deposite memory newDeposite = Deposite(msg.sender, msg.value, now, 0);'
  says: 'each deposit queues its sender with its amount'
  for: [what, evidence-1, whose]
- id: open
  source: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  file: distribution.sol
  line: 217
  has: 'require((msg.value >= minDeposite) && (msg.value <= maxDeposite));'
  says: 'a deposit is taken when it lies between minDeposite and maxDeposite'
  for: [notes]
- id: only-dist
  source: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  file: distribution.sol
  line: 178
  has: 'require(msg.sender == distributorWallet);'
  says: 'onlyDistributor requires the distributor wallet'
  for: [what, evidence-1, justification]
- id: distribute
  source: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  file: distribution.sol
  line: 253
  has: 'function distribute(uint numIterations) public onlyDistributor {'
  says: 'distribute is onlyDistributor'
  for: [what, evidence-1, justification]
- id: loop
  source: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  file: distribution.sol
  line: 265
  has: 'while ((i <= numIterations) && (address(this).balance > toSend)) {'
  says: 'the queue is paid while the balance exceeds the next payout'
  for: [what, evidence-2, notes]
- id: push
  source: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  file: distribution.sol
  line: 269
  has: 'deposites[currentPaymentIndex].depositor.send(toSend);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: advance
  source: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  file: distribution.sol
  lines: [270, 274]
  has: 'currentPaymentIndex = currentPaymentIndex.add(1);'
  says: 'the deposit is marked paid and the queue moves on either way'
  for: [what, justification]
- id: setter
  source: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  file: distribution.sol
  lines: [182, 185]
  has: 'distributorWallet = newDistributorAddress;'
  says: 'the owner can name another distributor'
  for: [notes]
- id: distributor
  storage: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  slot: '0x9'
  is: '0x000000000000000000000000b55c84320d31492cc79c555cd6261817d8087b74'
  says: 'the distributor wallet is 0xb55c84320d31492cc79c555cd6261817d8087b74'
  for: [evidence-1, notes]
- id: dist-eoa
  code: '0xb55c84320d31492cc79c555cd6261817d8087b74'
  is: empty
  says: 'the distributor is an account with no code'
  for: [notes]
- id: dist-nonce
  nonce: '0xb55c84320d31492cc79c555cd6261817d8087b74'
  is: 1
  says: 'the distributor has sent one transaction'
  for: [notes]
- id: dist-nonce-2018
  nonce: '0xb55c84320d31492cc79c555cd6261817d8087b74'
  is: 1
  at: 6703130
  says: 'it had sent that one transaction by block 6,703,130'
  for: [notes]
- id: dist-tx
  tx: '0x016c5ff8daaea9e487de56f310e9398e18c9a0dc1efb8344c9e85df823a6c16c'
  to: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  ok: true
  says: 'that transaction is a distribute call to this contract, which succeeded'
  for: [notes]
- id: index
  call: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  fn: currentPaymentIndex()(uint256)
  is: 534
  says: 'deposit 534 is next in the queue'
  for: [evidence-2, notes]
- id: count
  call: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  fn: getAllDepositesCount()(uint256)
  is: 1258
  says: 'the queue holds 1,258 deposits'
  for: [notes]
- id: head
  call: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  fn: getDeposit(uint256)(address,uint256,uint256,uint256)
  args: [534]
  is: ['0x2ab315843afe0d6e8cbc68989528a945e7e325e3', 10000000000000000000, 1540455610, 0]
  says: 'deposit 534 is 10 ETH from 0x2ab315843afe0d6e8cbc68989528a945e7e325e3, unpaid'
  for: [evidence-2, notes]
- id: percent
  call: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  fn: percent()(uint256)
  is: 120
  says: 'a deposit is paid back at 120 percent, so deposit 534 is owed 12 ETH'
  for: [evidence-2, notes]
- id: head-code
  code: '0x2ab315843afe0d6e8cbc68989528a945e7e325e3'
  is: empty
  says: 'that depositor''s account has no code at the block'
  for: [notes]
- id: min
  call: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  fn: minDeposite()(uint256)
  is: 10000000000000000
  says: 'the minimum deposit is 0.01 ETH'
  for: [notes]
- id: max
  call: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  fn: maxDeposite()(uint256)
  is: 10000000000000000000
  says: 'the maximum deposit is 10 ETH'
  for: [notes]
- id: afd
  call: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  fn: amountForDistribution()(uint256)
  is: 0
  says: 'no deposit awaits the fee split, so the balance is all queue money'
  for: [whose, notes]
- id: migrated
  call: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  fn: migrationFinished()(bool)
  is: true
  says: 'the owner can no longer add queue entries by migration'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x44357ae7512fe99f55cb94a85f3e947b9143e76c']
  is: 7269536578447091268
  says: 'the contract holds 7.269536578447091268 ETH'
  for: [evidence-2, whose, notes]
- id: other-reverts
  call: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  fn: distribute(uint256)()
  args: [0]
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: 'nobody but the distributor can call distribute'
  for: [what, evidence-1, justification]
- id: pay-ok
  call: '0xb55c84320d31492cc79c555cd6261817d8087b74'
  data: '0x00000000'
  override:
    '0xb55c84320d31492cc79c555cd6261817d8087b74':
      code: '0x337344357ae7512fe99f55cb94a85f3e947b9143e76c14606c576391c05b0b60e01b600052600060006024600060007344357ae7512fe99f55cb94a85f3e947b9143e76c5af1604d57600080fd5b7344357ae7512fe99f55cb94a85f3e947b9143e76c3160005260206000f35b00'
    '0x44357ae7512fe99f55cb94a85f3e947b9143e76c':
      stateDiff:
        '0xbb7b4a454dc3493923482f07822329ed19e8244eff582cc204f8554c3620cc56': '0x0000000000000000000000000000000000000000000000004563918244f40000'
  is: '0x000000000000000000000000000000000000000000000000119e4ccab3b42644'
  says: 'with deposit 534 set to 5 ETH, the distributor''s distribute(0) pays it 6 ETH and leaves 1.269536578447091268 ETH'
  for: [what, evidence-3]
- id: pay-skipped
  call: '0xb55c84320d31492cc79c555cd6261817d8087b74'
  data: '0x00000000'
  override:
    '0xb55c84320d31492cc79c555cd6261817d8087b74':
      code: '0x337344357ae7512fe99f55cb94a85f3e947b9143e76c14606c576391c05b0b60e01b600052600060006024600060007344357ae7512fe99f55cb94a85f3e947b9143e76c5af1604d57600080fd5b7344357ae7512fe99f55cb94a85f3e947b9143e76c3160005260206000f35b00'
    '0x44357ae7512fe99f55cb94a85f3e947b9143e76c':
      stateDiff:
        '0xbb7b4a454dc3493923482f07822329ed19e8244eff582cc204f8554c3620cc56': '0x0000000000000000000000000000000000000000000000004563918244f40000'
    '0x2ab315843afe0d6e8cbc68989528a945e7e325e3':
      code: '0x600080fd'
  is: '0x00000000000000000000000000000000000000000000000064e29500a00c2644'
  says: 'the same call with revert-only code at the depositor succeeds and all 7.269536578447091268 ETH stays'
  for: [what, evidence-3, justification, action]
- id: owner
  call: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  fn: owner()(address)
  is: '0xd9f241bbe9d9fce2bf3e0bc6d2fe4b9907072796'
  says: 'the owner is 0xd9f241bbe9d9fce2bf3e0bc6d2fe4b9907072796'
  for: [notes]
- id: set-min
  source: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  file: distribution.sol
  line: 187
  has: 'function setNewMinDeposite(uint newMinDeposite) public onlyOwner {'
  says: 'the owner can change the minimum deposit with setNewMinDeposite'
  for: [notes]
- id: set-max
  source: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  file: distribution.sol
  line: 191
  has: 'function setNewMaxDeposite(uint newMaxDeposite) public onlyOwner {'
  says: 'the owner can change the maximum deposit with setNewMaxDeposite'
  for: [notes]
- id: add-balance
  source: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  file: distribution.sol
  line: 228
  has: 'function addMigrateBalance() public payable onlyOwner {'
  says: 'the owner can add ETH to the queue with addMigrateBalance'
  for: [notes]
- id: finish-mig
  source: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  file: distribution.sol
  line: 249
  has: 'function finishMigration() onlyOwner public {'
  says: 'the owner closed queue migration with finishMigration'
  for: [notes]
- id: transfer-owner
  source: '0x44357ae7512fe99f55cb94a85f3e947b9143e76c'
  file: distribution.sol
  line: 62
  has: 'function transferOwnership(address newOwner) public onlyOwner {'
  says: 'the owner can transfer ownership with transferOwnership'
  for: [notes]

sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-179, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: distribute is onlyDistributor and pays the queue by unchecked send, advancing past a failed payee; deposit 534 is owed 12 ETH against 7.27 ETH held; the depositor is no code; with revert-only code the send fails and the ETH stays."
  claims: "2bd9f8de5aa446c815d9521b3d871b7ab6c1e927e9835cc63cc6bbc0b983d777"
related: []
---

## What happens

distribution queues each deposit for a 120 percent payback, paid in order from later deposits. Only its distributor can pay the queue, by send. If a depositor's account has code that can't take the 2,300-gas stipend, the send fails, the deposit is marked paid and the ETH stays.

## Evidence

- [distribute](https://etherscan.io/address/0x44357ae7512fe99f55cb94a85f3e947b9143e76c#code) is onlyDistributor and pays the queued depositor with an unchecked send, then moves on; a depositor has no withdrawal.
- [The contract](https://etherscan.io/address/0x44357ae7512fe99f55cb94a85f3e947b9143e76c#code) holds 7.27 ETH; deposit 534, next in line, is owed 12 ETH, more than the balance, so the queue pays again only after new deposits or added ETH.
- With deposit 534 cut to 5 ETH, [distribute](https://etherscan.io/address/0x44357ae7512fe99f55cb94a85f3e947b9143e76c#code) pays it 6 ETH; with revert-only code at its depositor the call succeeds and the 6 ETH stays.

## Reviewer notes

### Mechanism

The fallback (lines 216-226) takes deposits from 0.01 to 10 ETH from anyone and queues msg.sender with the amount (line 218). distribute (lines 253-287) is onlyDistributor (line 178): it pays 10 percent of amountForDistribution to five fee wallets by transfer, then while the balance exceeds 120 percent of the head deposit it sends that amount to the depositor (line 269), unchecked, sets paimentTime and advances currentPaymentIndex (lines 270-274). A failed send leaves the ETH in the contract for later depositors; the passed-over depositor has no second claim. There is no withdrawal or refund; the owner 0xd9f241bbe9d9fce2bf3e0bc6d2fe4b9907072796 can name another distributor with setDistributorAddress(address) (lines 182-185), change the deposit limits with setNewMinDeposite(uint) and setNewMaxDeposite(uint) (lines 187-193), add ETH to the queue with addMigrateBalance() (line 228), close queue migration with finishMigration() (line 249, already true), or transfer ownership with transferOwnership(address) (line 62).

At block 26,660,000 the contract holds 7.27 ETH, all queue money: amountForDistribution is 0. currentPaymentIndex is 534 of 1,258 deposits; deposit 534 is 10 ETH from 0x2ab31584 (no code), owed 12 ETH, more than the balance, so the queue pays again only after new deposits, which the fallback still takes. The distributor 0xb55c8432 (no code) has sent one transaction, a distribute call by block 6,703,130 (November 2018): dormant, but presumed live.

### Checks

- Header facts: this address alone, at block 26,660,000.
- distribute from another sender reverts. The executed pair runs the distributor's distribute(0) through stand-in code at the distributor (called with a dummy selector, it calls distribute and returns the contract's balance; it stops on the 0 ETH fee transfer to itself) with deposit 534's amount set to 5 ETH so the balance covers it.
- Ruled out: a depositor's own exit or an owner payment to a chosen address; the contract has no other ETH exit.
- Ruled out: PQ-16/17/19/26: no signature and no code-size check on the path.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH; the lead ruled that a sender that went quiet is presumed live, so the dormant distributor does not take it out.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
