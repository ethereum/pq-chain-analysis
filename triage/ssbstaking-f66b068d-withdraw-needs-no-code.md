---
id: ssbstaking-f66b068d-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their SSB back'
status: candidate
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 2 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf66b068d708a8853cffefe42521b32cd2c7858e2"
  name: "SSBStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf66b068d708a8853cffefe42521b32cd2c7858e2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4e8ea8458faafb176220ccd2d17a4da516d94521"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  file: contracts/SSBStaking.sol
  line: 86
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  file: contracts/SSBStaking.sol
  line: 94
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  file: contracts/SSBStaking.sol
  lines:
  - 230
  - 230
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  file: contracts/SSBStaking.sol
  lines:
  - 265
  - 265
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  file: contracts/SSBStaking.sol
  line: 252
  has: pool.lpToken.safeTransfer(address(msg.sender), amountCached);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: their-stake
  call: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  fn: userInfo(address)(uint256)
  args:
  - '0x2e71ead5c3aaf642526d898c55ac570c079fd8ae'
  is: 45706139355000000000000000000
  says: 0x2e71ead5 has 45,706,139,355 SSB in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x2e71ead5c3aaf642526d898c55ac570c079fd8ae'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  data: '0x3ccfd60b'
  from: '0x2e71ead5c3aaf642526d898c55ac570c079fd8ae'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: held
  call: '0xcb781689de60d5c48037065a2cf5f837805ff133'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  is: 303297133267120299057750595350
  says: the contract holds 303,297,133,267.12 SSB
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

This SSB staking pool keeps the SSB that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its SSB back. 2 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xf66b068d708a8853cffefe42521b32cd2c7858e2#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x2e71ead5c3aaf642526d898c55ac570c079fd8ae) with 45,706,139,355 SSB in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can take the staked tokens out with emergencyAdminWithdraw, so it could repay a refused user by hand; nothing obliges it to.

At the block, 29 accounts have a stake, 2.096 trillion SSB in all; 2 of them have code, all of it EIP-7702 delegations, with 53,553,163,944.44 SSB. The contract holds 303,297,133,267.12 SSB, less than the recorded total, so whoever withdraws first is paid first. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: withdraw goes through once the account's delegation is cleared. 0x2e71ead5 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
