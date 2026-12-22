---
id: staking-280c6c3f-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their TETH back'
status: candidate
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with a stake already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x280c6c3f7c26bc41d1212ef5c5654a4059112f32"
  name: "Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x280c6c3f7c26bc41d1212ef5c5654a4059112f32#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0051020ce1805d7021edb515b7002499e2f932fb"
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
  source: '0x280c6c3f7c26bc41d1212ef5c5654a4059112f32'
  file: Staking.sol
  line: 517
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x280c6c3f7c26bc41d1212ef5c5654a4059112f32'
  file: Staking.sol
  line: 525
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x280c6c3f7c26bc41d1212ef5c5654a4059112f32'
  file: Staking.sol
  lines:
  - 655
  - 657
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x280c6c3f7c26bc41d1212ef5c5654a4059112f32'
  file: Staking.sol
  lines:
  - 679
  - 681
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x280c6c3f7c26bc41d1212ef5c5654a4059112f32'
  file: Staking.sol
  line: 666
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x280c6c3f7c26bc41d1212ef5c5654a4059112f32'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000001a1f4cea7c6e361400000'
  from: '0xe9e5f4b04a365d414a651fba2cc68d96a077ec01'
  is: 0x
  says: an account without code can call withdraw for 1,973,742.72 TETH
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x280c6c3f7c26bc41d1212ef5c5654a4059112f32'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000001a1f4cea7c6e361400000'
  from: '0xe9e5f4b04a365d414a651fba2cc68d96a077ec01'
  override:
    '0xe9e5f4b04a365d414a651fba2cc68d96a077ec01':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x280c6c3f7c26bc41d1212ef5c5654a4059112f32'
  fn: balanceOf(address)(uint256)
  args:
  - '0x59bda97b3a2a7e317c3b76733e7eed62fac2b156'
  is: 25438491505219725000000
  says: 0x59bda97b has 25,438.49 TETH in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x59bda97b3a2a7e317c3b76733e7eed62fac2b156'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x280c6c3f7c26bc41d1212ef5c5654a4059112f32'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000056305fcbd17cdad7d40'
  from: '0x59bda97b3a2a7e317c3b76733e7eed62fac2b156'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x280c6c3f7c26bc41d1212ef5c5654a4059112f32'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000056305fcbd17cdad7d40'
  from: '0x59bda97b3a2a7e317c3b76733e7eed62fac2b156'
  override:
    '0x59bda97b3a2a7e317c3b76733e7eed62fac2b156':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x7341b524c103ffa2db6b6f1c21289bfcdc54379d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x280c6c3f7c26bc41d1212ef5c5654a4059112f32'
  is: 2735215269519399500258928
  says: the contract holds 2,735,215.27 TETH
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

This TETH staking pool keeps the TETH that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its TETH back. One account with a stake already has code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x280c6c3f7c26bc41d1212ef5c5654a4059112f32#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x59bda97b3a2a7e317c3b76733e7eed62fac2b156) with 25,438.49 TETH in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can take any token out with recoverERC20 two hours after the reward period, so it could repay a refused user by hand; nothing obliges it to.

At the block, 10 accounts have a stake, 2,229,843.85 TETH in all; 1 of them has code, all of it EIP-7702 delegations, with 25,438.49 TETH. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xe9e5f4b0, which has no code, can call withdraw, and is refused once it has one byte of code. 0x59bda97b is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
