---
id: aqrurouter-7fcd7489-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot leave the AQRU vaults'
status: candidate
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 1 account with a stake already has some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7fcd748926db454e892b25fe5112f161d414f847"
  name: "AQRURouter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7fcd748926db454e892b25fe5112f161d414f847#code
  proxy_of: '0xa7d02b4a7adcc24cc3c499d4401b352453e1e4ac'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x93f0e5f1aeb10c3ba10bf07ce97576abcc6d6f8f"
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
  storage: '0x7fcd748926db454e892b25fe5112f161d414f847'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a7d02b4a7adcc24cc3c499d4401b352453e1e4ac'
  says: the proxy runs the code at 0xa7d02b4a
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0xa7d02b4a7adcc24cc3c499d4401b352453e1e4ac'
  file: AQRURouter.sol
  line: 46
  has: require(!AddressUpgradeable.isContract(_msgSender()) || allowList[_msgSender()], "Only user can use this function");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xa7d02b4a7adcc24cc3c499d4401b352453e1e4ac'
  file: flatHelper.sol
  line: 563
  has: size := extcodesize(account)
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xa7d02b4a7adcc24cc3c499d4401b352453e1e4ac'
  file: AQRURouter.sol
  lines:
  - 112
  - 112
  has: onlyUser
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-withdrawall
  source: '0xa7d02b4a7adcc24cc3c499d4401b352453e1e4ac'
  file: AQRURouter.sol
  lines:
  - 119
  - 119
  has: onlyUser
  says: withdrawAll carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xa7d02b4a7adcc24cc3c499d4401b352453e1e4ac'
  file: AQRURouter.sol
  line: 134
  has: uint256 withdrawed = vaults[_vid].withdraw(_amount, _msgSender());
  says: the stake goes to the caller
  for:
  - what
  - notes
- id: plain-stake
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  data: '0x93f1a40b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f93733860aee7649534ec09eb98272275532fc6f'
  is: '0x000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 0xf9373386 has 0.01 aqruEth shares deposited
  for:
  - notes
- id: plain
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc10000'
  from: '0xf93733860aee7649534ec09eb98272275532fc6f'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc10000'
  from: '0xf93733860aee7649534ec09eb98272275532fc6f'
  override:
    '0xf93733860aee7649534ec09eb98272275532fc6f':
      code: '0x00'
  reverts_with: Only user can use this function
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0xd5bfcba7edf6ddfdd992280eaadc5e33a2c82e69'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  data: '0x93f1a40b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d5bfcba7edf6ddfdd992280eaadc5e33a2c82e69'
  is: '0x000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000b1a2bc2ec50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 0xd5bfcba7 has 0.05 aqruEth shares deposited
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc10000'
  from: '0xd5bfcba7edf6ddfdd992280eaadc5e33a2c82e69'
  reverts_with: Only user can use this function
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x7fcd748926db454e892b25fe5112f161d414f847'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc10000'
  from: '0xd5bfcba7edf6ddfdd992280eaadc5e33a2c82e69'
  override:
    '0xd5bfcba7edf6ddfdd992280eaadc5e33a2c82e69':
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

This router keeps users' shares in the AQRU vaults and pays them out only when the user itself calls. That call refuses an account that has code. A user whose account moves to code can't leave until the router's admin lets it. 1 staker already has code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0xa7d02b4a7adcc24cc3c499d4401b352453e1e4ac#code) refuse any caller that has code, unless the admin has put it on a list. No other function returns a deposit.
- [A staker](https://etherscan.io/address/0xd5bfcba7edf6ddfdd992280eaadc5e33a2c82e69) with 0.05 aqruEth shares deposited already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0xa7d02b4a. withdraw and withdrawAll carry onlyUser, which reads the caller's code size, and redeem the caller's vault shares to the caller. The router holds the shares, so a user can't redeem them at the vault itself. The router's admin role can put an account on allowList with addToAllowList, and the proxy's admin can replace the code; nothing obliges either to.

At the block, two accounts have deposits: 0.06 aqruEth, 0.000715 aqruWbtc and 29.03 aqruUsdc in all. One of them, with 0.05 aqruEth, has code, an EIP-7702 delegation. Some withdrawals revert today for either account with or without code, without a reason: this check is not what stops those. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0xf9373386, which has no code, can leave, and is refused once it has one byte of code. 0xd5bfcba7 is refused as it is.
- Every account that ever sent the router a transaction was listed, and its deposits in the vaults and its code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
