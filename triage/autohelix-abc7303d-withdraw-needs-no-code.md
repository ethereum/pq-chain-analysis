---
id: autohelix-abc7303d-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their HELIX back'
status: candidate
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 2 accounts with a stake already have some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xabc7303d27658a277830a1f64b3ca77dffa10483"
  name: "AutoHelix"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xabc7303d27658a277830a1f64b3ca77dffa10483#code
  proxy_of: '0xf11e35518f4fc8141bf5661130fcf75065bc35c8'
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
  storage: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f11e35518f4fc8141bf5661130fcf75065bc35c8'
  says: the proxy runs the code at 0xf11e3551
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0xf11e35518f4fc8141bf5661130fcf75065bc35c8'
  file: contracts/staking/AutoHelix.sol
  line: 86
  has: 'require(!AddressUpgradeable.isContract(msg.sender), "AutoHelix: contract not allowed");'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xf11e35518f4fc8141bf5661130fcf75065bc35c8'
  file: '@openzeppelin/contracts-upgradeable/utils/AddressUpgradeable.sol'
  line: 41
  has: return account.code.length > 0;
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xf11e35518f4fc8141bf5661130fcf75065bc35c8'
  file: contracts/staking/AutoHelix.sol
  lines:
  - 305
  - 305
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-withdrawall
  source: '0xf11e35518f4fc8141bf5661130fcf75065bc35c8'
  file: contracts/staking/AutoHelix.sol
  lines:
  - 153
  - 153
  has: notContract
  says: withdrawAll carries that check
  for:
  - what
  - evidence-1
- id: plain-stake
  call: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  data: '0x1959a002000000000000000000000000de2ed29b1eae81c221b9fb4c72378e1dbe6cf53e'
  is: '0x000000000000000000000000000000000000000000003b1931ec1762799e77c90000000000000000000000000000000000000000000000000000000062dcf321000000000000000000000000000000000000000000005225bcbaf34cf74b57e60000000000000000000000000000000000000000000000000000000062fdf192'
  says: 0xde2ed29b has 279,084.39 vault shares
  for:
  - notes
- id: plain
  call: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000003b1931ec1762799e77c9'
  from: '0xde2ed29b1eae81c221b9fb4c72378e1dbe6cf53e'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000003b1931ec1762799e77c9'
  from: '0xde2ed29b1eae81c221b9fb4c72378e1dbe6cf53e'
  override:
    '0xde2ed29b1eae81c221b9fb4c72378e1dbe6cf53e':
      code: '0x00'
  reverts_with: 'AutoHelix: contract not allowed'
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x7d9f5398bb4c8967f71ba2e8b09bf2aa4746b809'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  data: '0x1959a0020000000000000000000000007d9f5398bb4c8967f71ba2e8b09bf2aa4746b809'
  is: '0x00000000000000000000000000000000000000000000046c114ccc63a24cdcfe00000000000000000000000000000000000000000000000000000000633c6ef30000000000000000000000000000000000000000000007dfd9107e91b17a0e7f00000000000000000000000000000000000000000000000000000000633c6ef3'
  says: 0x7d9f5398 has 20,882.96 vault shares
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000046c114ccc63a24cdcfe'
  from: '0x7d9f5398bb4c8967f71ba2e8b09bf2aa4746b809'
  reverts_with: 'AutoHelix: contract not allowed'
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000046c114ccc63a24cdcfe'
  from: '0x7d9f5398bb4c8967f71ba2e8b09bf2aa4746b809'
  override:
    '0x7d9f5398bb4c8967f71ba2e8b09bf2aa4746b809':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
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

This vault stakes the HELIX that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can't leave until the contract is upgraded. 2 stakers already have code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0xf11e35518f4fc8141bf5661130fcf75065bc35c8#code) refuse any caller that has code. No other function returns a deposit to its owner.
- [A staker](https://etherscan.io/address/0x7d9f5398bb4c8967f71ba2e8b09bf2aa4746b809) with 20,882.96 vault shares already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0xf11e3551. withdraw and withdrawAll carry notContract, which reads the caller's code size, and pay only the caller. Shares are recorded per account and can't be transferred. The proxy's admin can replace the code, and only that would let an account with code out in place; nothing obliges it to.

At the block, 56 accounts have 740,130.69 vault shares; 2 of them have code, all of it EIP-7702 delegations, with 26,762.98 shares. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0xde2ed29b, which has no code, can leave, and is refused once it has one byte of code. 0x7d9f5398 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its shares and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
