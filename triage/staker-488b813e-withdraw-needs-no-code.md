---
id: staker-488b813e-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their POOF back'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x488b813ed84ab52857ca90ade050f8ca126beda6"
  name: "Staker"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x488b813ed84ab52857ca90ade050f8ca126beda6#code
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
  source: '0x488b813ed84ab52857ca90ade050f8ca126beda6'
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
  source: '0x488b813ed84ab52857ca90ade050f8ca126beda6'
  file: contracts/Staker.sol
  line: 51
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x488b813ed84ab52857ca90ade050f8ca126beda6'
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
  source: '0x488b813ed84ab52857ca90ade050f8ca126beda6'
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
  source: '0x488b813ed84ab52857ca90ade050f8ca126beda6'
  file: contracts/Staker.sol
  line: 246
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x488b813ed84ab52857ca90ade050f8ca126beda6'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000002a5a058fc295ed000000'
  from: '0xaa938f2ece533f8ab2135ddf0b6812b5848caf1f'
  is: 0x
  says: an account without code can call withdraw for 200,000 POOF
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x488b813ed84ab52857ca90ade050f8ca126beda6'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000002a5a058fc295ed000000'
  from: '0xaa938f2ece533f8ab2135ddf0b6812b5848caf1f'
  override:
    '0xaa938f2ece533f8ab2135ddf0b6812b5848caf1f':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x488b813ed84ab52857ca90ade050f8ca126beda6'
  is: 2499614839730785651277663
  says: the contract holds 2,499,614.84 POOF
  for:
  - whose
  - notes
  - evidence-2
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This POOF staking pool keeps the POOF that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its POOF back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x488b813ed84ab52857ca90ade050f8ca126beda6#code) refuse any caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x488b813ed84ab52857ca90ade050f8ca126beda6#code) holds 2,499,614.84 POOF. 0xaa938f2e can take out 200,000 POOF today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can take any token out with recoverERC20, so it could repay a refused user by hand; nothing obliges it to.

At the block, 21 accounts have a stake, 687,075 POOF in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xaa938f2e, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
