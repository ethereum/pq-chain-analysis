---
id: autohelix-4f0bd19d-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their HELIX back'
status: candidate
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This vault stakes the HELIX that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can't leave until the contract is upgraded.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0x3d8e311f837251cc88923e69cd5c9608ac783819#code) refuse any caller that has code. No other function returns a deposit to its owner.
- [The contract](https://etherscan.io/address/0x4f0bd19dcdfc9d537af43781417d681a45cc4f46#code) lets 0x50aa3d33, with 1,197.36 vault shares, leave today, but not once its account has code.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x3d8e311f. withdraw and withdrawAll carry notContract, which reads the caller's code size, and pay only the caller. Shares are recorded per account and can't be transferred. The proxy's admin can replace the code, and only that would let an account with code out in place; nothing obliges it to.

At the block, 1 account has 1,197.36 vault shares; none has code. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0x50aa3d33, which has no code, can leave, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its shares and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
