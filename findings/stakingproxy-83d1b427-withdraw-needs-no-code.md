---
id: stakingproxy-83d1b427-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their 5IRE back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 12 accounts with a stake already have some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x83d1b4277454edacf54a14fc586326386648a959"
  name: "StakingProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x83d1b4277454edacf54a14fc586326386648a959#code
  proxy_of: '0x7b60e8856a7fa86b368436e0418a2760bcbc3acf'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x66f6ff6192e6dc377d7acfb649014413806e7683"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'In the next upgrade, let an account with code leave; a delegated staker can clear its delegation first and then leave.'
evidence_level: onchain
checks:
- id: impl
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  fn: implementation()(address)
  args: []
  is: '0x7b60e8856a7fa86b368436e0418a2760bcbc3acf'
  says: the proxy runs the code at 0x7b60e885
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: upgrade
  source: '0x83d1b4277454edacf54a14fc586326386648a959'
  file: contracts/proxy.sol
  line: 94
  has: function upgradeTo(address newImplementation) public onlyProxyOwner
  says: the proxy's admin can replace that code
  for:
  - upgradeable
  - notes
- id: gate
  source: '0x7b60e8856a7fa86b368436e0418a2760bcbc3acf'
  file: contracts/Staking2.sol
  line: 143
  has: if(msg.sender.code.length != 0){
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x7b60e8856a7fa86b368436e0418a2760bcbc3acf'
  file: contracts/Staking2.sol
  line: 144
  has: revert ContractNotAllowed();
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x7b60e8856a7fa86b368436e0418a2760bcbc3acf'
  file: contracts/Staking2.sol
  lines:
  - 375
  - 377
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: plain-stake
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x21ce919d0000000000000000000000002b9cfc5488bc65a4da755a2bf6a06ca8fc38b45e0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000000000000000000000002a5a5d2cf71b47aec000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000665eeaa300000000000000000000000000000000000000000000000000000000674c38a30000000000000000000000000000000000000000000000000000000000000000'
  says: 0x2b9cfc54 has 200,006.31 5IRE in pool 2
  for:
  - notes
- id: plain
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x2b9cfc5488bc65a4da755a2bf6a06ca8fc38b45e'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x2b9cfc5488bc65a4da755a2bf6a06ca8fc38b45e'
  override:
    '0x2b9cfc5488bc65a4da755a2bf6a06ca8fc38b45e':
      code: '0x00'
  reverts_with: '0x8cb87168'
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0xb6f077f7360a31d8920793811eb81150ec5d2330'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x21ce919d000000000000000000000000b6f077f7360a31d8920793811eb81150ec5d23300000000000000000000000000000000000000000000000000000000000000002'
  is: '0x00000000000000000000000000000000000000000000129d837c781b2091b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000667b128300000000000000000000000000000000000000000000000000000000676860830000000000000000000000000000000000000000000000000000000000000001'
  says: 0xb6f077f7 has 87,908.21 5IRE in pool 2
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000002'
  from: '0xb6f077f7360a31d8920793811eb81150ec5d2330'
  reverts_with: '0x8cb87168'
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000002'
  from: '0xb6f077f7360a31d8920793811eb81150ec5d2330'
  override:
    '0xb6f077f7360a31d8920793811eb81150ec5d2330':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x3bd7d4f524d09f4e331577247a048d56e4b67a7f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x83d1b4277454edacf54a14fc586326386648a959'
  is: 8986308004566937472850982
  says: the contract holds 8,986,308 5IRE
  for:
  - whose
  - notes
- id: origin
  source: '0x7b60e8856a7fa86b368436e0418a2760bcbc3acf'
  file: contracts/Staking2.sol
  line: 140
  has: if(msg.sender != tx.origin){
  says: the same check refuses a caller that did not send the transaction
  for:
  - notes
- id: pay
  source: '0x7b60e8856a7fa86b368436e0418a2760bcbc3acf'
  file: contracts/Staking2.sol
  line: 416
  has: _pool.token.transfer(msg.sender, _userInfo.userDeposit);
  says: withdraw pays the stake to the caller
  for:
  - notes
- id: upgrader
  source: '0x83d1b4277454edacf54a14fc586326386648a959'
  file: contracts/proxy.sol
  line: 179
  has: "require(msg.sender == proxyOwner(), 'OwnedUpgradeabilityProxy: FORBIDDEN');"
  says: only the proxy's owner can upgrade it
  for:
  - notes
- id: proxy-owner
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  fn: proxyOwner()(address)
  args: []
  is: '0x66f6ff6192e6dc377d7acfb649014413806e7683'
  says: the proxy's owner is 0x66f6ff61
  for:
  - admin
  - notes
- id: owner
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  fn: owner()(address)
  args: []
  is: '0x66f6ff6192e6dc377d7acfb649014413806e7683'
  says: the pool's owner is the same account
  for:
  - notes
- id: owner-code
  code: '0x66f6ff6192e6dc377d7acfb649014413806e7683'
  is: empty
  says: that owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x66f6ff6192e6dc377d7acfb649014413806e7683'
  min: 1
  says: that owner has sent transactions
  for:
  - notes
- id: code-2
  code: '0x2e8d98718fbda571521367f045bb16f6cc7266c4'
  is: delegation
  says: 'one of the 12 stakers with code has a delegation'
  for:
  - notes
- id: stake-2
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x21ce919d0000000000000000000000002e8d98718fbda571521367f045bb16f6cc7266c40000000000000000000000000000000000000000000000000000000000000003'
  is: '0x000000000000000000000000000000000000000000024cb01a1b10bd918000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006789685700000000000000000000000000000000000000000000000000000000696a9bd70000000000000000000000000000000000000000000000000000000000000001'
  says: 'one of the 12 coded stakers has its 5IRE stake in pool 3'
  for:
  - notes
- id: their-stake-3
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x21ce919d000000000000000000000000b6f077f7360a31d8920793811eb81150ec5d23300000000000000000000000000000000000000000000000000000000000000003'
  is: '0x000000000000000000000000000000000000000000001c073214499b931770000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006710189f0000000000000000000000000000000000000000000000000000000068f14c1f0000000000000000000000000000000000000000000000000000000000000001'
  says: 'that staker also has its 5IRE stake in pool 3'
  for:
  - notes
- id: code-3
  code: '0x42175bab283ed6a762e94b5cdd9e7505537bc73f'
  is: delegation
  says: 'one of the 12 stakers with code has a delegation'
  for:
  - notes
- id: stake-3
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x21ce919d00000000000000000000000042175bab283ed6a762e94b5cdd9e7505537bc73f0000000000000000000000000000000000000000000000000000000000000003'
  is: '0x000000000000000000000000000000000000000000001555751b68b95c7c0000000000000000000000000000000000000000000000000031b48c6bbee3941025000000000000000000000000000000000000000000000000000000006752dca700000000000000000000000000000000000000000000000000000000693410270000000000000000000000000000000000000000000000000000000000000001'
  says: 'one of the 12 coded stakers has its 5IRE stake in pool 3'
  for:
  - notes
- id: code-4
  code: '0xc804c0dbc49f8b93bb8b56a90b2614b1265d34e1'
  is: delegation
  says: 'one of the 12 stakers with code has a delegation'
  for:
  - notes
- id: stake-4
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x21ce919d000000000000000000000000c804c0dbc49f8b93bb8b56a90b2614b1265d34e10000000000000000000000000000000000000000000000000000000000000003'
  is: '0x000000000000000000000000000000000000000000001086570ca38d5ed0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000067133a830000000000000000000000000000000000000000000000000000000068f46e030000000000000000000000000000000000000000000000000000000000000001'
  says: 'one of the 12 coded stakers has its 5IRE stake in pool 3'
  for:
  - notes
- id: code-5
  code: '0xc5cbfc9221b0fd5b5adc9e668d794181306e6caa'
  is: delegation
  says: 'one of the 12 stakers with code has a delegation'
  for:
  - notes
- id: stake-5
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x21ce919d000000000000000000000000c5cbfc9221b0fd5b5adc9e668d794181306e6caa0000000000000000000000000000000000000000000000000000000000000003'
  is: '0x000000000000000000000000000000000000000000000f2ac4caa39a4fb9c3aa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000067b5c093000000000000000000000000000000000000000000000000000000006996f4130000000000000000000000000000000000000000000000000000000000000001'
  says: 'one of the 12 coded stakers has its 5IRE stake in pool 3'
  for:
  - notes
- id: code-6
  code: '0xee314256697426ce8091d1b215d7bed3dba5f7c1'
  is: delegation
  says: 'one of the 12 stakers with code has a delegation'
  for:
  - notes
- id: stake-6
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x21ce919d000000000000000000000000ee314256697426ce8091d1b215d7bed3dba5f7c10000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000000000000000000000000a31d461ce2abf9540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006672818300000000000000000000000000000000000000000000000000000000675fcf830000000000000000000000000000000000000000000000000000000000000000'
  says: 'one of the 12 coded stakers has its 5IRE stake in pool 2'
  for:
  - notes
- id: code-7
  code: '0x196a45c9ca4270bb714042b7254fbdb50277881b'
  is: delegation
  says: 'one of the 12 stakers with code has a delegation'
  for:
  - notes
- id: stake-7
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x21ce919d000000000000000000000000196a45c9ca4270bb714042b7254fbdb50277881b0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000002248763202fb9b3500000000000000000000000000000000000000000000000000b0e4c2845512ad5c200000000000000000000000000000000000000000000000000000000668515af0000000000000000000000000000000000000000000000000000000066fbbcaf0000000000000000000000000000000000000000000000000000000000000001'
  says: 'one of the 12 coded stakers has its 5IRE stake in pool 1'
  for:
  - notes
- id: code-8
  code: '0x71dd018790296ee24c3dbe15b0db0af949960880'
  is: delegation
  says: 'one of the 12 stakers with code has a delegation'
  for:
  - notes
- id: stake-8
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x21ce919d00000000000000000000000071dd018790296ee24c3dbe15b0db0af9499608800000000000000000000000000000000000000000000000000000000000000003'
  is: '0x00000000000000000000000000000000000000000000013126114c47a1d4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000065f9afb30000000000000000000000000000000000000000000000000000000067dae3330000000000000000000000000000000000000000000000000000000000000000'
  says: 'one of the 12 coded stakers has its 5IRE stake in pool 3'
  for:
  - notes
- id: code-9
  code: '0xa709b9f918cb1f7ae5429a47cee56e737b3a19f5'
  is: delegation
  says: 'one of the 12 stakers with code has a delegation'
  for:
  - notes
- id: stake-9
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x21ce919d000000000000000000000000a709b9f918cb1f7ae5429a47cee56e737b3a19f50000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000006d8811fceea4c200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006634ba730000000000000000000000000000000000000000000000000000000066ab61730000000000000000000000000000000000000000000000000000000000000001'
  says: 'one of the 12 coded stakers has its 5IRE stake in pool 1'
  for:
  - notes
- id: code-10
  code: '0x514fb4ace996940741095781fbae2c529730d774'
  is: delegation
  says: 'one of the 12 stakers with code has a delegation'
  for:
  - notes
- id: stake-10
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x21ce919d000000000000000000000000514fb4ace996940741095781fbae2c529730d7740000000000000000000000000000000000000000000000000000000000000002'
  is: '0x00000000000000000000000000000000000000000000003635c9adc5dea00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000666e9b4f00000000000000000000000000000000000000000000000000000000675be94f0000000000000000000000000000000000000000000000000000000000000000'
  says: 'one of the 12 coded stakers has its 5IRE stake in pool 2'
  for:
  - notes
- id: stake-10-b
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x21ce919d000000000000000000000000514fb4ace996940741095781fbae2c529730d7740000000000000000000000000000000000000000000000000000000000000003'
  is: '0x000000000000000000000000000000000000000000000030ca024f987b900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000666e9bdf00000000000000000000000000000000000000000000000000000000684fcf5f0000000000000000000000000000000000000000000000000000000000000001'
  says: 'one of the 12 coded stakers has its 5IRE stake in pool 3'
  for:
  - notes
- id: code-11
  code: '0x1c9c78ed88aa1d3306ec207c096902cdb68237e7'
  is: delegation
  says: 'one of the 12 stakers with code has a delegation'
  for:
  - notes
- id: stake-11
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x21ce919d0000000000000000000000001c9c78ed88aa1d3306ec207c096902cdb68237e70000000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000005dbdcb818f174a60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006664a94b00000000000000000000000000000000000000000000000000000000668c364b0000000000000000000000000000000000000000000000000000000000000001'
  says: 'one of the 12 coded stakers has its 5IRE stake in pool 0'
  for:
  - notes
- id: code-12
  code: '0xf25e1453d925bba6b95cef8683f944ef545ec341'
  is: delegation
  says: 'one of the 12 stakers with code has a delegation'
  for:
  - notes
- id: stake-12
  call: '0x83d1b4277454edacf54a14fc586326386648a959'
  data: '0x21ce919d000000000000000000000000f25e1453d925bba6b95cef8683f944ef545ec3410000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000085232e43cf02280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006603d21700000000000000000000000000000000000000000000000000000000667a79170000000000000000000000000000000000000000000000000000000000000000'
  says: 'one of the 12 coded stakers has its 5IRE stake in pool 1'
  for:
  - notes
- id: head-code
  code: '0xb6f077f7360a31d8920793811eb81150ec5d2330'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29fd6-ddf4-749b-9ec1-29aacddc4e9c, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: notContract gates withdraw (ContractNotAllowed); a staker with code is refused, one without passes; 12 coded stakers read (filed as 11 in places); owner functions pay no stake; proxy owner is live"
  claims: "9430bbb29040ac9db6ec51e691392cb188397c8315273f2ae9e5b75405329f13"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "5bab05e2bfd0fef6c13b250f82f0f5349fff50d0de4038a3b6fc9a0b0b731c25"
related: []
---

## What happens

This pool keeps the 5IRE that users stake and gives it back only to the staker itself. That call refuses an account that has code. A staker whose account moves to code can't leave until the contract is upgraded. 12 stakers already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0x7b60e8856a7fa86b368436e0418a2760bcbc3acf#code) refuses a caller that has code. No other function returns a stake to its owner.
- [A staker](https://etherscan.io/address/0xb6f077f7360a31d8920793811eb81150ec5d2330) with 87,908.21 5IRE in pool 2 already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x7b60e885. withdraw(uint256) pays the caller's stake in one pool and carries notContract, which reads the caller's code size and reverts with ContractNotAllowed (0x8cb87168); it also refuses a caller that did not send the transaction itself. The owner's functions add and change pools and pause; none pays out a stake. The proxy keeps its own owner instead of an EIP-1967 admin: upgradeTo and upgradeToAndCall are its owner's alone, 0x66f6ff61, an account without code that has sent transactions and also owns the pool. Only its upgrade would let an account with code out in place; nothing obliges it to.

At the block, 143 accounts have 8,986,208 5IRE staked in 6 pools; 12 of them have code, all of it EIP-7702 delegations, with 3,320,367.41 5IRE. The contract holds 8,986,308 5IRE. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 12 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0x2b9cfc54, which has no code, can leave, and is refused once it has one byte of code. 0xb6f077f7 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake in each pool and its code read at the block. The stakes add up to the pools' recorded totals.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 143 accounts; at 26,699,774, 12 have EIP-7702 delegations: 0xb6f077f7360a31d8920793811eb81150ec5d2330, 0x2e8d98718fbda571521367f045bb16f6cc7266c4, 0x42175bab283ed6a762e94b5cdd9e7505537bc73f, 0xc804c0dbc49f8b93bb8b56a90b2614b1265d34e1, 0xc5cbfc9221b0fd5b5adc9e668d794181306e6caa, 0xee314256697426ce8091d1b215d7bed3dba5f7c1, 0x196a45c9ca4270bb714042b7254fbdb50277881b, 0x71dd018790296ee24c3dbe15b0db0af949960880, 0xa709b9f918cb1f7ae5429a47cee56e737b3a19f5, 0x514fb4ace996940741095781fbae2c529730d774, 0x1c9c78ed88aa1d3306ec207c096902cdb68237e7, 0xf25e1453d925bba6b95cef8683f944ef545ec341.
