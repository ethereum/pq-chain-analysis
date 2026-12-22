---
id: stakingproxy-83d1b427-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their 5IRE back'
status: candidate
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 11 accounts with a stake already have some. An upgrade could change it.'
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This pool keeps the 5IRE that users stake and gives it back only to the staker itself. That call refuses an account that has code. A staker whose account moves to code can't leave until the contract is upgraded. 11 stakers already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0x7b60e8856a7fa86b368436e0418a2760bcbc3acf#code) refuses any caller that has code. No other function returns a stake to its owner.
- [A staker](https://etherscan.io/address/0xb6f077f7360a31d8920793811eb81150ec5d2330) with 87,908.21 5IRE in pool 2 already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x7b60e885. withdraw(uint256) pays the caller's stake in one pool and carries notContract, which reads the caller's code size and reverts with ContractNotAllowed (0x8cb87168). The proxy's admin can replace the code, and only that would let an account with code out in place; nothing obliges it to.

At the block, 143 accounts have 8,986,208 5IRE staked in 6 pools; 12 of them have code, all of it EIP-7702 delegations, with 3,320,367.41 5IRE. 130 accounts can leave a pool now; the calls of the rest revert for other reasons, such as a lock that is still running. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0x2b9cfc54, which has no code, can leave, and is refused once it has one byte of code. 0xb6f077f7 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake in each pool and its code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
