---
id: staker-488b813e-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their POOF back'
status: confirmed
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
- id: total
  call: '0x488b813ed84ab52857ca90ade050f8ca126beda6'
  fn: 'totalSupply()(uint256)'
  is: 687075000000000000000000
  says: 'the pool records 687,075 POOF staked in all'
  for:
  - notes
  - whose
- id: owner-take
  source: '0x488b813ed84ab52857ca90ade050f8ca126beda6'
  file: 'contracts/Staker.sol'
  line: 351
  has: 'IERC20(tokenAddress).safeTransfer(msg.sender, tokenAmount);'
  says: 'the owner can transfer any token out with recoverERC20'
  for:
  - notes
- id: holder-1
  code: '0xaa938f2ece533f8ab2135ddf0b6812b5848caf1f'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-2
  code: '0x20457206f8d0fe0b3a3e77db84aa9efc9069d77e'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-3
  code: '0xb6d86c87c90ad092df1680b286e1f5d6a596db43'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-4
  code: '0xbbc10309f08ae76564a091d28bd6bbd377423fdc'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-5
  code: '0xdf48f42c3706bc6608dc1af8736c1810c6349592'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-6
  code: '0x184ad067731e16dadeb2f179dbbe5c7f6e7af654'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-7
  code: '0xb00edd683f9f8017fd3ea79eef3cde579f502f71'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-8
  code: '0x98767ae6acb9b5a43e7249b76c75cbf5a7efa129'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-9
  code: '0x02a56e109397b0d767b5d088f3575359ba5cb40d'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-10
  code: '0x7d6a2f6d7c2f7dd51c47b5ea9faa3ae208185ec7'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-11
  code: '0xd07b5a6819afa155e74c28c72fe30db926be6152'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-12
  code: '0x2000ac324d60fac113a7ffbc0f67af1d48fd393e'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-13
  code: '0xd2edb850b1d4f17ce0878233f18e5d3d02c6b0ae'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-14
  code: '0xbddb16fb07009f896d2cb8cb52372027570ca658'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-15
  code: '0x5a8f751ae2b9983c1c186872a83eee24778a07e3'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-16
  code: '0x306d07cf045c21f6c49094910e4bc9b8aa697a45'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-17
  code: '0x7df30b3bb7388ce88e126d2df2f42abdb7c855a8'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-18
  code: '0x7559fd63c79e6a6bb41b5ae88a4b4e578701266c'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-19
  code: '0x0e2007bc2d63723d35b34380ec262e37c14dd38c'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-20
  code: '0x327d77d922d4d472492e36cc934ee30e07479f61'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes
- id: holder-21
  code: '0x4064abf89bb6a7999483806461bf3ce65f27a5b2'
  is: empty
  says: 'one of the 21 stakers has no code'
  for:
  - notes

sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f53-5bfe-71d9-a198-59f55b8fb9b8, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node pass and match the verified source: withdraw and emergencyWithdraw carry notContract reading extcodesize(msg.sender), pay only msg.sender, and revert with 'contract not allowed' once the caller has code; a no-code caller takes 200,000 POOF today. The pool holds 2,499,614.84 POOF and records 687,075 staked for 21 stakers, all with no code; the owner's recoverERC20 can move tokens out. No other card covers this address."
  claims: "4de53329152bc724d3fbfb276bbb082a74eee58228093a84652ef40ad122e81e"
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
- 2026-12-24: #5097: at 26,690,000, 21 accounts; none has code at 26,699,774.
