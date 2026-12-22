---
id: staker-e3507b38-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their POOF back'
status: candidate
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with a stake already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe3507b38342ccb9aa03e5af2dea6c1f54351f553"
  name: "Staker"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe3507b38342ccb9aa03e5af2dea6c1f54351f553#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4064abf89bb6a7999483806461bf3ce65f27a5b2"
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
  source: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  file: contracts/Staker.sol
  line: 43
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  file: contracts/Staker.sol
  line: 51
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  file: contracts/Staker.sol
  lines:
  - 237
  - 239
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  file: contracts/Staker.sol
  lines:
  - 264
  - 266
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  file: contracts/Staker.sol
  line: 246
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000043c33c1937564800000'
  from: '0x347f946839e94d762c2daa474a9c0de7b5961a26'
  is: 0x
  says: an account without code can call withdraw for 20,000 POOF
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000043c33c1937564800000'
  from: '0x347f946839e94d762c2daa474a9c0de7b5961a26'
  override:
    '0x347f946839e94d762c2daa474a9c0de7b5961a26':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0050facd2c04930257438b213fe9e132a26e5a29'
  is: 8121000000000000000000
  says: 0x0050facd has 8,121 POOF in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x0050facd2c04930257438b213fe9e132a26e5a29'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000001b83d83c91913440000'
  from: '0x0050facd2c04930257438b213fe9e132a26e5a29'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000001b83d83c91913440000'
  from: '0x0050facd2c04930257438b213fe9e132a26e5a29'
  override:
    '0x0050facd2c04930257438b213fe9e132a26e5a29':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  is: 1533549883660134458207474
  says: the contract holds 1,533,549.88 POOF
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

This POOF staking pool keeps the POOF that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its POOF back. One account with a stake already has code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xe3507b38342ccb9aa03e5af2dea6c1f54351f553#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x0050facd2c04930257438b213fe9e132a26e5a29) with 8,121 POOF in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can take any token out with recoverERC20, so it could repay a refused user by hand; nothing obliges it to.

At the block, 9 accounts have a stake, 51,568 POOF in all; 1 of them has code, all of it EIP-7702 delegations, with 8,121 POOF. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x347f9468, which has no code, can call withdraw, and is refused once it has one byte of code. 0x0050facd is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
