---
id: autohelix-4f0bd19d-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their HELIX back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a staker moves its account to code; then the only exit refuses it until an upgrade.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4f0bd19dcdfc9d537af43781417d681a45cc4f46"
  name: "AutoHelix"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4f0bd19dcdfc9d537af43781417d681a45cc4f46#code
  proxy_of: '0x3d8e311f837251cc88923e69cd5c9608ac783819'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x39f746cc364417a3bee37595dec4d13ff87960b0"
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
  storage: '0x4f0bd19dcdfc9d537af43781417d681a45cc4f46'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003d8e311f837251cc88923e69cd5c9608ac783819'
  says: the proxy runs the code at 0x3d8e311f
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0x3d8e311f837251cc88923e69cd5c9608ac783819'
  file: contracts/staking/AutoHelix.sol
  line: 83
  has: 'require(!AddressUpgradeable.isContract(msg.sender), "AutoHelix: contract not allowed");'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x3d8e311f837251cc88923e69cd5c9608ac783819'
  file: '@openzeppelin/contracts-upgradeable/utils/AddressUpgradeable.sol'
  line: 41
  has: return account.code.length > 0;
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x3d8e311f837251cc88923e69cd5c9608ac783819'
  file: contracts/staking/AutoHelix.sol
  lines:
  - 296
  - 296
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-withdrawall
  source: '0x3d8e311f837251cc88923e69cd5c9608ac783819'
  file: contracts/staking/AutoHelix.sol
  lines:
  - 150
  - 150
  has: notContract
  says: withdrawAll carries that check
  for:
  - what
  - evidence-1
- id: plain-stake
  call: '0x4f0bd19dcdfc9d537af43781417d681a45cc4f46'
  data: '0x1959a00200000000000000000000000050aa3d33800a1bf4b8ed76740fd52dfb4bb503e7'
  is: '0x000000000000000000000000000000000000000000000040e8a8fffd728718bd0000000000000000000000000000000000000000000000000000000062c1e2dc00000000000000000000000000000000000000000000004114b3ad002e5be2000000000000000000000000000000000000000000000000000000000062c1e2dc'
  says: 0x50aa3d33 has 1,197.36 vault shares
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x4f0bd19dcdfc9d537af43781417d681a45cc4f46'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x50aa3d33800a1bf4b8ed76740fd52dfb4bb503e7'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x4f0bd19dcdfc9d537af43781417d681a45cc4f46'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x50aa3d33800a1bf4b8ed76740fd52dfb4bb503e7'
  override:
    '0x50aa3d33800a1bf4b8ed76740fd52dfb4bb503e7':
      code: '0x00'
  reverts_with: 'AutoHelix: contract not allowed'
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - evidence-2
  - justification
  - action
- id: origin
  source: '0x3d8e311f837251cc88923e69cd5c9608ac783819'
  file: contracts/staking/AutoHelix.sol
  line: 84
  has: 'require(msg.sender == tx.origin, "AutoHelix: proxy not allowed");'
  says: the same check refuses a caller that did not send the transaction
  for:
  - notes
- id: pay
  source: '0x3d8e311f837251cc88923e69cd5c9608ac783819'
  file: contracts/staking/AutoHelix.sol
  line: 333
  has: TransferHelper.safeTransfer(address(token), msg.sender, currentAmount);
  says: withdraw pays the caller
  for:
  - notes
- id: emergency
  source: '0x3d8e311f837251cc88923e69cd5c9608ac783819'
  file: contracts/staking/AutoHelix.sol
  line: 233
  has: IMasterChef(masterchef).emergencyWithdraw(0);
  says: the owner's emergency call brings the vault's stake back from MasterChef to the vault
  for:
  - notes
- id: stuck
  source: '0x3d8e311f837251cc88923e69cd5c9608ac783819'
  file: contracts/staking/AutoHelix.sol
  line: 240
  has: 'require(_token != address(token), "AutoHelix: invalid token");'
  says: the owner's token recovery refuses HELIX
  for:
  - notes
- id: owner
  call: '0x4f0bd19dcdfc9d537af43781417d681a45cc4f46'
  fn: owner()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: the vault's owner is the zero address
  for:
  - notes
- id: admin
  storage: '0x4f0bd19dcdfc9d537af43781417d681a45cc4f46'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000039f746cc364417a3bee37595dec4d13ff87960b0'
  says: the proxy's admin is 0x39f746cc
  for:
  - notes
- id: admin-owner
  call: '0x39f746cc364417a3bee37595dec4d13ff87960b0'
  fn: owner()(address)
  args: []
  is: '0xb75a9f255767bbb6469308250dd09a132eb4b10e'
  says: that ProxyAdmin is owned by 0xb75a9f25
  for:
  - notes
- id: admin-owner-code
  code: '0xb75a9f255767bbb6469308250dd09a132eb4b10e'
  is: empty
  says: that owner is an account without code
  for:
  - notes
- id: admin-owner-nonce
  nonce: '0xb75a9f255767bbb6469308250dd09a132eb4b10e'
  min: 1
  says: that owner has sent transactions
  for:
  - notes
- id: held
  call: '0x4f0bd19dcdfc9d537af43781417d681a45cc4f46'
  fn: balanceOf()(uint256)
  args: []
  is: 1260304151515000000000
  says: the vault and its MasterChef stake hold 1,260.30 HELIX
  for:
  - whose
  - notes
- id: shares
  call: '0x4f0bd19dcdfc9d537af43781417d681a45cc4f46'
  fn: totalShares()(uint256)
  args: []
  is: 1197356551794311239869
  says: the vault records 1,197.36 shares, all of them 0x50aa3d33's
  for:
  - notes
- id: paused
  call: '0x4f0bd19dcdfc9d537af43781417d681a45cc4f46'
  fn: paused()(bool)
  args: []
  is: true
  says: the vault is paused, and the plain withdrawal above still goes through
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
  note: "tools/verify_card.py, another model, from --prepare: notContract gates withdraw and withdrawAll; the one depositor passes without code and is refused with one byte; owner is zero, and its functions pay no depositor; ProxyAdmin owner is live"
  claims: "f530e078d3c8f1d1c63b8b5fdf1262fa3b25eaed244891133026b8e3af22aee0"
related: []
---

## What happens

This vault stakes the HELIX that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can't leave until the contract is upgraded.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0x3d8e311f837251cc88923e69cd5c9608ac783819#code) refuse a caller that has code. No other function returns a deposit to its owner.
- [The contract](https://etherscan.io/address/0x4f0bd19dcdfc9d537af43781417d681a45cc4f46#code) lets 0x50aa3d33, with 1,197.36 vault shares, leave today, but not once its account has code.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x3d8e311f. withdraw and withdrawAll carry notContract, which reads the caller's code size, and pay only the caller; notContract also refuses a caller that did not send the transaction itself. Shares are recorded per account and can't be transferred. The vault's owner is the zero address, so its owner functions (pause, bringing the stake back from MasterChef, recovering tokens other than HELIX) can no longer be called; none of them pays a depositor. The vault is paused, which does not stop withdraw. The proxy's admin is a ProxyAdmin owned by 0xb75a9f25, an account without code that has sent transactions. Only its upgrade would let an account with code out in place; nothing obliges it to.

At the block, 1 account has 1,197.36 vault shares; none has code. The vault holds 1,260.30 HELIX, most of it staked in MasterChef. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0x50aa3d33, which has no code, can leave, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its shares and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
